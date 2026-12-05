import { TestBed } from '@angular/core/testing';

import { ListerTypesDetentionResolver } from './lister-types-detention.resolver';

describe('ListerTypesDetentionResolver', () => {
  let resolver: ListerTypesDetentionResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerTypesDetentionResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
