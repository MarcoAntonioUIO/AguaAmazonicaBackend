
import { beforeEach, describe, expect, it, vi } from 'vitest';
import { HealthService } from './health.service.js';
import { PrismaService } from '../../database/prisma.service.js';

describe('HealthService', () => {
  let service: HealthService;

  const prismaMock = {
    $queryRaw: vi.fn(),
  };

  beforeEach(() => {
    vi.clearAllMocks();

    service = new HealthService(
      prismaMock as unknown as PrismaService,
    );
  });

  it('debe comprobar correctamente la conexión a PostgreSQL', async () => {
    prismaMock.$queryRaw.mockResolvedValue([{ '?column?': 1 }]);

    const result = await service.check();

    expect(result.status).toBe('ok');
    expect(result.database).toBe('connected');
    expect(prismaMock.$queryRaw).toHaveBeenCalledOnce();
  });

  it('debe informar cuando PostgreSQL no está disponible', async () => {
    prismaMock.$queryRaw.mockRejectedValue(
      new Error('Database connection failed'),
    );

    await expect(service.check()).rejects.toThrow(
      'No se pudo conectar con PostgreSQL',
    );
  });
});
