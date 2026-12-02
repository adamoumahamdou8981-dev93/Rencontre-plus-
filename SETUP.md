# Backend setup (Supabase)

1. Create a Supabase project under an account you control.
2. In Authentication settings, enable email confirmation. Configure an SMS provider before enabling phone OTP; SMS delivery may cost money.
3. Run `schema.sql` in the Supabase SQL Editor.
4. Configure the Flutter app with the project URL and anon/public key at build time. Never use the service-role key in Flutter.
5. Add server-side Edge Functions for:
   - atomic match creation after mutual likes;
   - creating conversations only for matched users;
   - one-time 7-day trial claim with abuse prevention;
   - payment initiation and signed webhook verification;
   - subscription activation/expiry.
6. Configure storage buckets for profile photos with size/type limits and private upload rules.
7. Add moderation review tooling and a retention/deletion process before public launch.

## Payment security
Use official merchant accounts and provider integrations. Never accept screenshots as proof of payment. Never store card number or CVV. For Visa, use hosted/tokenized checkout from a PCI-compliant provider. Do not send a card number through your own backend.

## Owner administration
Create a separate owner role using server-controlled claims or a protected admin table; do not let users set their own role. Restrict the owner account to the owner-controlled email and enable MFA. Admin actions should be audited.

## Important limitations
This starter SQL is not a complete production security review. Policies and server functions need testing before real users or payments are enabled.
