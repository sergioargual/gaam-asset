import { Injectable } from '@angular/core';
import { GlobalConstants } from '../common/global-constants';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Filters } from '../models/Filters';
import { Pagination } from '../models/Pagination';
import { LiabilityFilters } from '../models/LiabilityFilters';

@Injectable({
  providedIn: 'root'
})
export class LiabilityService {

  private apiUrl = GlobalConstants.LIABILITY_URL;

  constructor(private http: HttpClient) {}

  getAllLiabilities(filters : LiabilityFilters, pagination: Pagination): Observable<any> {
    return this.http.post<any>(`${this.apiUrl}/liability`, { filters: filters.getJSON(), pagination :pagination });
  }
}
