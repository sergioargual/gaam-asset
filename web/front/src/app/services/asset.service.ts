import { Injectable } from '@angular/core';
import { GlobalConstants } from '../common/global-constants';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Asset } from '../models/Asset';
import { Filters } from '../models/Filters';
import { Pagination } from '../models/Pagination';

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

      getVariableAsset(filters : Filters, pagination: Pagination): Observable<any> {
        return this.http.post<any>(`${this.apiUrl}/variable-asset`, { filters: filters.getJSON(), pagination :pagination });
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
