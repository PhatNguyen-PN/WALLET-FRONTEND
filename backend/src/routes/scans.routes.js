import { Router } from 'express';
import { NfcScan } from '../models/NfcScan.js';
import { Card } from '../models/Card.js';
import { encryptText } from '../utils/crypto.js';
import { auth } from '../middleware/auth.js';

const router = Router();
router.use(auth);

router.post('/', async (req, res, next) => {
  try {
    const { technology = 'ISO-DEP', aid = '', applicationLabel = '', maskedPan = '', expiry = '', apduLog = '', saveCard = true } = req.body;
    let card = null;
    if (saveCard) {
      card = await Card.create({
        userId: req.userId,
        brand: aid.startsWith('A000000003') ? 'VISA' : aid.startsWith('A000000004') ? 'MASTERCARD' : 'UNKNOWN',
        maskedPan,
        expiry,
        aid,
        applicationLabel,
        encryptedRaw: apduLog ? encryptText(apduLog) : ''
      });
    }
    const scan = await NfcScan.create({
      userId: req.userId,
      cardId: card?._id || null,
      technology,
      aid,
      applicationLabel,
      maskedPan,
      expiry,
      apduLogEncrypted: apduLog ? encryptText(apduLog) : ''
    });
    res.status(201).json({ scanId: scan._id, cardId: card?._id || null });
  } catch (e) { next(e); }
});

router.get('/', async (req, res, next) => {
  try {
    const scans = await NfcScan.find({ userId: req.userId }).sort({ createdAt: -1 }).limit(30).select('-apduLogEncrypted');
    res.json({ scans });
  } catch (e) { next(e); }
});

export default router;
