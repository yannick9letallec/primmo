import { TestBed } from '@angular/core/testing';

import { ListerGroupesLogiquesResolver } from './lister-groupes-logiques.resolver';

describe('ListerGroupesLogiquesResolver', () => {
  let resolver: ListerGroupesLogiquesResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerGroupesLogiquesResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
