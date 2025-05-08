import { TestBed } from '@angular/core/testing';

import { ListerEquipementsResolver } from './lister-equipements.resolver';

describe('ListerEquipementsResolver', () => {
  let resolver: ListerEquipementsResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerEquipementsResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
