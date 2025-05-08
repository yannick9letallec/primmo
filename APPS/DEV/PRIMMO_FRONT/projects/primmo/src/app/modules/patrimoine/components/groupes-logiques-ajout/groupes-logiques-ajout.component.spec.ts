import { ComponentFixture, TestBed } from '@angular/core/testing';

import { GroupesLogiquesAddComponent } from './groupes-logiques-ajout.component';

describe('GroupesLogiquesAddComponent', () => {
  let component: GroupesLogiquesAddComponent;
  let fixture: ComponentFixture<GroupesLogiquesAddComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [GroupesLogiquesAddComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(GroupesLogiquesAddComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
