import { NestFactory } from '@nestjs/core';
import { AppModule } from './modules/app/app.module';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import { ConfigService } from '@nestjs/config';
import { TAppConfig } from './config/app.config';

async function bootstrap() {
  const app = await NestFactory.create(AppModule, { bufferLogs: true });

  const configService: ConfigService<any, boolean> = app.get(ConfigService);
  const appConfig = configService.getOrThrow<TAppConfig>('app');

  const config = new DocumentBuilder()
    .setTitle('Nest Grow')
    .setDescription('Nest Grow API description')
    .setVersion('1.0')
    .build();
  const documentFactory = () => SwaggerModule.createDocument(app, config);

  SwaggerModule.setup('docs', app, documentFactory);

  await app.listen(appConfig.port);
}

bootstrap();
