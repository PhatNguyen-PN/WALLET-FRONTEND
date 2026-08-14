import { verifyAccessToken } from '../utils/tokens.js';

export function auth(req, res, next) {
  try {
    const header = req.headers.authorization || '';
    if (!header.startsWith('Bearer ')) return res.status(401).json({ message: 'Unauthorized' });
    req.userId = verifyAccessToken(header.slice(7)).sub;
    next();
  } catch {
    res.status(401).json({ message: 'Invalid or expired token' });
  }
}
