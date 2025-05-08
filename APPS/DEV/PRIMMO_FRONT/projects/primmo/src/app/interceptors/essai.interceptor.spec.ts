import { TestBed } from '@angular/core/testing';

import { EssaiInterceptor } from './essai.interceptor';

describe('EssaiInterceptor', () => {
  beforeEach(() => TestBed.configureTestingModule({
    providers: [
      EssaiInterceptor
      ]
  }));

  it('should be created', () => {
    const interceptor: EssaiInterceptor = TestBed.inject(EssaiInterceptor);
    expect(interceptor).toBeTruthy();
  });
});
