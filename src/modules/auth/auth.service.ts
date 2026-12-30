
import {
  Injectable,
  UnauthorizedException,
} from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import * as argon2 from 'argon2';

import { PrismaService } from '../../database/prisma.service.js';
import { LoginDto } from './dto/login.dto.js';

@Injectable()
export class AuthService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly jwtService: JwtService,
  ) {}

  async login(dto: LoginDto) {
    const usuario = await this.prisma.usuario.findUnique({
      where: {
        email: dto.email.toLowerCase().trim(),
      },
      select: {
        usuario_id: true,
        empresa_id: true,
        sucursal_id: true,
        nombre: true,
        apellido: true,
        email: true,
        password_hash: true,
        estado: true,
        usuario_rol: {
          select: {
            rol: {
              select: {
                nombre: true,
                estado: true,
              },
            },
          },
        },
      },
    });

    if (!usuario || usuario.estado !== 'ACTIVO') {
      throw new UnauthorizedException(
        'Credenciales incorrectas o cuenta inactiva.',
      );
    }

    let passwordValid = false;

    try {
      passwordValid = await argon2.verify(
        usuario.password_hash,
        dto.password,
      );
    } catch {
      passwordValid = false;
    }

    if (!passwordValid) {
      throw new UnauthorizedException(
        'Credenciales incorrectas o cuenta inactiva.',
      );
    }

    const roles = usuario.usuario_rol
      .filter((relacion) => relacion.rol.estado === 'ACTIVO')
      .map((relacion) => relacion.rol.nombre);

    const payload = {
      sub: usuario.usuario_id,
      empresaId: usuario.empresa_id,
      sucursalId: usuario.sucursal_id,
      roles,
    };

    await this.prisma.usuario.update({
      where: {
        usuario_id: usuario.usuario_id,
      },
      data: {
        ultimo_acceso: new Date(),
      },
    });

    const accessToken = await this.jwtService.signAsync(payload);

    return {
      access_token: accessToken,
      token_type: 'Bearer',
      expires_in: 900,
      user: {
        usuario_id: usuario.usuario_id,
        empresa_id: usuario.empresa_id,
        sucursal_id: usuario.sucursal_id,
        nombre: usuario.nombre,
        apellido: usuario.apellido,
        email: usuario.email,
        roles,
      },
    };
  }
}
