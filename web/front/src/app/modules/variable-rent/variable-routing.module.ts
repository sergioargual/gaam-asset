import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { VariableComponent } from './variable.component';

const routes: Routes = [
  { path: '', component: VariableComponent }
];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class VariableRoutingModule { }
