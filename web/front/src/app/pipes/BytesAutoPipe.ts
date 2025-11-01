import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'bytesAuto'
})
export class BytesAutoPipe implements PipeTransform {
  transform(bytes: number, decimals: number = 2): string {
    if (bytes === 0 || bytes === null || bytes === undefined) return '0 Bytes';
    
    const k = 1024;
    const dm = decimals < 0 ? 0 : decimals;
    const sizes = ['Bytes', 'KB', 'MB', 'GB', 'TB'];
    
    const i = Math.floor(Math.log(bytes) / Math.log(k));
    
    // Para archivos pequeños (menos de 1KB), mostrar en Bytes
    if (i === 0) {
      return `${bytes} Bytes`;
    }
    
    const value = parseFloat((bytes / Math.pow(k, i)).toFixed(dm));
    return `${value} ${sizes[i]}`;
  }
}