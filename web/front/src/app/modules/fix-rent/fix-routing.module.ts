import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { FixComponent } from './fix.component';

const routes: Routes = [
  { path: '', component: FixComponent },
  { path: 'detail', loadChildren: () => import('../asset-detail/asset-detail.module').then(m => m.AssetDetailModule) }
];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class FixRoutingModule { }
