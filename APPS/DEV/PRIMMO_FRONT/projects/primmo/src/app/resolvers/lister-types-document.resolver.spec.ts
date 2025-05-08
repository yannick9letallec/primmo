import { TestBed } from '@angular/core/testing';

import { ListerTypesDocumentResolver } from './lister-types-document.resolver';

describe('ListerTypesDocumentResolver', () => {
  let resolver: ListerTypesDocumentResolver;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    resolver = TestBed.inject(ListerTypesDocumentResolver);
  });

  it('should be created', () => {
    expect(resolver).toBeTruthy();
  });
});
