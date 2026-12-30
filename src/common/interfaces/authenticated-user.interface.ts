
export interface AuthenticatedUser {
  usuario_id: number;
  empresa_id: number;
  sucursal_id: number | null;
  roles: string[];
}

