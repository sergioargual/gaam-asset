import { ComponentFixture, TestBed } from '@angular/core/testing';

import { InputExportImportComponent } from './input-export-import.component';

describe('InputExportImportComponent', () => {
  let component: InputExportImportComponent;
  let fixture: ComponentFixture<InputExportImportComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
      declarations: [InputExportImportComponent]
    });
    fixture = TestBed.createComponent(InputExportImportComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
