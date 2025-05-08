import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EquipementsAjoutComponent } from './equipements-ajout.component';

describe('EquipementsAjoutComponent', () => {
  let component: EquipementsAjoutComponent;
  let fixture: ComponentFixture<EquipementsAjoutComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [EquipementsAjoutComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(EquipementsAjoutComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
