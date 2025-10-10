import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { VariableComponent } from './variable.component';

const routes: Routes = [
  { path: '', component: VariableComponent },
  { path: 'detail', loadChildren: () => import('../asset-detail/asset-detail.module').then(m => m.AssetDetailModule) }
];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class VariableRoutingModule { }
