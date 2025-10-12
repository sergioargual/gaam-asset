import { Component, OnInit } from '@angular/core';
import { Asset } from '../../models/Asset';
import { SelectOption } from '../../models/SelectOption';
import { MatDialog } from '@angular/material/dialog';
import { MatSnackBar } from '@angular/material/snack-bar';
import { ActivatedRoute, Router } from '@angular/router';
import { TranslateService } from '@ngx-translate/core';
import { AssetService } from '../../services/asset.service';
import * as _lodash from 'lodash';
import { Observable } from 'rxjs';

@Component({
  selector: 'app-asset-detail',
  templateUrl: './asset-detail.component.html',
  styleUrl: './asset-detail.component.css'
})
export class AssetDetailComponent implements OnInit {
  id!: number;
  type_cod: string | undefined;

  asset: Asset = {
    assetId: null,
    name: "",
    description: "",
    sector: "",
    isin: "",
    ticker: "",
    urlWeb: "",
    shares: "",
    marketExchange: "",
    assetTypeCod: ""
  };

  typeOptions: SelectOption[] = [
    {value: 1, label: "F"},
    {value: 2, label: "V"}
  ];

  assetWithoutChanges!: Asset;
  originalDesc = "";
  shown_info = "";
  loading = false;
  generationTypeOptions: SelectOption[] = [];
  assetNameError = false;
  assetTypeError = false;

  constructor(
    private route: ActivatedRoute, 
    private assetService: AssetService, 
    private router: Router,
    private _snackBar: MatSnackBar, 
    private translateService: TranslateService, 
    private dialog: MatDialog
  ) {
    // Inicializar en el constructor después de que translateService esté disponible
    this.initializeGenerationTypeOptions();
  }

  ngOnInit() {
    this.route.params.subscribe(params => {
      this.id = params['id'];
    
      if (this.id) {
        this.loading = true;
        this.assetService.getAsset(this.id).subscribe((asset: Asset) => {
          this.asset = asset;
          this.assetWithoutChanges = _lodash.cloneDeep(asset);
          this.loading = false;
          this.originalDesc = this.asset.name;
          this.type_cod = asset.assetTypeCod;
        });
      }
    });
  }

  private initializeGenerationTypeOptions(): void {
    this.translateService.get([
      'filters.variableAsset',
      'filters.fixAsset'
    ]).subscribe(translations => {
      this.generationTypeOptions = [
        { value: 1, label: translations['filters.variableAsset'] },
        { value: 2, label: translations['filters.fixAsset'] }
      ];
    });
  }

  triggerSaveAsset() {
    const assetOperation = this.saveOrUpdateAsset();
  
    if (assetOperation instanceof Observable) {
      assetOperation.subscribe({
        next: (asset: Asset) => {
          this.finalizeAssetSave(asset, this.id ? "messages.editAssetOk" : "messages.newAssetOk", true);
        },
        error: (error: any) => {
        }
      });
    }else{
      if(assetOperation == true){
        this.navigateToAsset();
      }
    }
  }

  saveOrUpdateAsset(): Observable<Asset> | boolean {
        // si tiene id (no es creación), no tiene estado rechazado y no hay cambios, no hacemos nada
    if(this.id &&  _lodash.isEqual(this.asset, this.assetWithoutChanges)){
      // no hay cambios, volvemos al listado
      return true;
    }else{
      if (this.id) {
        return this.assetService.updateAsset(this.id, this.asset);
      } else {
        return this.assetService.createAsset(this.asset);
      }
    }
  }

  finalizeAssetSave(asset: Asset, successMessageKey: string, backToAsset: boolean): void {
    this.asset = asset;
    this.assetWithoutChanges = _lodash.cloneDeep(asset);
    
    if(this.asset.assetId){
      this.id = this.asset.assetId;
    }
      
    if(backToAsset){
      this.navigateToAsset();
    }
    this.showSuccessNotification(successMessageKey);
  }

  navigateToAsset(): void {
    this.router.navigate(['/company']);
  }

  showSuccessNotification(messageKey: string): void {
    this._snackBar.open(
      this.translateService.instant(messageKey),
      "Ok",
      { duration: 5000 }
    );
  }

  public assetToOption(): number {
    const selectedOption = this.typeOptions.find(
      option => option.label === this.asset.assetTypeCod
    );
    return selectedOption ? selectedOption.value : -1;
  }

  public optionToAsset(value: any){
    const selectedOption = this.typeOptions.find(option => option.value.toString() === value);
    if (selectedOption) {
      this.asset.assetTypeCod = selectedOption.label;
    }
  }

}

