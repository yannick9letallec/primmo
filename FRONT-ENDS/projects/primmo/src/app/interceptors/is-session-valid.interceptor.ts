import { HttpInterceptorFn } from '@angular/common/http';

export const isSessionValidInterceptor: HttpInterceptorFn = (req, next) => {
  return next(req);
};
