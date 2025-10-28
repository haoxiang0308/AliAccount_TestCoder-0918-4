/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory="./"] - 保存文件的目录路径，默认为当前目录
 * @returns {string} 返回生成的文件名
 */
function filterEvenNumbersAndSave(array, directory = "./") {
    // 过滤出偶数
    const evenNumbers = array.filter(num => num % 2 === 0);
    
    // 生成随机文件名
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = `${directory}/${randomFileName}`;
    
    // 将偶数数组转换为JSON字符串
    const jsonString = JSON.stringify(evenNumbers, null, 2);
    
    // 使用Node.js的fs模块写入文件
    const fs = require('fs');
    
    try {
        fs.writeFileSync(filePath, jsonString, 'utf8');
        console.log(`偶数已过滤并保存到文件: ${filePath}`);
        console.log(`共找到 ${evenNumbers.length} 个偶数:`, evenNumbers);
        return randomFileName;
    } catch (error) {
        console.error('写入文件时发生错误:', error);
        throw error;
    }
}

// 示例使用
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFileName = filterEvenNumbersAndSave(sampleArray);

module.exports = { filterEvenNumbersAndSave };