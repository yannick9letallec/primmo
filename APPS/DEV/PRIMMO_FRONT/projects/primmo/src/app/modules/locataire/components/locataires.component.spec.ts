import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EspaceLocatairesComponent } from './espace-locataires.component';

describe('EspaceLocatairesComponent', () => {
  let component: EspaceLocatairesComponent;
  let fixture: ComponentFixture<EspaceLocatairesComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [EspaceLocatairesComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(EspaceLocatairesComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
