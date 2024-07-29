import { TestBed } from '@angular/core/testing';

import { ListerActifsResolver } from './lister-actifs.resolver';

describe('ListerActifsResolver', () => {
  let resolver: ListerActifsResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerActifsResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
