import {
  ConflictException,
  Injectable,
  UnauthorizedException,
} from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { User } from 'src/user/entities/user.entity';
import { Repository } from 'typeorm';
import { JwtService } from '@nestjs/jwt';
import * as argon2 from 'argon2';
import { Request } from 'express';

@Injectable()
export class AuthService {
  constructor(
    @InjectRepository(User)
    private usersRepo: Repository<User>,
    private jwtService: JwtService,
  ) {}

  async register(username: string, email: string, password: string) {
    const hashed = await argon2.hash(password);
    const existUser = await this.usersRepo.findOne({ where: { email } });
    if (existUser) throw new ConflictException('User already Exist');
    /*  return {
        success: false,
        message: 'User Already Exist',
      }; */
    const user = await this.usersRepo.create({
      username,
      email,
      password: hashed,
    });
    const savedUser = await this.usersRepo.save(user);
    console.log(savedUser);
    return savedUser;
  }

  async validateUser(email: string, password: string): Promise<User> {
    const user = await this.usersRepo.findOne({ where: { email } });
    if (user && (await argon2.verify(user.password, password))) {
      return user;
    } else {
      throw new UnauthorizedException('Invalid Credentials');
    }
  }

  async login(user: User) {
    const payload = {
      sub: user.id,
      email: user.email,
      username: user.username,
    };

    return {
      access_token: this.jwtService.sign(payload),
    };
  }
}
