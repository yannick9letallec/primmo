import { ComponentFixture, TestBed } from '@angular/core/testing';

import { OffreCommercialeComponent } from './offre-commerciale.component';

describe('OffreCommercialeComponent', () => {
  let component: OffreCommercialeComponent;
  let fixture: ComponentFixture<OffreCommercialeComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [OffreCommercialeComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(OffreCommercialeComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
