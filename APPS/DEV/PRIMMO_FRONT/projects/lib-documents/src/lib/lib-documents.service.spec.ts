import { TestBed } from '@angular/core/testing';

import { LibDocumentsService } from './lib-documents.service';

describe('LibDocumentsService', () => {
  let service: LibDocumentsService;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    service = TestBed.inject(LibDocumentsService);
  });

  it('should be created', () => {
    expect(service).toBeTruthy();
  });
});
