import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import ExamplesArticle from './examples-article.component';

const routes: Routes = [{ path: '', component: ExamplesArticle }];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class ExamplesArticleRoutingModule { }
