import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';

export const routes: Routes = [
  { 
    path: 'company', 
    loadChildren: () => import('./modules/company/company.module').then(m => m.CompanyModule),
    //canActivate: [AuthGuard]  
  },
  { 
    path: 'dashboard', 
    loadChildren: () => import('./modules/dashboard/dashboard.module').then(m => m.DashboardModule),
    //canActivate: [AuthGuard] 
  },
  { 
    path: '**',
    redirectTo: '/company',
    pathMatch: 'full'
  }
];

@NgModule({
  imports: [RouterModule.forRoot(routes)],
  exports: [RouterModule]
})
export class AppRoutingModule { }
