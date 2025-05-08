import { ComponentFixture, TestBed } from '@angular/core/testing';

import { LocatairesAjoutComponent } from './locataires-ajout.component';

describe('LocatairesAjoutComponent', () => {
  let component: LocatairesAjoutComponent;
  let fixture: ComponentFixture<LocatairesAjoutComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [LocatairesAjoutComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(LocatairesAjoutComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
