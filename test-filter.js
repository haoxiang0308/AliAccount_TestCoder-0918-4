const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

console.log('开始测试 filterEvenNumbersAndSave 函数...');

// 测试用例 1: 混合奇偶数
console.log('\n--- 测试 1: 混合奇偶数 ---');
const testArray1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
filterEvenNumbersAndSave(testArray1, '/workspace');

// 测试用例 2: 全是奇数
console.log('\n--- 测试 2: 全是奇数 ---');
const testArray2 = [1, 3, 5, 7, 9];
filterEvenNumbersAndSave(testArray2, '/workspace');

// 测试用例 3: 全是偶数
console.log('\n--- 测试 3: 全是偶数 ---');
const testArray3 = [2, 4, 6, 8, 10, 12];
filterEvenNumbersAndSave(testArray3, '/workspace');

// 测试用例 4: 包含负数
console.log('\n--- 测试 4: 包含负偶数 ---');
const testArray4 = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
filterEvenNumbersAndSave(testArray4, '/workspace');

// 测试用例 5: 空数组
console.log('\n--- 测试 5: 空数组 ---');
const testArray5 = [];
filterEvenNumbersAndSave(testArray5, '/workspace');

console.log('\n所有测试完成!');