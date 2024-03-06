import { ComponentFixture, TestBed } from '@angular/core/testing';

import { PatrimoineProprieteesComponent } from './patrimoine-proprietees.component';

describe('PatrimoineProprieteesComponent', () => {
  let component: PatrimoineProprieteesComponent;
  let fixture: ComponentFixture<PatrimoineProprieteesComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [PatrimoineProprieteesComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(PatrimoineProprieteesComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
