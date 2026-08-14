import { Router } from 'express';
import bcrypt from 'bcryptjs';
import { User } from '../models/User.js';
import { signAccessToken, signRefreshToken, verifyRefreshToken } from '../utils/tokens.js';

const router = Router();

router.post('/register', async (req, res, next) => {
  try {
    const { fullName, email, password, phone = '', biometricEnabled = false } = req.body;
    if (!fullName || !email || !password) return res.status(400).json({ message: 'fullName, email and password are required' });
    if (password.length < 8) return res.status(400).json({ message: 'Password must contain at least 8 characters' });
    const normalized = email.trim().toLowerCase();
    if (await User.exists({ email: normalized })) return res.status(409).json({ message: 'Email already registered' });
    const passwordHash = await bcrypt.hash(password, 12);
    const user = await User.create({ fullName, email: normalized, passwordHash, phone, biometricEnabled });
    res.status(201).json({
      user: { id: user._id, fullName: user.fullName, email: user.email, phone: user.phone, points: user.points },
      accessToken: signAccessToken(user),
      refreshToken: signRefreshToken(user)
    });
  } catch (e) { next(e); }
});

router.post('/login', async (req, res, next) => {
  try {
    const { identifier, password } = req.body;
    const user = await User.findOne({ $or: [{ email: identifier?.trim().toLowerCase() }, { phone: identifier?.trim() }] });
    if (!user || !(await bcrypt.compare(password || '', user.passwordHash))) return res.status(401).json({ message: 'Invalid credentials' });
    res.json({
      user: { id: user._id, fullName: user.fullName, email: user.email, phone: user.phone, points: user.points },
      accessToken: signAccessToken(user),
      refreshToken: signRefreshToken(user)
    });
  } catch (e) { next(e); }
});

router.post('/refresh', async (req, res, next) => {
  try {
    const payload = verifyRefreshToken(req.body.refreshToken || '');
    const user = await User.findById(payload.sub);
    if (!user) return res.status(401).json({ message: 'User not found' });
    res.json({ accessToken: signAccessToken(user) });
  } catch (e) { res.status(401).json({ message: 'Invalid refresh token' }); }
});

export default router;
