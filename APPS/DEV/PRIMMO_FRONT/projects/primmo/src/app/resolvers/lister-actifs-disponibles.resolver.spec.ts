import { TestBed } from '@angular/core/testing';

import { ListerActifsDisponiblesResolver } from './lister-actifs-disponibles.resolver';

describe('ListerActifsDisponiblesResolver', () => {
  let resolver: ListerActifsDisponiblesResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerActifsDisponiblesResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
