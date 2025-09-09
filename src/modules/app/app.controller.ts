import { Controller, Get, Res, Version, VERSION_NEUTRAL } from '@nestjs/common';
import express from 'express';

@Controller()
export class AppController {
  constructor() {}

  @Get()
  @Version(VERSION_NEUTRAL)
  getBase(@Res() res: express.Response) {
    return res.redirect('/docs');
  }
}
