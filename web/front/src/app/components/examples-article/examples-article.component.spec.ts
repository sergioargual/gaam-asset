import { ComponentFixture, TestBed } from '@angular/core/testing';

import ExamplesArticleComponent from './examples-article.component';

describe('ExamplesArticleComponent', () => {
  let component: ExamplesArticleComponent;
  let fixture: ComponentFixture<ExamplesArticleComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ExamplesArticleComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(ExamplesArticleComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
