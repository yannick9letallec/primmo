import { TestBed } from '@angular/core/testing';

import { ListerActifsCiblesResolver } from './lister-actifs-cibles.resolver';

describe('ListerActifsCiblesResolver', () => {
  let resolver: ListerActifsCiblesResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerActifsCiblesResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
