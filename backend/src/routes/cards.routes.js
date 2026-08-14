import { Router } from 'express';
import { Card } from '../models/Card.js';
import { encryptText } from '../utils/crypto.js';
import { auth } from '../middleware/auth.js';

const router = Router();
router.use(auth);

router.get('/', async (req, res, next) => {
  try {
    const cards = await Card.find({ userId: req.userId }).sort({ createdAt: -1 }).select('-encryptedRaw');
    res.json({ cards });
  } catch (e) { next(e); }
});

router.post('/', async (req, res, next) => {
  try {
    const { brand = 'UNKNOWN', maskedPan = '', expiry = '', aid = '', applicationLabel = '', cardholderName = '', raw = '' } = req.body;
    const card = await Card.create({
      userId: req.userId,
      brand,
      maskedPan,
      expiry,
      aid,
      applicationLabel,
      cardholderName,
      encryptedRaw: raw ? encryptText(raw) : ''
    });
    res.status(201).json({ card: { ...card.toObject(), encryptedRaw: undefined } });
  } catch (e) { next(e); }
});

router.delete('/:id', async (req, res, next) => {
  try {
    await Card.deleteOne({ _id: req.params.id, userId: req.userId });
    res.status(204).end();
  } catch (e) { next(e); }
});

export default router;
