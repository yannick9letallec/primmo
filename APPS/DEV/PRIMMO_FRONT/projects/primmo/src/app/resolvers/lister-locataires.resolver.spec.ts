import { TestBed } from '@angular/core/testing';

import { ListerLocatairesResolver } from './lister-locataires.resolver';

describe('ListerLocatairesResolver', () => {
  let resolver: ListerLocatairesResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerLocatairesResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
