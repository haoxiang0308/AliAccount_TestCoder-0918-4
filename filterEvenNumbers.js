const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory='./'] - 保存文件的目录路径，默认为当前目录
 * @returns {string} - 返回生成的文件路径
 */
function filterEvenNumbersAndSave(array, directory = './') {
  // 验证输入参数
  if (!Array.isArray(array)) {
    throw new Error('第一个参数必须是数组');
  }
  
  // 过滤出偶数
  const evenNumbers = array.filter(num => typeof num === 'number' && num % 2 === 0);
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(directory, randomFileName);
  
  // 将偶数数组转换为JSON格式并保存到文件
  const jsonData = JSON.stringify(evenNumbers, null, 2);
  fs.writeFileSync(filePath, jsonData, 'utf8');
  
  console.log(`偶数过滤完成，结果已保存到: ${filePath}`);
  console.log(`原始数组: [${array.join(', ')}]`);
  console.log(`偶数数组: [${evenNumbers.join(', ')}]`);
  
  return filePath;
}

// 示例用法
if (require.main === module) {
  // 测试数据
  const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
  
  try {
    const savedFilePath = filterEvenNumbersAndSave(testArray);
    console.log(`文件已成功保存: ${savedFilePath}`);
  } catch (error) {
    console.error('发生错误:', error.message);
  }
}

module.exports = { filterEvenNumbersAndSave };