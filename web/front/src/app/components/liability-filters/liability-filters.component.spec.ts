import { ComponentFixture, TestBed } from '@angular/core/testing';

import { LiabilityFiltersComponent } from './liability-filters.component';

describe('LiabilityFiltersComponent', () => {
  let component: LiabilityFiltersComponent;
  let fixture: ComponentFixture<LiabilityFiltersComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [LiabilityFiltersComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(LiabilityFiltersComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
