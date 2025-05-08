import { ComponentFixture, TestBed } from '@angular/core/testing';

import { GroupesLogiquesListComponent } from './groupes-logiques-list.component';

describe('GroupesLogiquesListComponent', () => {
  let component: GroupesLogiquesListComponent;
  let fixture: ComponentFixture<GroupesLogiquesListComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [GroupesLogiquesListComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(GroupesLogiquesListComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
