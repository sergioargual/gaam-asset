import { Component } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import { AssetService } from '../../services/asset.service';
import { VariableAsset } from '../../models/VariableAsset';

@Component({
  selector: 'app-variable',
  templateUrl: './variable.component.html',
  styleUrl: './variable.component.css'
})
export class VariableComponent {

  dataLoaded = false;
  headers : any[] = [];
  variableAssetList: VariableAsset[] = []; 
  data: any[] = [];
  constructor(private translate: TranslateService, private assetService: AssetService) { 

    this.translate.get('headers.asset').subscribe((data: any) => {
      this.headers = data;
    });

    this.getData();

  }

    getData(){

    this.dataLoaded=false; 
    this.assetService.getVariableAsset().subscribe((response: any) => {
      this.variableAssetList = response.variableAssetResponses;
    })


    this.dataLoaded=true;

  }
}
