"""Bound memory during large grid replays by checking matrix products in pieces."""
from dense_inputs import transpose
from dense_packed import packed_rows
from export_dense_multi import real, test_mul
from sparse_factor_inputs import band_frame


def header(imports,scope,data):
    return [*['import '+m for m in imports],'',f'namespace SpectralMenus.{scope}',
            f'open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame {data}',
            'open scoped Matrix','set_option maxHeartbeats 0','set_option maxRecDepth 18000',
            'set_option exponentiation.threshold 8192','']


def finish(lines,scope):
    return '\n'.join([*lines,'',f'end SpectralMenus.{scope}',''])


def chunk_product(lines,tag,left,right,result,a,b,c,*,row_modules=None):
    n,k,m=len(a),len(b),len(b[0])
    def visit(i,j,start,count):
        ref=f'{tag}I{i}J{j}At{start}N{count}'
        if count<=32:
            value=sum(a[i][t]*b[t][j] for t in range(start,start+count))
            proof='by decide'
        else:
            size=count//2
            lo,u=visit(i,j,start,size)
            hi,v=visit(i,j,start+size,count-size)
            value=u+v
            if k>=4096:
                proof=(f'@ChunkProducts.join_values ({left}) {right} {i} {j} {start} {size} {count-size} '
                       f'({u}) ({v}) ({value}) {lo} {hi} (by decide)')
            else:
                proof=f'ChunkProducts.join_values {lo} {hi} (by decide)'
        lines.append(f'theorem {ref} : ChunkProducts.dot ({left}) {right} {i} {j} {start} {count}=({value}) := {proof}')
        return ref,value
    checked=[]
    if row_modules is not None:
        parts,scope,data,prerequisite=row_modules
        row_names=[]
    for i in range(n):
        if row_modules is not None:
            rows=header([prerequisite],scope,data)
            final_lines=lines
            lines=rows
        row=[]
        for j in range(m):
            ref,value=visit(i,j,0,k)
            if value!=c[i][j]:
                raise ValueError('Incorrect chunked product')
            row.append(ref)
        checked.append(row)
        if row_modules is not None:
            module=scope+tag.capitalize()+f'Row{i}'
            parts.append((module,finish(lines,scope)))
            row_names.append(module)
            lines=final_lines
    if row_modules is not None:
        lines[:]=header(row_names,scope,data)
    lines += [f'theorem {tag} : ints {n} {k} ({left})*ints {k} {m} {right}=ints {n} {m} {result} := by',
              '  apply ChunkProducts.cells','  intro i j; fin_cases i']
    for i,row in enumerate(checked):
        lines.append('  · fin_cases j')
        for j,ref in enumerate(row):
            lines.append(f'    · exact {ref}.trans (by decide : ({c[i][j]}:Int)={result} {i} {j})')


