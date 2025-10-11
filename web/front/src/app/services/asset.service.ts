import { Injectable } from '@angular/core';
import { GlobalConstants } from '../common/global-constants';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Asset } from '../models/Asset';

@Injectable({
  providedIn: 'root'
})
export class AssetService {

    private apiUrl = GlobalConstants.ASSET_URL;
  
    constructor(private http: HttpClient) {}
  
      getAsset(assetId: number): Observable<Asset> {
        return this.http.get<Asset>(`${this.apiUrl}/${assetId}`);
      }

      getFixAsset(): Observable<any> {
        return this.http.get<any>(`${this.apiUrl}/fixed-asset`);
      }

      getVariableAsset(): Observable<any> {
        return this.http.get<any>(`${this.apiUrl}/variable-asset`);
      }

      deleteAsset(assetId: number): Observable<any> {
        return this.http.delete<any>(`${this.apiUrl}/${assetId}`);
      }

      createAsset(newAsset: Asset): Observable<Asset> {
        return this.http.post<Asset>(this.apiUrl + '/add', newAsset);
      }

      updateAsset(assetId: number, assetUpdated: Asset): Observable<Asset> {
        return this.http.put<Asset>(`${this.apiUrl}/${assetId}`, assetUpdated);
      }
}
