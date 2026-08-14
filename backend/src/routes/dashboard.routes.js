import { Router } from 'express';
import { User } from '../models/User.js';
import { Card } from '../models/Card.js';
import { NfcScan } from '../models/NfcScan.js';
import { auth } from '../middleware/auth.js';

const router = Router();
router.use(auth);

router.get('/', async (req, res, next) => {
  try {
    const [user, cards, scans] = await Promise.all([
      User.findById(req.userId).select('-passwordHash'),
      Card.find({ userId: req.userId }).select('-encryptedRaw').sort({ createdAt: -1 }),
      NfcScan.find({ userId: req.userId }).select('-apduLogEncrypted').sort({ createdAt: -1 }).limit(5)
    ]);
    res.json({ user, cards, scans, stats: {
      monthlySpend: user.monthlySpend,
      monthlyLimit: 5000000,
      points: user.points,
      cashback: 125000
    }});
  } catch (e) { next(e); }
});

export default router;
