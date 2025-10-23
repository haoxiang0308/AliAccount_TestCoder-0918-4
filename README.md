# 过滤偶数并保存到文件

这个JavaScript函数可以过滤数组中的偶数，并将结果保存到一个随机命名的JSON文件中。

## 功能

- 过滤输入数组中的所有偶数
- 将偶数保存到随机命名的JSON文件中
- 文件名格式为 `even_numbers_[时间戳]_[随机数].json`

## 使用方法

### 直接运行示例

```bash
node filterEvenNumbers.js
```

### 在其他代码中使用

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

const myArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterEvenNumbersAndSave(myArray, './output');
console.log(`偶数已保存到: ${filePath}`);
```

## 函数参数

- `array`: 需要过滤的数字数组
- `directory` (可选): 保存文件的目录路径，默认为当前目录

## 返回值

- 返回生成的文件路径

## 示例

输入: `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]`
输出: `[2, 4, 6, 8, 10, 12]` (保存到随机命名的JSON文件中)