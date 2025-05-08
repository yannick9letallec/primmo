import { ComponentFixture, TestBed } from '@angular/core/testing';

import { InventaireHomePageComponent } from './inventaire-home-page.component';

describe('InventaireHomePageComponent', () => {
  let component: InventaireHomePageComponent;
  let fixture: ComponentFixture<InventaireHomePageComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [InventaireHomePageComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(InventaireHomePageComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
