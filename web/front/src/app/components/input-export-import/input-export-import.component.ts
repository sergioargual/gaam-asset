import { Component, EventEmitter, Input, Output } from '@angular/core';

@Component({
  selector: 'app-input-export-import',
  templateUrl: './input-export-import.component.html',
  styleUrls: ['./input-export-import.component.scss']
})
export class InputExportImportComponent {
  @Input()
  id: string = ""
  @Input()
  label: string = ""
  @Input()
  infoText: string = ""
  @Input()
  value: string = ""
  @Input()
  isDisabled = false;
  @Input()
  labelMinSize = 150;
  @Input() loading = false;
  @Input() error = false;
  
  @Output() valueChange = new EventEmitter<string>();
  shown_info = false;

  fileContent: any;

  @Input() file!: File
  @Output() fileChange = new EventEmitter<File>();

  onValueChange(event: Event) {
    const target = event.target as HTMLInputElement;
    if (target) {
      this.value = target.value;
      this.valueChange.emit(this.value);
    }
  }

  importFile(event : any): void {
    const file = event.target.files[0];
    if (file.type === "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet") {
      this.file = file;
      this.value = this.file.name;
      this.fileChange.emit(this.file);
      this.valueChange.emit(this.value);
      // Procesa el archivo cargado según sea necesario
    }
  }

  downloadFile(): void {
      // Guarda el archivo usando un elemento a temporal o un mecanismo similar
      const data = window.URL.createObjectURL(this.file);
      
      const link = document.createElement('a');
      link.href = data;
      link.download = this.value;
      
      // Esto es necesario ya que link.click() no funciona en el último firefox
      link.dispatchEvent(new MouseEvent('click', { bubbles: true, cancelable: true, view: window }));
      
      // Para Firefox es necesario retrasar la revocación del objeto URL
      setTimeout(() => {
        window.URL.revokeObjectURL(data);
        link.remove();
      }, 100);
  }
}
