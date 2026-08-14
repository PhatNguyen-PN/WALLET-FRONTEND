import mongoose from 'mongoose';

const nfcScanSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true, index: true },
  cardId: { type: mongoose.Schema.Types.ObjectId, ref: 'Card', default: null },
  technology: { type: String, default: 'ISO-DEP' },
  aid: { type: String, default: '' },
  applicationLabel: { type: String, default: '' },
  maskedPan: { type: String, default: '' },
  expiry: { type: String, default: '' },
  apduLogEncrypted: { type: String, default: '' },
  createdAt: { type: Date, default: Date.now }
});

export const NfcScan = mongoose.model('NfcScan', nfcScanSchema);
