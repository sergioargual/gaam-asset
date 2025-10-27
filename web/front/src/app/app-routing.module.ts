import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';

export const routes: Routes = [
  { 
    path: 'company', 
    loadChildren: () => import('./modules/company/company.module').then(m => m.CompanyModule),
    //canActivate: [AuthGuard]  
  },
  { 
    path: 'balance',
    children: [
      {
        path: '',
        redirectTo: 'fix',
        pathMatch: 'full'
      },
      { 
        path: 'liabilities', 
        loadChildren: () => import('./modules/fix-rent/fix.module').then(m => m.FixModule),
        //canActivate: [AuthGuard]
      }, 
      { 
        path: 'assets', 
        loadChildren: () => import('./modules/variable-rent/variable.module').then(m => m.VariableModule),
        //canActivate: [AuthGuard]
      }
    ],
    pathMatch: 'prefix',
    //canActivate: [AuthGuard] 
  }, 
  { 
    path: 'dashboard', 
    loadChildren: () => import('./modules/dashboard/dashboard.module').then(m => m.DashboardModule),
    //canActivate: [AuthGuard] 
  },
  { path: 'asset-detail', loadChildren: () => import('./modules/asset-detail/asset-detail.module').then(m => m.AssetDetailModule) },
  { 
    path: 'documents', 
    loadChildren: () => import('./modules/documents/documents.module').then(m => m.DocumentsModule),
    //canActivate: [AuthGuard]  
  },
  { 
    path: '**',
    redirectTo: '/company',
    pathMatch: 'full'
  },
];

@NgModule({
  imports: [RouterModule.forRoot(routes)],
  exports: [RouterModule]
})
export class AppRoutingModule { }
