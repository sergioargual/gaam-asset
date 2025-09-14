import { Injectable } from '@angular/core';
import { GlobalConstants } from '../common/global-constants';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class CompanyService {

  private apiUrl = GlobalConstants.SHARE_URL;

  constructor(private http: HttpClient) {}

    getShareholders(): Observable<any> {
      return this.http.get<any>(`${this.apiUrl}/shareholder`);
    }

    getSharesTypeInfo(): Observable<any> {
      return this.http.get<any>(`${this.apiUrl}/share-type`);
    }
}
