import { ComponentFixture, TestBed } from '@angular/core/testing';

import { LibDocumentsComponent } from './lib-documents.component';

describe('LibDocumentsComponent', () => {
  let component: LibDocumentsComponent;
  let fixture: ComponentFixture<LibDocumentsComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [LibDocumentsComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(LibDocumentsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
