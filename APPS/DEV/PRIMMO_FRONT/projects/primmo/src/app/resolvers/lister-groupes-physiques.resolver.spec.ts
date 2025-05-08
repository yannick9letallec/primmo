import { TestBed } from '@angular/core/testing';

import { ListerGroupesPhysiquesResolver } from './lister-groupes-physiques.resolver';

describe('ListerGroupesPhysiquesResolver', () => {
  let resolver: ListerGroupesPhysiquesResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerGroupesPhysiquesResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
