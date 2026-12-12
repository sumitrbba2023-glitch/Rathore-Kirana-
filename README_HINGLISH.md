# Rathore Kirana — Starter MVP

Yeh aapki dukaan ke liye installable web app (PWA) ka starter source code hai. Isme Billing, Product/Stock, Orders, Delivery queue, Reports aur Customer Store preview ka working local demo hai.

## 1. Kya kaam karta hai
- Product add karna aur stock update karna
- Product tap karke bill banana
- Cash / UPI / Card / Udhar / Split payment method record karna
- Cash received aur change calculate karna
- Bill save hone par stock auto reduce hona
- Customer Store preview se demo order banana
- Order status: New → Accepted → Packing → Out for delivery → Delivered
- Delivery address ko Google Maps search mein kholna
- WhatsApp update link banana
- Daily sales, payment summaries aur JSON backup
- Browser local storage mein data save; basic PWA shell cache

## 2. Run karne ke liye
1. Node.js LTS install karein (Node 20 LTS recommended).
2. ZIP extract karein.
3. Project folder mein terminal kholein.
4. Commands chalayein:

```bash
npm install
npm run dev
```

Terminal mein jo local URL aaye (normally http://localhost:5173), browser mein kholein.

Production build:
```bash
npm run build
npm run preview
```

## 3. Android par install
- App ko HTTPS hosting par deploy karein.
- Android Chrome mein website kholein.
- Browser menu → Install app / Add to Home screen.

## 4. Important limitation — live online orders
Abhi Customer Store same browser/device par demo preview hai. Customer ke alag phone se order aapke shopkeeper dashboard tak pahunchane ke liye hosted backend + database + authentication + access rules zaroori hain. Is ZIP mein Supabase SQL starter schema `supabase/schema.sql` diya hai, lekin production multi-device sync, customer login, live notifications aur payment gateway abhi wired nahi hain.

## 5. Supabase backend setup (next development step)
1. Supabase par project banayein.
2. SQL Editor mein `supabase/schema.sql` run karein.
3. `.env.example` ko `.env` naam se copy karke project URL aur anon key fill karein.
4. RLS policies ko production se pehle security review karein.

## 6. Production se pehle zaroori kaam
- Owner login / staff roles and secure authentication
- Real customer-facing public store URL
- Server-side order creation and stock reservation
- UPI intent / dynamic QR integration with payment verification (sirf QR image dikhana payment confirmation nahi hota)
- GST invoice rules and tax configuration
- 58mm/80mm printer testing (browser print support device/printer par depend karta hai)
- Udhar ledger, customer balances and payment collection
- Split payment amounts and reconciliation
- Cloud sync, backups, audit logs and access control
- Delivery fee / service-area rules and order acceptance
- WhatsApp Business API integration (manual wa.me link is not automated messaging)

## 7. Data safety
Demo data browser ke local storage mein hai. Browser data clear karne se data delete ho sakta hai. Settings se JSON backup download karein. Is demo ko abhi sole accounting record ke roop mein use na karein.

## 8. Shop branding
Settings screen mein shop name, phone, address, delivery fee aur minimum order set kar sakte hain. Logo upload, invoice branding aur final shop details next iteration mein add honge.
