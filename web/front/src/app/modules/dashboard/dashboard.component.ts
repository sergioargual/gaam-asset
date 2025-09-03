import { Component } from '@angular/core';
import { DomSanitizer, SafeResourceUrl } from '@angular/platform-browser';
import { environment } from '../../../environments/environment';


@Component({
  selector: 'app-dashboard',
  templateUrl: './dashboard.component.html',
  styleUrls: ['./dashboard.component.scss']
})
export class DashboardComponent {
  url: string = environment.dashboardUrl;

  dashboardUrl: SafeResourceUrl | undefined;
  
  constructor(public sanitizer: DomSanitizer) {}

  ngOnInit(): void {
    this.dashboardUrl= this.sanitizer.bypassSecurityTrustResourceUrl(this.url);
  }  
}
