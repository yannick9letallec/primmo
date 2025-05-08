import { ComponentFixture, TestBed } from '@angular/core/testing';

import { GroupePhysiqueAjoutComponent } from './groupe-physique-ajout.component';

describe('GroupePhysiqueAjoutComponent', () => {
  let component: GroupePhysiqueAjoutComponent;
  let fixture: ComponentFixture<GroupePhysiqueAjoutComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [GroupePhysiqueAjoutComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(GroupePhysiqueAjoutComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
