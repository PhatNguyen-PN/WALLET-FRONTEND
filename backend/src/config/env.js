import 'dotenv/config';

const required = ['MONGO_URI', 'JWT_SECRET', 'JWT_REFRESH_SECRET', 'AES_SECRET_KEY'];
for (const key of required) {
  if (!process.env[key]) throw new Error(`Missing environment variable: ${key}`);
}
if (Buffer.byteLength(process.env.AES_SECRET_KEY, 'utf8') !== 32) {
  throw new Error('AES_SECRET_KEY must be exactly 32 UTF-8 bytes');
}

export const env = {
  port: Number(process.env.PORT || 5000),
  mongoUri: process.env.MONGO_URI,
  jwtSecret: process.env.JWT_SECRET,
  refreshSecret: process.env.JWT_REFRESH_SECRET,
  aesKey: Buffer.from(process.env.AES_SECRET_KEY, 'utf8')
};
