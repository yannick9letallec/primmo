import { ComponentFixture, TestBed } from '@angular/core/testing';

import { TypeActifComponent } from './type-actif.component';

describe('TypeActifComponent', () => {
  let component: TypeActifComponent;
  let fixture: ComponentFixture<TypeActifComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [TypeActifComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(TypeActifComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
