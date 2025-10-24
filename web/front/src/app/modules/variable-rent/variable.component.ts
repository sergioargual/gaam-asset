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
  selector: 'app-variable',
  templateUrl: './variable.component.html',
  styleUrl: './variable.component.css'
})
export class VariableComponent {

  dataLoaded = false;
  headers : any[] = [];
  variableAssetList: Asset[] = []; 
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
    this.assetService.getVariableAsset(this.filtersAssets, this.pagination).subscribe((response: any) => {
      this.variableAssetList = response.variableAssetResponses;
      this.pagination = response.pagination;
      this.dataLoaded=true;
    })
  }

  deleteVariableAsset(variableAsset: Asset){
    if(variableAsset.assetId !== null){

      const dialogRef = this.dialog.open(QuestionDialogComponent, {
        data: { errorMessage: this.translate.instant('messages.confirmDeleteAsset', { name: variableAsset.name }) }
      });

      dialogRef.afterClosed().subscribe(result => {
        if (result) {
          this.assetService.deleteAsset(Number(variableAsset.assetId)).subscribe((response : any) =>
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
