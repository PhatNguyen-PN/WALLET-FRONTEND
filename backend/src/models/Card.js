import mongoose from 'mongoose';

const cardSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true, index: true },
  brand: { type: String, enum: ['VISA', 'MASTERCARD', 'JCB', 'UNKNOWN'], default: 'UNKNOWN' },
  maskedPan: { type: String, default: '•••• •••• •••• ••••' },
  expiry: { type: String, default: '' },
  aid: { type: String, default: '' },
  applicationLabel: { type: String, default: '' },
  cardholderName: { type: String, default: '' },
  encryptedRaw: { type: String, default: '' },
  createdAt: { type: Date, default: Date.now }
});

export const Card = mongoose.model('Card', cardSchema);
