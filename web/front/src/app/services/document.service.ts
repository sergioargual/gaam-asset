import { Injectable } from '@angular/core';
import { GlobalConstants } from '../common/global-constants';
import { HttpClient, HttpEvent, HttpRequest } from '@angular/common/http';
import { Observable } from 'rxjs';
import { DocumentFilters } from '../models/DocumentFilters';
import { Pagination } from '../models/Pagination';

@Injectable({
  providedIn: 'root'
})
export class DocumentService {

  private apiUrl = GlobalConstants.DOCUMENT_URL;
  constructor(private http: HttpClient) { }

  downloadExecutionFile(taskExecutionId: number): Observable<Blob> {
    const url = this.apiUrl + `/file/${taskExecutionId}`;
    return this.http.get(url, {
      responseType: 'blob',
      observe: 'body'
    });
  }

  uploadFile(file: File): Observable<HttpEvent<any>> {
    const formData: FormData = new FormData();
    formData.append('file', file, file.name);

    const url = this.apiUrl + `/upload`;
    
    const req = new HttpRequest('POST', url, formData, {
      reportProgress: true, 
      responseType: 'json'
    });

    return this.http.request(req);
  }

  getAllDocuments(filters : DocumentFilters, pagination: Pagination): Observable<any> {
    return this.http.post<any>(`${this.apiUrl}/retrieve`, { filters: filters.getJSON(), pagination :pagination });
  }
}
