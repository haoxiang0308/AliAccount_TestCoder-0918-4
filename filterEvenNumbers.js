// JavaScript函数，用于过滤数组中的偶数，并保存到随机命名的文件中
const fs = require('fs');
const path = require('path');

function filterEvenNumbers(arr) {
  // 过滤出偶数
  const evenNumbers = arr.filter(num => num % 2 === 0);
  return evenNumbers;
}

function saveEvenNumbersToFile(arr, outputDir = './') {
  // 获取偶数数组
  const evenNumbers = filterEvenNumbers(arr);
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = path.join(outputDir, randomFileName);
  
  // 将偶数数组保存到文件
  fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
  
  console.log(`偶数数组已保存到文件: ${filePath}`);
  console.log('偶数数组:', evenNumbers);
  
  return filePath;
}

// 示例使用
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('原始数组:', sampleArray);

const evenNumbers = filterEvenNumbers(sampleArray);
console.log('偶数数组:', evenNumbers);

// 保存到随机命名的文件
saveEvenNumbersToFile(sampleArray);

// 导出函数以供其他模块使用
module.exports = { filterEvenNumbers, saveEvenNumbersToFile };