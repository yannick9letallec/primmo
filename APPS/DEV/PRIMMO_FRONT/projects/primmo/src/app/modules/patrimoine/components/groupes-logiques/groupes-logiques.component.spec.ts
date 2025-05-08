import { ComponentFixture, TestBed } from '@angular/core/testing';

import { GroupesLogiquesComponent } from './groupes-logiques.component';

describe('GroupesLogiquesComponent', () => {
  let component: GroupesLogiquesComponent;
  let fixture: ComponentFixture<GroupesLogiquesComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [GroupesLogiquesComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(GroupesLogiquesComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
