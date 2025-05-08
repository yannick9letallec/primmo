import { ComponentFixture, TestBed } from '@angular/core/testing';

import { PatrimoineHomePageComponent } from './patrimoine-home-page.component';

describe('PatrimoineHomePageComponent', () => {
  let component: PatrimoineHomePageComponent;
  let fixture: ComponentFixture<PatrimoineHomePageComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [PatrimoineHomePageComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(PatrimoineHomePageComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
