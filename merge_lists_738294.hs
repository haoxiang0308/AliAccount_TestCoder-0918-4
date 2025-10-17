-- Функция для объединения двух списков
mergeLists :: [a] -> [a] -> [a]
mergeLists list1 list2 = list1 ++ list2

-- Пример использования:
-- mergeLists [1,2,3] [4,5,6] вернет [1,2,3,4,5,6]
-- mergeLists "hello" "world" вернет "helloworld"