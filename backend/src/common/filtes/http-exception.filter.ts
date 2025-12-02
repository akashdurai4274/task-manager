import {
  ExceptionFilter,
  Catch,
  ArgumentsHost,
  HttpException,
  HttpStatus,
} from '@nestjs/common';
import { Request, Response } from 'express';
import { QueryFailedError } from 'typeorm';

@Catch()
export class AllExceptionsFilter implements ExceptionFilter {
  catch(exception: unknown, host: ArgumentsHost) {
    const ctx = host.switchToHttp();
    const response = ctx.getResponse<Response>();
    const request = ctx.getRequest<Request>();

    const isProduction = process.env.NODE_ENV?.trim() === 'production';

    let status = HttpStatus.INTERNAL_SERVER_ERROR;
    let message: string | any = 'Internal server error';
    let errorResponse: any = {};
    let stack: string | HttpStatus = '';

    // Handle NestJS built-in HttpExceptions
    if (exception instanceof HttpException) {
      status = exception.getStatus();
      const res = exception.getResponse();
      if (typeof res === 'string') {
        message = res;
      } else if (typeof res === 'object') {
        message = (res as any).message || message;
        errorResponse = res;
      }
    }

    // Handle Postgres / TypeORM QueryFailedError
    else if (exception instanceof QueryFailedError) {
      const driverError: any = exception.driverError;

      switch (driverError.code) {
        case '23505': // unique_violation
          status = HttpStatus.CONFLICT;
          message = 'Duplicate key value violates unique constraint';
          break;
        case '23503': // foreign_key_violation
          status = HttpStatus.BAD_REQUEST;
          message = 'Foreign key constraint violation';
          break;
        case '23502': // not_null_violation
          status = HttpStatus.BAD_REQUEST;
          message = `Null value in column "${driverError.column}" violates not-null constraint`;
          break;
        default:
          status = HttpStatus.BAD_REQUEST;
          message = driverError.detail || message;
      }
    }

    response.status(status).json({
      success: false,
      message,
      ...(!isProduction
        ? {
            statusCode: status,
            path: request.url,
            stack,
            error: (exception as any).message || exception,
          }
        : {}),
    });
  }
}
