import IntervalExpr

namespace SpectralMenus.VerifierExpressions
open IntervalExpr
inductive WordField where
  | task
  | cost
  | price
  | left
  | right
  | rho
  | eta
  | weight
  | rank
  | delta
  | norm
  | overhead
inductive BoxField where
  | start
  | finish
  | site
  | center
  | correction

def matrix : Expr WordField BoxField := (.add (.neg (.scalar .task)) (.mul (.scalar .price) (.scalar .cost)))
def siteDelta : Expr WordField BoxField := (.divPos (.add (.scalar .rho) (.mul (.scalar .weight) (.scalar .eta))) (.sub (.literal 0x3ff0000000000000) (.scalar .eta)))
def siteError : Expr WordField BoxField := (.mul (.scalar .rank) (.scalar .delta))
def siteResult : Expr WordField BoxField := (.add (.add (.interval .center) (.interval .correction)) (.mul (.scalar .price) (.scalar .overhead)))
def presetError : Expr WordField BoxField := (.mul (.mul (.scalar .rank) (.scalar .norm)) (.scalar .eta))
def presetResult : Expr WordField BoxField := (.add (.add (.interval .center) (.interval .correction)) (.mul (.scalar .price) (.scalar .overhead)))
def pairValue : Expr WordField BoxField := (.sub (.interval .site) (.add (.mul (.sub (.literal 0x3ff0000000000000) (.divPos (.sub (.scalar .price) (.scalar .left)) (.sub (.scalar .right) (.scalar .left)))) (.interval .start)) (.mul (.divPos (.sub (.scalar .price) (.scalar .left)) (.sub (.scalar .right) (.scalar .left))) (.interval .finish))))

end SpectralMenus.VerifierExpressions
