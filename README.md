# 偶数过滤器

这个JavaScript模块提供了一个函数，用于过滤数组中的偶数并将结果保存到随机命名的文件中。

## 功能

- 过滤输入数组中的所有偶数
- 将过滤结果保存到一个随机命名的JSON文件中
- 返回生成文件的路径

## 使用方法

### 直接使用

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

// 示例数组
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

// 过滤偶数并保存到文件
const filePath = filterEvenNumbersAndSave(numbers, '/workspace');
console.log(`文件已保存到: ${filePath}`);
```

### 函数参数

- `array` (Array): 包含数字的输入数组
- `outputDir` (String, 可选): 输出目录，默认为当前目录 ('./')

### 返回值

- (String): 生成的文件路径

## 示例

对于输入数组 `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`，函数将过滤出偶数 `[2, 4, 6, 8, 10]` 并将其保存到类似 `even_numbers_1760540463143_671.json` 的文件中。