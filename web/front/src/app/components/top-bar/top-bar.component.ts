import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { environment } from '../../../environments/environment';
import { TranslateService } from '@ngx-translate/core';
import { TranslateModule, TranslateLoader } from '@ngx-translate/core';
import { LoaderService } from '../../services/loader.service';
/*
import { AuthorizationService } from 'src/app/services/authorization.service';
import { LoaderService } from 'src/app/services/loader.service';
import { SharingService } from 'src/app/services/sharing.service';
*/


@Component({
  selector: 'app-top-bar',
  templateUrl: './top-bar.component.html',
  styleUrls: ['./top-bar.component.css']
})
export class TopBarComponent {

  userName : String = "";
  dashboard = environment.dashboardUrl;

  constructor(public router: Router,public loader: LoaderService,  public translateService: TranslateService /*private sharingService: SharingService, private authService : AuthorizationService*/) {}

  ngOnInit() {}

  assetsShow = false;

  logout(){
    //this.authService.logout();
  }

  
  isExamplesArticleActive() {
    const currentPath = this.router.url;
    return currentPath.startsWith('/company');
  }
}
function ngOnInit() {
  throw new Error('Function not implemented.');
}

