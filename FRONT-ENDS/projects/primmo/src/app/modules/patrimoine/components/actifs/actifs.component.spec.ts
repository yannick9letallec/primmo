import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ProprieteesComponent } from './proprietees.component';

describe('ProprieteesComponent', () => {
  let component: ProprieteesComponent;
  let fixture: ComponentFixture<ProprieteesComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [ProprieteesComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(ProprieteesComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
