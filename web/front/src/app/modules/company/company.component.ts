import { CommonModule } from "@angular/common";
import { HeroSectionComponent } from "../../components/hero-section/hero-section.component";
import { TranslateService } from "@ngx-translate/core";
import { Component, ViewChild, ElementRef, AfterViewInit } from '@angular/core';
import { Chart, registerables } from 'chart.js';
import { NgxSkeletonLoaderModule } from 'ngx-skeleton-loader';
import { Shareholder } from "../../models/Shareholder";
import { CompanyService } from "../../services/company.service";


@Component({
  selector: 'app-company',
  templateUrl: './company.component.html',
  styleUrls: ['./company.component.css'],
  standalone: true,
  imports: [
    CommonModule,
    HeroSectionComponent
],
})
export default class CompanyComponent implements AfterViewInit{
  dataLoaded = false;
  headersShareType : any[] = [];
  headersShareholders : any[] = [];
  shareTypeList: any[] = []; 
  shareholdersList: Shareholder[] = []; 
  datasets: any[] = [];
  labels: any[] = [];
  data: any[] = [];

  @ViewChild('chartCanvas') chartCanvas!: ElementRef;
  private chart: any;

  ngAfterViewInit() {
    this.createChart();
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

  constructor( private companyService: CompanyService) {

    Chart.register(...registerables);

    this.headersShareType = [
      { cod: 'share type', desc: 'Tipo Acción' },
      { cod: 'vote', desc: 'Voto' },
      { cod: 'quantity', desc: 'Cantidad' },
      { cod: 'free-float', desc: 'Flotante' },
      { cod: 'company-owned shares', desc: 'Autocartera' }
    ];

    this.headersShareholders = [
      { cod: 'name', desc: 'Nombre' },
      { cod: 'shares', desc: 'Acciones' },
      { cod: 'legal entity', desc: 'Persona Jurídica' },
      // { cod: 'valuation', desc: 'Valoración' }
    ];

    this.getData();
  }


  getData(){

    this.dataLoaded=false;
    /*
    this.shareTypeService.getShareType().subscribe((response: any) => {
      this.shareTypeList = response.shareType;
      this.dataLoaded=true;
    })
    */
    this.shareTypeList = [
      {
        shareType: "Tipo A",
        vote: 1,
        quantity: 3000,
        freeFloat: 150,
        companyOwnedShares: 300
      }
    ]
    
    this.companyService.getShareholders().subscribe((response: any) => {
      this.shareholdersList = response.sharesByShareholderResponseList;
      this.dataLoaded=true;
    })
    /*
    this.shareholdersList = [
      {
        name: "Sergio González Acosta",
        shares: 1550,
        percentage: 51.6,
        valuation: 15500
      },
      {
        name: "Alberto González Acosta",
        shares: 500,
        percentage: 16.7,
        valuation: 5000
      },
      {
        name: "Daniel González Acosta",
        shares: 500,
        percentage: 16.7,
        valuation: 5000
      }
    ]
    */

    // this.datasets = [
    //   {
    //     label: 'Ventas 2024',
    //     data: [65, 59, 80, 81, 65, 59, 80, 81, 65, 59, 80, 81],
    //     backgroundColor: ['#3b82f6', '#10b981', '#f59e0b', '#ef4444']
    //   }
    // ]

    this.labels = ['Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo',
                  'Junio', 'Julio', 'Agosto', 'Septiembre', 'Octubre', 
                  'Noviembre', 'Diciembre']


    this.data = [2.5, 4, 3, 5, 3.5, 7, 3.8, 9, 15, 11.5, 12, 20]


  }

}
