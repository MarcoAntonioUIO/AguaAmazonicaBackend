import {
  Body,
  Controller,
  Get,
  HttpCode,
  HttpStatus,
  Post,
  Req,
} from '@nestjs/common';

import { Request } from 'express';

import { Authorize } from '../../common/decorators/authorize.decorator.js';
import { AuthenticatedUser } from '../../common/interfaces/authenticated-user.interface.js';

import { AuthService } from './auth.service.js';
import { LoginDto } from './dto/login.dto.js';

type AuthenticatedRequest = Request & {
  user: AuthenticatedUser;
};

@Controller('auth')
export class AuthController {
  constructor(private readonly authService: AuthService) {}

  // Endpoint público: no requiere autenticación.
  @Post('login')
  @HttpCode(HttpStatus.OK)
  async login(@Body() dto: LoginDto) {
    return this.authService.login(dto);
  }

  // Endpoint privado: requiere un JWT válido.
  @Get('profile')
  @Authorize()
  getProfile(@Req() request: AuthenticatedRequest) {
    return request.user;
  }

  // Endpoint privado: requiere el rol SUPER_ADMIN.
  @Get('admin-check')
  @Authorize('SUPER_ADMIN')
  adminCheck(@Req() request: AuthenticatedRequest) {
    return {
      message: 'Acceso autorizado para SUPER_ADMIN.',
      usuario_id: request.user.usuario_id,
      roles: request.user.roles,
    };
  }
}