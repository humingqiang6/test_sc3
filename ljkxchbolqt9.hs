-- 递归函数计算列表长度
listLength :: [a] -> Int
listLength [] = 0
listLength (_:xs) = 1 + listLength xs

-- 示例用法
main :: IO ()
main = do
    print $ listLength [1, 2, 3, 4, 5]  -- 输出: 5
    print $ listLength []                -- 输出: 0
    print $ listLength "Hello"           -- 输出: 6
