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

}
