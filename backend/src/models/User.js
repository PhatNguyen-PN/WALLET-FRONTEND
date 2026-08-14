import mongoose from 'mongoose';

const userSchema = new mongoose.Schema({
  fullName: { type: String, required: true, trim: true, maxlength: 100 },
  email: { type: String, required: true, unique: true, lowercase: true, trim: true, index: true },
  passwordHash: { type: String, required: true },
  phone: { type: String, trim: true, default: '' },
  biometricEnabled: { type: Boolean, default: false },
  points: { type: Number, default: 2450 },
  monthlySpend: { type: Number, default: 2450000 },
  createdAt: { type: Date, default: Date.now }
});

export const User = mongoose.model('User', userSchema);
