module Main where

data Term = 
    TmTrue | 
    TmFalse | 
    TmIf Term Term Term | 
    TmZero | 
    TmSucc Term | 
    TmPred Term | 
    TmIsZero Term
    deriving (Show)

isNumericalVal :: Term -> Term
isNumericalVal t = 
  case t of
    TmZero -> TmTrue
    TmSucc t1 -> isNumericalVal t1
    TmPred t1 -> isNumericalVal t1
    _ -> TmFalse

isVal :: Term -> Term
isVal t = 
  case t of
    TmZero -> TmTrue
    TmTrue -> TmTrue
    TmFalse -> TmTrue
    t1 -> isNumericalVal t1

main :: IO ()
main = do 
  putStrLn "Hello, TAPL!"
  putStrLn "isNumericalVal"
  putStrLn $ show $ isNumericalVal TmTrue
  putStrLn $ show $ isNumericalVal TmFalse
  putStrLn $ show $ isNumericalVal (TmIf TmTrue TmTrue TmTrue)
  putStrLn $ show $ isNumericalVal TmZero
  putStrLn $ show $ isNumericalVal (TmSucc TmZero)
  putStrLn $ show $ isNumericalVal (TmPred TmZero)
  putStrLn $ show $ isNumericalVal (TmIsZero TmZero)
  putStrLn "isVal"
  putStrLn $ show $ isVal TmTrue
  putStrLn $ show $ isVal TmFalse
  putStrLn $ show $ isVal (TmIf TmTrue TmTrue TmTrue)
  putStrLn $ show $ isVal TmZero
  putStrLn $ show $ isVal (TmSucc TmZero)
  putStrLn $ show $ isVal (TmPred TmZero)
  putStrLn $ show $ isVal (TmIsZero TmZero)

-- TODO: need to fix lsp
-- TODO: need to fix 2 space indentation instead of 4
-- TODO: organize my explorations into units (functions)
