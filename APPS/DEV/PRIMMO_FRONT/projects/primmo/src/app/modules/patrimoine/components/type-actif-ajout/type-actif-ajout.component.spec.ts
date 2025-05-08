import { ComponentFixture, TestBed } from '@angular/core/testing';

import { TypeActifAjoutComponent } from './type-actif-ajout.component';

describe('TypeActifAjoutComponent', () => {
  let component: TypeActifAjoutComponent;
  let fixture: ComponentFixture<TypeActifAjoutComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [TypeActifAjoutComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(TypeActifAjoutComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
