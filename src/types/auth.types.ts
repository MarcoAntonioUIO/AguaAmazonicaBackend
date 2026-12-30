export type UserRole =
  | "SUPER_ADMIN"
  | "ADMIN"
  | "CLIENTE"
  | "REPARTIDOR";

export interface AuthUser {
  usuario_id: number;
  empresa_id: number;
  sucursal_id: number | null;
  nombre: string;
  apellido: string;
  email: string;
  roles: UserRole[];
}

export interface LoginResponse {
  access_token: string;
  token_type: "Bearer";
  expires_in: number;
  user: AuthUser;
}

export interface LoginCredentials {
  email: string;
  password: string;
}