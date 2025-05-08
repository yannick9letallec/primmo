import { TestBed } from '@angular/core/testing';

import { ListerEtatsEquipementResolver } from './lister-etats-equipement.resolver';

describe('ListerEtatsEquipementResolver', () => {
  let resolver: ListerEtatsEquipementResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerEtatsEquipementResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
