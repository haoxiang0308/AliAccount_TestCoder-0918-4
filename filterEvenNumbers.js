/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory='./'] - 保存文件的目录路径
 * @returns {string} - 返回保存的文件路径
 */
function filterEvenNumbersAndSave(array, directory = './') {
    // 验证输入参数
    if (!Array.isArray(array)) {
        throw new Error('第一个参数必须是数组');
    }

    // 过滤出偶数
    const evenNumbers = array.filter(num => {
        return typeof num === 'number' && num % 2 === 0;
    });

    // 创建随机文件名
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
    const filePath = `${directory}/${randomFileName}`;

    // 将偶数数组转换为JSON字符串
    const jsonData = JSON.stringify(evenNumbers, null, 2);

    // 使用Node.js的fs模块写入文件
    const fs = require('fs');
    
    // 确保目录存在
    if (!fs.existsSync(directory)) {
        fs.mkdirSync(directory, { recursive: true });
    }
    
    // 写入文件
    fs.writeFileSync(filePath, jsonData);
    
    console.log(`偶数数组已保存到文件: ${filePath}`);
    console.log('偶数数组内容:', evenNumbers);
    
    return filePath;
}

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const savedFilePath = filterEvenNumbersAndSave(numbers);
console.log('保存的文件路径:', savedFilePath);

module.exports = { filterEvenNumbersAndSave };