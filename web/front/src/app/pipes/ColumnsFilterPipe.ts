// columns-filter.pipe.ts
import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'columnsFilter'
})
export class ColumnsFilterPipe implements PipeTransform {
  transform(columns: any[], allowedColumns: string[]): any[] {
    if (!columns || !allowedColumns) return [];
    return columns.filter(column => allowedColumns.includes(column.cod));
  }
}