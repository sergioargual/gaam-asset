import { Injectable } from '@angular/core';
import { GlobalConstants } from '../common/global-constants';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class AssetService {

    private apiUrl = GlobalConstants.ASSET_URL;
  
    constructor(private http: HttpClient) {}
  
      getFixAsset(): Observable<any> {
        return this.http.get<any>(`${this.apiUrl}/fixed-asset`);
      }

      getVariableAsset(): Observable<any> {
        return this.http.get<any>(`${this.apiUrl}/variable-asset`);
      }

      deleteAsset(assetId: number): Observable<any> {
        return this.http.delete<any>(`${this.apiUrl}/${assetId}`);
      }
}
