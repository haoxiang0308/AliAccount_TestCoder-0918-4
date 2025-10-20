// 引入函数
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

// 示例1: 基本用法
console.log('示例1: 基本用法');
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath1 = filterEvenNumbersAndSave(numbers1);
console.log('文件已保存到:', filePath1);

// 示例2: 包含负数和零的数组
console.log('\n示例2: 包含负数和零的数组');
const numbers2 = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
const filePath2 = filterEvenNumbersAndSave(numbers2);
console.log('文件已保存到:', filePath2);

// 示例3: 包含非数字元素的数组
console.log('\n示例3: 包含非数字元素的数组');
const numbers3 = [1, 2, 'hello', 4, null, 6, undefined, 8, true, 10];
const filePath3 = filterEvenNumbersAndSave(numbers3);
console.log('文件已保存到:', filePath3);

// 示例4: 指定保存目录
console.log('\n示例4: 指定保存目录');
try {
    const numbers4 = [2, 4, 6, 8, 10];
    const filePath4 = filterEvenNumbersAndSave(numbers4, './output');
    console.log('文件已保存到:', filePath4);
} catch (error) {
    console.error('错误:', error.message);
}

// 示例5: 空数组
console.log('\n示例5: 空数组');
const numbers5 = [];
const filePath5 = filterEvenNumbersAndSave(numbers5);
console.log('文件已保存到:', filePath5);

// 示例6: 无偶数的数组
console.log('\n示例6: 无偶数的数组');
const numbers6 = [1, 3, 5, 7, 9];
const filePath6 = filterEvenNumbersAndSave(numbers6);
console.log('文件已保存到:', filePath6);