import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: any, format: string = 'MM/dd/yyyy'): string {
    if (!value) {
      return '';
    }

    const date = new Date(value);
    
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // Format options based on the input format string
    switch (format) {
      case 'short':
        return date.toLocaleDateString();
      case 'long':
        return date.toLocaleDateString('en-US', { 
          weekday: 'long', 
          year: 'numeric', 
          month: 'long', 
          day: 'numeric' 
        });
      case 'MM/dd/yyyy':
        return ('0' + (date.getMonth() + 1)).slice(-2) + '/' + 
               ('0' + date.getDate()).slice(-2) + '/' + 
               date.getFullYear();
      case 'dd/MM/yyyy':
        return ('0' + date.getDate()).slice(-2) + '/' + 
               ('0' + (date.getMonth() + 1)).slice(-2) + '/' + 
               date.getFullYear();
      case 'yyyy-MM-dd':
        return date.getFullYear() + '-' + 
               ('0' + (date.getMonth() + 1)).slice(-2) + '-' + 
               ('0' + date.getDate()).slice(-2);
      case 'full':
        return date.toLocaleDateString('en-US', { 
          weekday: 'long', 
          year: 'numeric', 
          month: 'long', 
          day: 'numeric' 
        }) + ', ' + 
        date.toLocaleTimeString('en-US');
      default:
        return date.toLocaleDateString();
    }
  }
}