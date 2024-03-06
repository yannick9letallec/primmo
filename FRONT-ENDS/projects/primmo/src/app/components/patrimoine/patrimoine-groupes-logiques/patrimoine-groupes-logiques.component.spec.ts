import { ComponentFixture, TestBed } from '@angular/core/testing';

import { PatrimoineGroupesLogiquesComponent } from './patrimoine-groupes-logiques.component';

describe('PatrimoineGroupesLogiquesComponent', () => {
  let component: PatrimoineGroupesLogiquesComponent;
  let fixture: ComponentFixture<PatrimoineGroupesLogiquesComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [PatrimoineGroupesLogiquesComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(PatrimoineGroupesLogiquesComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
