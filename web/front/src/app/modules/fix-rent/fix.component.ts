import { Component } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import { AssetService } from '../../services/asset.service';
import { Asset } from '../../models/Asset';
import { QuestionDialogComponent } from '../../components/question-dialog/question-dialog.component';
import { MatDialog } from '@angular/material/dialog';
import { MatSnackBar } from '@angular/material/snack-bar';
import { Filters } from '../../models/Filters';
import { Pagination } from '../../models/Pagination';

@Component({
  selector: 'app-fix',
  templateUrl: './fix.component.html',
  styleUrl: './fix.component.css'
})
export class FixComponent {

  dataLoaded = false;
  headers : any[] = [];
  fixAssetList: Asset[] = []; 
  data: any[] = [];
  filtersAssets : Filters = new Filters("", 0, 0, 0);
  pagination : Pagination = new Pagination()
  constructor(private translate: TranslateService, private assetService: AssetService, private dialog: MatDialog,
    private _snackBar: MatSnackBar) { 

    this.translate.get('headers.asset').subscribe((data: any) => {
      this.headers = data;
    });

    const filters = sessionStorage.getItem("filters-assets-gaam");
    if(filters != null && filters != ""){
      this.filtersAssets.fromPersistedJSON(JSON.parse(filters));
    }

    this.getData();

  }

  getData(){
    this.dataLoaded=false; 
    this.assetService.getFixAsset().subscribe((response: any) => {
      this.fixAssetList = response.fixAssetResponses;
      this.dataLoaded=true;
    })
  }

  
  deleteFixAsset(fixAsset: Asset){
    if(fixAsset.assetId !== null){
  
      const dialogRef = this.dialog.open(QuestionDialogComponent, {
        data: { errorMessage: this.translate.instant('messages.confirmDeleteAsset', { name: fixAsset.name }) }
      });
  
      dialogRef.afterClosed().subscribe(result => {
        if (result) {
          this.assetService.deleteAsset(Number(fixAsset.assetId)).subscribe((response : any) =>
          {
            this.getData();
          })
        }
      });
    }
  }

  onFiltersChange(newFilters: Filters) {
    this.filtersAssets = newFilters;
    sessionStorage.setItem("filters-assets-gaam", JSON.stringify(this.filtersAssets.getJSONtoPersist()));
    this.getData()
  }
}
