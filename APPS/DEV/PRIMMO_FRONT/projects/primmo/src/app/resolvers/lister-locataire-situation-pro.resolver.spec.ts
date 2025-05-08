import { TestBed } from '@angular/core/testing';

import { ListerLocataireSituationProResolver } from './lister-locataire-situation-pro.resolver';

describe('ListerLocataireSituationProResolver', () => {
  let resolver: ListerLocataireSituationProResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerLocataireSituationProResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
