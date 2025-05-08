import { ComponentFixture, TestBed } from '@angular/core/testing';

import { BanetteComponent } from './banette.component';

describe('BanetteComponent', () => {
  let component: BanetteComponent;
  let fixture: ComponentFixture<BanetteComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [BanetteComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(BanetteComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
