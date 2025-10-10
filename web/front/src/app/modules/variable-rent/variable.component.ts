import { Component } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import { AssetService } from '../../services/asset.service';
import { Asset } from '../../models/Asset';
import { QuestionDialogComponent } from '../../components/question-dialog/question-dialog.component';
import { MatDialog } from '@angular/material/dialog';
import { MatSnackBar } from '@angular/material/snack-bar';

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
  constructor(private translate: TranslateService, private assetService: AssetService, private dialog: MatDialog,
    private _snackBar: MatSnackBar) { 

    this.translate.get('headers.asset').subscribe((data: any) => {
      this.headers = data;
    });

    this.getData();

  }

  getData(){

    this.dataLoaded=false; 
    this.assetService.getVariableAsset().subscribe((response: any) => {
      this.variableAssetList = response.variableAssetResponses;
      this.dataLoaded=true;
    })
  }

  deleteVariableAsset(variableAsset: Asset){
    if(variableAsset.assetId !== null){

      const dialogRef = this.dialog.open(QuestionDialogComponent, {
        data: { errorMessage: this.translate.instant('messages.confirmDeleteTask', { variableAssetName: variableAsset.name }) }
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
}
