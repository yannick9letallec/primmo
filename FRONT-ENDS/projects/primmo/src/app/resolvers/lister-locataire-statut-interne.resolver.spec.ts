import { TestBed } from '@angular/core/testing';

import { ListerLocataireSituationInterneResolver } from './lister-locataire-situation-interne.resolver';

describe('ListerLocataireSituationInterneResolver', () => {
  let resolver: ListerLocataireSituationInterneResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerLocataireSituationInterneResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
