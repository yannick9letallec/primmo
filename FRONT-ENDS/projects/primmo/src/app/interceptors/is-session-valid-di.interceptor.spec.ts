import { TestBed } from '@angular/core/testing';

import { IsSessionValidDiInterceptor } from './is-session-valid-di.interceptor';

describe('IsSessionValidDiInterceptor', () => {
  beforeEach(() => TestBed.configureTestingModule({
    providers: [
      IsSessionValidDiInterceptor
      ]
  }));

  it('should be created', () => {
    const interceptor: IsSessionValidDiInterceptor = TestBed.inject(IsSessionValidDiInterceptor);
    expect(interceptor).toBeTruthy();
  });
});
