import { registerAs } from '@nestjs/config';

export type TEnv = 'local' | 'staging' | 'production' | 'development' | 'test';

export type TAppConfig = {
  readonly port: number;
  readonly baseUrl: string;
  readonly env: TEnv;
};

export const AppConfig = registerAs('app', (): TAppConfig => {
  const {
    PORT = 3000,
    BASE_URL = 'http://localhost:3000',
    NODE_ENV = 'local',
  } = process.env;

  return {
    port: +PORT,
    baseUrl: BASE_URL,
    env: <TEnv>NODE_ENV,
  };
});
