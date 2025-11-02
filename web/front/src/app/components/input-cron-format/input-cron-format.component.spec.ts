import { ComponentFixture, TestBed } from '@angular/core/testing';

import { InputCronFormatComponent } from './input-cron-format.component';

describe('InputCronFormatComponent', () => {
  let component: InputCronFormatComponent;
  let fixture: ComponentFixture<InputCronFormatComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
      declarations: [InputCronFormatComponent]
    });
    fixture = TestBed.createComponent(InputCronFormatComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
