import { TestBed } from '@angular/core/testing';

import { GroupeLogiqueService } from './groupe-logique.service';

describe('GroupeLogiqueService', () => {
  let service: GroupeLogiqueService;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    service = TestBed.inject(GroupeLogiqueService);
  });

  it('should be created', () => {
    expect(service).toBeTruthy();
  });
});
