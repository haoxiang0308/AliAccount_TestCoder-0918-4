import { Pipe, PipeTransform } from '@angular/core';

/**
 * 自定义管道，用于格式化日期。
 * 使用示例: {{ someDate | dateformatter }}
 */
@Pipe({
  name: 'dateformatter'
})
export class DateformatterPipe implements PipeTransform {

  /**
   * 转换输入值为格式化的日期字符串。
   * @param value 输入的日期值，可以是 Date 对象、日期字符串或时间戳。
   * @param format 输出格式，默认为 'YYYY-MM-DD HH:mm:ss'。
   * @returns 格式化后的日期字符串，如果输入无效则返回 'Invalid Date'。
   */
  transform(value: Date | string | number, format: string = 'YYYY-MM-DD HH:mm:ss'): string {
    const date = new Date(value);
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    const hours = String(date.getHours()).padStart(2, '0');
    const minutes = String(date.getMinutes()).padStart(2, '0');
    const seconds = String(date.getSeconds()).padStart(2, '0');

    return format
      .replace('YYYY', String(year))
      .replace('MM', month)
      .replace('DD', day)
      .replace('HH', hours)
      .replace('mm', minutes)
      .replace('ss', seconds);
  }
}