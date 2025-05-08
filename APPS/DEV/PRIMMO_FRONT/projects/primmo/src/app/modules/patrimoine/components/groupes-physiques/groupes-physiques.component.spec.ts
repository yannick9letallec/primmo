import { ComponentFixture, TestBed } from '@angular/core/testing';

import { GroupesPhysiquesComponent } from './groupes-physiques.component';

describe('GroupesPhysiquesComponent', () => {
  let component: GroupesPhysiquesComponent;
  let fixture: ComponentFixture<GroupesPhysiquesComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [GroupesPhysiquesComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(GroupesPhysiquesComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
