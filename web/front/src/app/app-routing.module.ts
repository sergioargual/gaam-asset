import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';

export const routes: Routes = [
  { 
    path: 'examples-article', 
    loadChildren: () => import('./modules/examples-article/examples-article.module').then(m => m.ExamplesArticleModule),
    //canActivate: [AuthGuard]  
  },
  { 
    path: 'dashboard', 
    loadChildren: () => import('./modules/dashboard/dashboard.module').then(m => m.DashboardModule),
    //canActivate: [AuthGuard] 
  },
  { 
    path: '**',
    redirectTo: '/examples-article',
    pathMatch: 'full'
  }
];

@NgModule({
  imports: [RouterModule.forRoot(routes)],
  exports: [RouterModule]
})
export class AppRoutingModule { }
