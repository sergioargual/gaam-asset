import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';
import { BehaviorSubject } from 'rxjs/internal/BehaviorSubject';

@Injectable({
  providedIn: 'root'
})

export class LoaderService {
  private loadingSubject = new BehaviorSubject<boolean>(false);

  setLoading(loading: boolean) {
    this.loadingSubject.next(loading);
  }

  get isLoading$(): Observable<boolean> {
    return this.loadingSubject.asObservable();
  }
}