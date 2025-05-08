import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ActifsAjoutComponent } from './actifs-ajout.component';

describe('ActifsAjoutComponent', () => {
  let component: ActifsAjoutComponent;
  let fixture: ComponentFixture<ActifsAjoutComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [ActifsAjoutComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(ActifsAjoutComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
