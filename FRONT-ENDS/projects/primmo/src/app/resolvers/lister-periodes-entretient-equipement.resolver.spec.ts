import { TestBed } from '@angular/core/testing';

import { ListerPeriodesEntretientEquipementResolver } from './lister-periodes-entretient-equipement.resolver';

describe('ListerPeriodesEntretientEquipementResolver', () => {
  let resolver: ListerPeriodesEntretientEquipementResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerPeriodesEntretientEquipementResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
