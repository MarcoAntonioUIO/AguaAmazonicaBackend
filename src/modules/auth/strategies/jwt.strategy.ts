
import {
  Injectable,
  UnauthorizedException,
} from '@nestjs/common';
import { PassportStrategy } from '@nestjs/passport';
import { ExtractJwt, Strategy } from 'passport-jwt';

import { PrismaService } from '../../../database/prisma.service.js';
import { AuthenticatedUser } from '../../../common/interfaces/authenticated-user.interface.js';

interface JwtPayload {
  sub: number;
}

@Injectable()
export class JwtStrategy extends PassportStrategy(Strategy) {
  constructor(private readonly prisma: PrismaService) {
    const secret = process.env.JWT_ACCESS_SECRET;

    if (!secret) {
      throw new Error('JWT_ACCESS_SECRET no está configurada.');
    }

    super({
      jwtFromRequest: ExtractJwt.fromAuthHeaderAsBearerToken(),
      ignoreExpiration: false,
      secretOrKey: secret,
    });
  }

  async validate(payload: JwtPayload): Promise<AuthenticatedUser> {
    if (!Number.isInteger(payload.sub)) {
      throw new UnauthorizedException('Token inválido.');
    }

    const usuario = await this.prisma.usuario.findUnique({
      where: {
        usuario_id: payload.sub,
      },
      select: {
        usuario_id: true,
        empresa_id: true,
        sucursal_id: true,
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
        'Usuario inexistente o cuenta inactiva.',
      );
    }

    const roles = usuario.usuario_rol
      .filter((relacion) => relacion.rol.estado === 'ACTIVO')
      .map((relacion) => relacion.rol.nombre);

    return {
      usuario_id: usuario.usuario_id,
      empresa_id: usuario.empresa_id,
      sucursal_id: usuario.sucursal_id,
      roles,
    };
  }
}
