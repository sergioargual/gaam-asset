import { Component, EventEmitter, Output } from '@angular/core';
import { DocumentService } from '../../services/document.service';
import { TranslateService } from '@ngx-translate/core';

@Component({
  selector: 'app-file-upload',
  templateUrl: './file-upload.component.html',
  styleUrl: './file-upload.component.css'
})
export class FileUploadComponent {

  selectedFile: File | null = null;
  uploadProgress = 0;
  uploadMessage = '';
  isSuccess = false;
  showModal = true;
  uploading = false; // Nueva variable para controlar estado

  @Output() uploadComplete = new EventEmitter<void>();
  @Output() closeModal = new EventEmitter<void>();

  constructor(private documentService: DocumentService, public translateService: TranslateService) {
    
  }

  onFileSelected(event: any): void {
    this.selectedFile = event.target.files[0];
    this.uploadMessage = '';
    this.uploadProgress = 0;
    this.isSuccess = false;
  }

  uploadFile(): void {
    if (!this.selectedFile) {
      this.uploadMessage = 'Por favor selecciona un archivo';
      this.isSuccess = false;
      return;
    }

    this.uploading = true;
    this.uploadMessage = 'Subiendo archivo...';

    this.documentService.uploadFile(this.selectedFile).subscribe({
      next: (event: any) => {
        if (event.type === 1) { // UploadProgress
          this.uploadProgress = Math.round(100 * event.loaded / event.total);
        } else if (event.type === 4) { // Response
          this.uploadMessage = 'Archivo subido exitosamente!';
          this.isSuccess = true;
          this.uploadProgress = 100;
          this.uploading = false;
          this.selectedFile = null;
          
          // Reset file input
          const fileInput = document.querySelector('input[type="file"]') as HTMLInputElement;
          if (fileInput) fileInput.value = '';

        }
      },
      error: (error) => {
        this.uploadMessage = 'Error al subir el archivo: ' + error.message;
        this.isSuccess = false;
        this.uploadProgress = 0;
        this.uploading = false;
      }
    });
  }

  onClose(): void {
    this.closeModal.emit();
  }

  closeAfterSuccess(): void {
    this.uploadComplete.emit();
    this.closeModal.emit();
  }
}