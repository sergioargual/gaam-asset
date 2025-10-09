import { Component } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import { AssetService } from '../../services/asset.service';
import { FixAsset } from '../../models/FixAsset';

@Component({
  selector: 'app-fix',
  templateUrl: './fix.component.html',
  styleUrl: './fix.component.css'
})
export class FixComponent {

  dataLoaded = false;
  headers : any[] = [];
  fixAssetList: FixAsset[] = []; 
  data: any[] = [];
  constructor(private translate: TranslateService, private assetService: AssetService) { 

    this.translate.get('headers.asset').subscribe((data: any) => {
      this.headers = data;
    });

    this.getData();

  }

    getData(){

    this.dataLoaded=false; 
    this.assetService.getFixAsset().subscribe((response: any) => {
      this.fixAssetList = response.fixAssetResponses;
    })


    this.dataLoaded=true;

  }

}
