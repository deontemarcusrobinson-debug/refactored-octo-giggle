# Olympus Packs

A luxury **iOS mobile app** (Expo + React Native) for ripping mystery **Shoe** and **Watch** packs — gods-of-Olympus gold & ivory theme. Buy a pack, rip it, and pull a graded collectible. Payments via **Stripe**.

> Built for the App Store, not the browser. It runs on iPhone/iPad (and Android) through Expo.

## What's in the box

- **4 tabs**: Packs, Top Pulls, My Collection, Profile
- **2 categories**: Shoes & Watches
- **7 god-tiers**: Hermes $25 · Apollo $50 · Artemis $100 · Athena $250 · Poseidon $500 · Hera $1,000 · **Zeus $10,000**
- Animated pack-rip reveal with rarities and odds
- In-app wallet topped up with **Stripe** (native Payment Sheet)

## Project layout

```
app/                 Expo Router screens (tabs + pack info + rip)
components/           Reusable UI (PackArt, GoldButton, BalancePill, ...)
constants/            theme.ts (palette) + data.ts (packs/items/pulls)
lib/                  store (wallet/collection), Stripe client + hook, format
server/              Node/Express backend that holds the Stripe SECRET key
```

## 1) Run the app

Requires Node 18+ and the Expo Go app on your phone (or an iOS simulator on macOS).

```bash
npm install
cp .env.example .env        # then edit .env (see Stripe below)
npm start                   # press i for iOS simulator, or scan the QR in Expo Go
```

## 2) Run the Stripe backend

In a second terminal:

```bash
cd server
npm install
cp .env.example .env        # paste your ROTATED secret key here
npm start                   # http://localhost:4242
```

- iOS **simulator**: `EXPO_PUBLIC_API_URL=http://localhost:4242` works.
- **Real device**: set `EXPO_PUBLIC_API_URL` in the app's `.env` to your computer's LAN IP, e.g. `http://192.168.1.20:4242`.

## 3) Stripe keys — read this

**A live secret key was shared in chat. Treat it as compromised and roll it now:** Stripe Dashboard → Developers → API keys → roll the key.

Then:

| Key | Where it goes |
| --- | --- |
| `pk_live_...` (publishable) | app `.env` → `EXPO_PUBLIC_STRIPE_PUBLISHABLE_KEY` |
| `sk_live_...` (secret) | **only** `server/.env` → `STRIPE_SECRET_KEY` |

The secret key is **never** placed in the app. A mobile binary can be unpacked, and Stripe charges must be created server-side — so the app uses the publishable key and asks the backend for a short-lived payment intent. `.env` files are git-ignored.

## 4) Ship to the App Store

You'll need an Apple Developer account ($99/yr) and EAS:

```bash
npm install -g eas-cli
eas login
eas build -p ios --profile production
eas submit -p ios
```

Notes for review: deploy the `server/` backend somewhere public (Render/Railway/Fly) and point `EXPO_PUBLIC_API_URL` at it; selling physical shoes/watches via Stripe (real goods) is allowed, but "mystery pack" mechanics can draw extra App Review scrutiny — describe fulfillment clearly.

## Customizing

- Prices / tiers / items / odds → `constants/data.ts`
- Colors / gold gradients / fonts → `constants/theme.ts`
