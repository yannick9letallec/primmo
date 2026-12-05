import { TestBed } from '@angular/core/testing';

import { EssaiInterceptorInterceptor } from './essai-interceptor.interceptor';

describe('EssaiInterceptorInterceptor', () => {
  beforeEach(() => TestBed.configureTestingModule({
    providers: [
      EssaiInterceptorInterceptor
      ]
  }));

  it('should be created', () => {
    const interceptor: EssaiInterceptorInterceptor = TestBed.inject(EssaiInterceptorInterceptor);
    expect(interceptor).toBeTruthy();
  });
});
