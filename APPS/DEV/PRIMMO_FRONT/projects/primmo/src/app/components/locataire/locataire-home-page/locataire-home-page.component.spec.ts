import { ComponentFixture, TestBed } from '@angular/core/testing';

import { LocataireHomePageComponent } from './locataire-home-page.component';

describe('LocataireHomePageComponent', () => {
  let component: LocataireHomePageComponent;
  let fixture: ComponentFixture<LocataireHomePageComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [LocataireHomePageComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(LocataireHomePageComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
