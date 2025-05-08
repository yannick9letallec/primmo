import { TestBed } from '@angular/core/testing';

import { ListerTypesGroupePhysiqueResolver } from './lister-types-groupe-physique.resolver';

describe('ListerTypesGroupePhysiqueResolver', () => {
  let resolver: ListerTypesGroupePhysiqueResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerTypesGroupePhysiqueResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
