import { Router } from 'express';
const router = Router();
router.get('/', (req, res) => res.json({ ok: true, service: 'vaultpay-nfc-api', timestamp: new Date().toISOString() }));
export default router;
