import { Component } from '@angular/core';
import { Router } from '@angular/router';

@Component({
  selector: 'app-documents',
  templateUrl: './documents.component.html',
  styleUrl: './documents.component.css'
})
export class DocumentsComponent {

  showFileUpload = false;

  constructor(private router: Router) {}

  onUploadComplete(): void {
    this.loadDocuments();
    this.showFileUpload = false;
  }

  loadDocuments(): void {
    console.log('Recargando documentos después de upload...');
  }

}