def frame_modules(name,tag,u,scale,g,*,bounded=False):
    from export_grid_factor import checked_blocks
    n,w,r=g.n,g.width,g.rank
    scope=name+tag
    data=name+'Data'
    gram,den,inverse,traces=band_frame(u,g.mats,g.base,w)
    core=scope+'Core'
    lines=header([data,'ChunkProducts'],scope,data)
    for key,mat in [('u',u),('g',gram),('inv',inverse)]:
        packed_rows(lines,key,mat)
    chunks=[]
    split=bounded and r>=8
    if split:
        yield core+'Data',finish(lines,scope)
    chunk_product(lines,'gram_ok','trans u','u','g',transpose(u),u,gram,
                  row_modules=(chunks,scope,data,core+'Data') if split else None)
    yield from chunks
    lines += [f'def denom : Int := {den}',f'theorem inv_sym : (ints {r} {r} inv)ᵀ=ints {r} {r} inv := by',
              '  ext i j; fin_cases i <;> fin_cases j <;> decide',
              f'theorem inverse_ok : ints {r} {r} inv*ints {r} {r} g=ints {r} {r} (diagonalScaled denom) := {test_mul(r)}',
              'noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)',
              f'theorem span : P.val*realMat (ints {n} {r} u)=realMat (ints {n} {r} u) :=',
              '  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1',
              f'def originalScale : Int := {scale}',
              f'theorem archived_span : P.val*basis {n} {r} u originalScale=basis {n} {r} u originalScale := by',
              f'  have eq : basis {n} {r} u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints {n} {r} u) := by',
              '    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]','  rw [eq,Matrix.mul_smul,span]']
    yield core,finish(lines,scope)
    components=[]
    for idx,(hu,small,amount,trace) in enumerate(traces):
        mat=['task','cost0','cost1'][idx]
        part=scope+mat.capitalize()
        test=mat+'Row'
        lines=header([core],scope,data)
        packed_rows(lines,mat+'U',hu)
        packed_rows(lines,mat+'Small',small)
        lines.append(f'def {test} := SparseFrame.applyRow {n} {w} {r} {mat} u {mat}U')
        yield part+'Data',finish(lines,scope)
        # Limit each kernel invocation to a fixed number of banded row
        # products, including the wide 4,096-row grid.
        block=min(n,32 if bounded else 128)
        shards=[]
        for first in range(0,n,block):
            shard=part+f'Rows{first}'
            lines=header([part+'Data'],scope,data)
            checked_blocks(lines,test,block,leaf=1,start=first)
            shards.append(shard)
            yield shard,finish(lines,scope)
        lines=header(shards,scope,data)
        depth=block.bit_length()-1
        while 2**depth<n:
            for first in range(0,n,2**(depth+1)):
                lines.append(f'theorem {test}At{first}D{depth+1} : testBlock {test} {first} {depth+1}=true := '
                             f'Bool.and_eq_true_iff.mpr ⟨{test}At{first}D{depth},{test}At{first+2**depth}D{depth}⟩')
            depth+=1
        lines += [f'theorem {mat}Apply : ints {n} {n} (coeff {mat} {w})*ints {n} {r} u=ints {n} {r} {mat}U :=',
                  f'  SparseFrame.checked_apply {mat} u {mat}U (by decide) {test}At0D{depth}']
        yield part+'Apply',finish(lines,scope)
        lines=header([part+'Apply'],scope,data)
        chunks=[]
        chunk_product(lines,mat+'Compress','trans u',mat+'U',mat+'Small',transpose(u),hu,small,
                      row_modules=(chunks,scope,data,part+'Apply') if split else None)
        yield from chunks
        lines += [f'noncomputable def {mat}Value : ℝ := {real(trace)}',
                  f'theorem {mat}_value : (matrix {n} {w} {mat} base*P.val).trace={mat}Value := by',
                  f'  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix {n} {w} {mat} base)',
                  f'  have v := trace_value {mat} base denom u inv {mat}U {mat}Small {mat}Apply {mat}Compress',
                  f'  have num : sumDiagProduct {r} inv {mat}Small=({amount}) := by decide',
                  '  dsimp only at v; rw [num] at v',
                  f'  exact raw.trans (v.trans (by norm_num [{mat}Value,denom,base]))']
        yield part,finish(lines,scope)
        components.append(part)
    lines=header(components,scope,data)
    for i,oh in enumerate(g.overhead):
        a,c=-traces[0][3],traces[i+1][3]+oh
        lines += [f'noncomputable def line{i} : Line := ⟨{real(a)},{real(c)}⟩',
                  f'theorem branch{i} : branch M ({i}:Fin 2) P=line{i} := by',
                  f'  change Line.mk (-(matrix {n} {w} task base*P.val).trace) ((matrix {n} {w} cost{i} base*P.val).trace+overhead {i})=_',
                  f'  rw [task_value,cost{i}_value,overhead{i}_eq]; congr 1 <;> norm_num [line{i},taskValue,cost{i}Value]']
    yield scope,finish(lines,scope)
    return [(-traces[0][3],traces[j+1][3]+oh) for j,oh in enumerate(g.overhead)]
