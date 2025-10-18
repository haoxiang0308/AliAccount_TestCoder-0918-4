const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 包含偶数的新数组
 */
function filterEvenNumbers(arr) {
  return arr.filter(num => num % 2 === 0);
}

/**
 * 将过滤后的偶数数组保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} [outputDir='/workspace'] - 输出目录路径
 * @returns {string} - 生成的文件路径
 */
function saveEvenNumbersToFile(arr, outputDir = '/workspace') {
  const evenNumbers = filterEvenNumbers(arr);
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(outputDir, randomFileName);
  
  // 将偶数数组写入文件
  fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
  
  console.log(`偶数数组已保存到文件: ${filePath}`);
  console.log(`过滤出 ${evenNumbers.length} 个偶数: [${evenNumbers.join(', ')}]`);
  
  return filePath;
}

// 示例使用
if (require.main === module) {
  const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
  console.log(`原始数组: [${sampleArray.join(', ')}]`);
  
  const evenNumbers = filterEvenNumbers(sampleArray);
  console.log(`偶数数组: [${evenNumbers.join(', ')}]`);
  
  saveEvenNumbersToFile(sampleArray);
}

module.exports = { filterEvenNumbers, saveEvenNumbersToFile };