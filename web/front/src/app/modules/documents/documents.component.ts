import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { DocumentFilters } from '../../models/DocumentFilters';
import { Pagination } from '../../models/Pagination';
import { TranslateService } from '@ngx-translate/core';
import { DocumentService } from '../../services/document.service';
import { Document } from '../../models/Document';

@Component({
  selector: 'app-documents',
  templateUrl: './documents.component.html',
  styleUrl: './documents.component.css'
})
export class DocumentsComponent {

  dataLoaded = false;
    headers : any[] = [];
    documentList: Document[] = []; 
    data: any[] = [];
    filtersDocuments : DocumentFilters = new DocumentFilters("");
    pagination : Pagination = new Pagination()

  showFileUpload = false;

  constructor(private router: Router, private translate: TranslateService, private documentService: DocumentService) {

    this.translate.get('headers.document').subscribe((data: any) => {
      this.headers = data;
    });

    const filters = sessionStorage.getItem("filters-document-gaam");
    if(filters != null && filters != ""){
      this.filtersDocuments.fromPersistedJSON(JSON.parse(filters));
    }

    this.getData();
  }

  getData(){

    this.dataLoaded=false; 
    this.documentService.getAllDocuments(this.filtersDocuments, this.pagination).subscribe((response: any) => {
      this.documentList = response.documentResponses;
      this.pagination = response.pagination;
      this.dataLoaded=true;
    })
  }

  onFiltersChange(newFilters: DocumentFilters) {
      this.filtersDocuments = newFilters;
      sessionStorage.setItem("filters-document-gaam", JSON.stringify(this.filtersDocuments.getJSONtoPersist()));
      this.getData()
  }

  onUploadComplete(): void {
    this.loadDocuments();
    this.showFileUpload = false;
  }

  loadDocuments(): void {
    this.getData();
    console.log('Recargando documentos después de upload...');
  }

  downloadFile(documentList: Document){
    this.documentService.downloadDocument(documentList.documentId).subscribe(response => {

      const data = window.URL.createObjectURL(response);
      
      const link = document.createElement('a');
      link.href = data;
      link.download = documentList.fileName;
      
      // Esto es necesario ya que link.click() no funciona en el último firefox
      link.dispatchEvent(new MouseEvent('click', { bubbles: true, cancelable: true, view: window }));
      
      // Para Firefox es necesario retrasar la revocación del objeto URL
      setTimeout(() => {
        window.URL.revokeObjectURL(data);
        link.remove();
      }, 100);
    });
  }

}
