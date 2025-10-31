import { Injectable } from '@angular/core';
import { GlobalConstants } from '../common/global-constants';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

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
}
