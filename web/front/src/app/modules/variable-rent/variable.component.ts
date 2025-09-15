import { Component } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';

@Component({
  selector: 'app-variable',
  templateUrl: './variable.component.html',
  styleUrl: './variable.component.css'
})
export class VariableComponent {

  dataLoaded = false;
  headers : any[] = [];
  shareTypeList: any[] = []; 
  shareholdersList: any[] = []; 
  datasets: any[] = [];
  labels: any[] = [];
  data: any[] = [];
  constructor(private translate: TranslateService){

    this.translate.get('headers.asset').subscribe((data: any) => {
      this.headers = data;
    });

  }
}
