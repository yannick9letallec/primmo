import { ComponentFixture, TestBed } from '@angular/core/testing';

import { BackofficeSideComponent } from './backoffice-side.component';

describe('BackofficeSideComponent', () => {
  let component: BackofficeSideComponent;
  let fixture: ComponentFixture<BackofficeSideComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [BackofficeSideComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(BackofficeSideComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
