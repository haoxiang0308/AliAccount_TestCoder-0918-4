-- Function to merge two lists in Haskell
mergeLists :: [a] -> [a] -> [a]
mergeLists xs ys = xs ++ ys

-- Alternative implementation with explicit recursion
mergeListsRec :: [a] -> [a] -> [a]
mergeListsRec [] ys = ys
mergeListsRec (x:xs) ys = x : mergeListsRec xs ys

-- Example usage
main :: IO ()
main = do
    let list1 = [1, 2, 3]
    let list2 = [4, 5, 6]
    let merged = mergeLists list1 list2
    putStrLn $ "Merged list: " ++ show merged
    
    let list3 = ['a', 'b', 'c']
    let list4 = ['d', 'e', 'f']
    let merged2 = mergeListsRec list3 list4
    putStrLn $ "Merged list 2: " ++ show merged2