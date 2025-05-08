import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ProprieteesAjoutComponent } from './proprietees-ajout.component';

describe('ProprieteesAjoutComponent', () => {
  let component: ProprieteesAjoutComponent;
  let fixture: ComponentFixture<ProprieteesAjoutComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [ProprieteesAjoutComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(ProprieteesAjoutComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
