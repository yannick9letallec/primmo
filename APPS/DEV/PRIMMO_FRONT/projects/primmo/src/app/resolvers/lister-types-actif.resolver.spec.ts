import { TestBed } from '@angular/core/testing';

import { ListerTypesActifResolver } from './lister-types-actif.resolver';

describe('ListerTypesActifResolver', () => {
  let resolver: ListerTypesActifResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerTypesActifResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
