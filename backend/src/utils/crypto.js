import crypto from 'node:crypto';
import { env } from '../config/env.js';

export function encryptText(value) {
  const iv = crypto.randomBytes(16);
  const cipher = crypto.createCipheriv('aes-256-cbc', env.aesKey, iv);
  const encrypted = Buffer.concat([cipher.update(String(value), 'utf8'), cipher.final()]);
  return `${iv.toString('base64')}.${encrypted.toString('base64')}`;
}

export function decryptText(payload) {
  const [ivText, dataText] = String(payload).split('.');
  const decipher = crypto.createDecipheriv('aes-256-cbc', env.aesKey, Buffer.from(ivText, 'base64'));
  return Buffer.concat([decipher.update(Buffer.from(dataText, 'base64')), decipher.final()]).toString('utf8');
}
