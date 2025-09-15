import { CommonModule } from "@angular/common";
import { HeroSectionComponent } from "../../components/hero-section/hero-section.component";
import { TranslateService } from "@ngx-translate/core";
import { Component, ViewChild, ElementRef, AfterViewInit } from '@angular/core';
import { Chart, registerables } from 'chart.js';
import { NgxSkeletonLoaderModule } from 'ngx-skeleton-loader';
import { Shareholder } from "../../models/Shareholder";
import { CompanyService } from "../../services/company.service";
import { ColumnsFilterPipe } from "../../pipes/ColumnsFilterPipe";
import { ShareType } from "../../models/ShareType";


@Component({
  selector: 'app-company',
  templateUrl: './company.component.html',
  styleUrls: ['./company.component.css']
})
export default class CompanyComponent implements AfterViewInit{
  dataLoaded = false;
  headers : any[] = [];
  shareTypeList: ShareType[] = []; 
  shareholdersList: Shareholder[] = []; 
  datasets: any[] = [];
  labels: any[] = [];
  data: any[] = [];

  @ViewChild('chartCanvas') chartCanvas!: ElementRef;
  private chart: any;

  ngAfterViewInit() {
    this.createChart();
  }

  constructor(private translate: TranslateService, private companyService: CompanyService) {

    Chart.register(...registerables);

    this.translate.get('headers.company').subscribe((data: any) => {
      this.headers = data;
    });

    this.getData();
  }


  getData(){

    this.dataLoaded=false; 
    this.companyService.getShareholders().subscribe((response: any) => {
      this.shareholdersList = response.sharesByShareholderResponseList;
    })

    this.companyService.getSharesTypeInfo().subscribe((response: any) => {
      this.shareTypeList = response.shareTypeResponses;
    })

    this.dataLoaded=true;

  }

  createChart() {
    if (this.chartCanvas?.nativeElement) {
      this.chart = new Chart(this.chartCanvas.nativeElement, {
        type: 'line', 
        data: {
          labels: ['Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo',
                  'Junio', 'Julio', 'Agosto', 'Septiembre', 'Octubre', 
                  'Noviembre', 'Diciembre'],
          datasets: [{
            data: [2.5, 4, 3, 5, 3.5, 7, 3.8, 9, 15, 11.5, 12, 20]
          }]
        },
        options: {
          responsive: true,
          maintainAspectRatio: false,
          plugins: {
            legend: {
              display: false 
            }
          }
        }
      });
    }
  }

}
