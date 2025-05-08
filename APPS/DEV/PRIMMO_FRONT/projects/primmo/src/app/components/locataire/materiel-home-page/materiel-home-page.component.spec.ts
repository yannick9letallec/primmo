import { ComponentFixture, TestBed } from '@angular/core/testing';

import { MaterielHomePageComponent } from './materiel-home-page.component';

describe('MaterielHomePageComponent', () => {
  let component: MaterielHomePageComponent;
  let fixture: ComponentFixture<MaterielHomePageComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [MaterielHomePageComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(MaterielHomePageComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
