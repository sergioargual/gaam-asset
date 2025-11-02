import { Component } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import { AssetService } from '../../services/asset.service';
import { Asset } from '../../models/Asset';
import { QuestionDialogComponent } from '../../components/question-dialog/question-dialog.component';
import { MatDialog } from '@angular/material/dialog';
import { MatSnackBar } from '@angular/material/snack-bar';
import { Filters } from '../../models/Filters';
import { Pagination } from '../../models/Pagination';
import { Liability } from '../../models/Liability';
import { LiabilityFilters } from '../../models/LiabilityFilters';
import { LiabilityService } from '../../services/liability.service';

@Component({
  selector: 'app-fix',
  templateUrl: './fix.component.html',
  styleUrl: './fix.component.css'
})
export class FixComponent {

  dataLoaded = false;
  headers : any[] = [];
  liabilityList: Liability[] = []; 
  data: any[] = [];
  filtersLiabilities : LiabilityFilters = new LiabilityFilters("", 0);
  pagination : Pagination = new Pagination()
  constructor(private translate: TranslateService, private liabilityService: LiabilityService, private dialog: MatDialog,
    private _snackBar: MatSnackBar) { 

    this.translate.get('headers.liability').subscribe((data: any) => {
      this.headers = data;
    });

    const filters = sessionStorage.getItem("filters-liability-gaam");
    if(filters != null && filters != ""){
      this.filtersLiabilities.fromPersistedJSON(JSON.parse(filters));
    }

    this.getData();

  }

  getData(){
    this.dataLoaded=false; 
    this.liabilityService.getAllLiabilities(this.filtersLiabilities, this.pagination).subscribe((response: any) => {
      this.liabilityList = response.liabilitiesResponses;
      this.pagination = response.pagination;
      this.dataLoaded=true;
    })
  }

  deleteLiability(liability: Liability){
    if(liability.liabilityId !== null){

      const dialogRef = this.dialog.open(QuestionDialogComponent, {
        data: { errorMessage: this.translate.instant('messages.confirmDeleteAsset', { name: liability.name }) }
      });

      dialogRef.afterClosed().subscribe(result => {
        if (result) {
        }
      });
    }
  }

  onFiltersChange(newFilters: LiabilityFilters) {
    this.filtersLiabilities = newFilters;
    sessionStorage.setItem("filters-liability-gaam", JSON.stringify(this.filtersLiabilities.getJSONtoPersist()));
    this.getData()
  }
}
