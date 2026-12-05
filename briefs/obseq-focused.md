# Brief: Obseq, focused re-test after fixes

Read AGENT_BRIEF.md first: its tools, rules and final report all apply.
Test build: every service is simulated, no real money moves. Names, banks and
amounts are sample data: the name on Home is always "Ada Obi" whatever you sign
up with, and the app is English only. Do not report either.

Sign up as a new personal customer in Nigeria (any Nigerian number, e.g.
0803 123 4567; every code is 123456; pick "verified" when the identity check
offers outcomes). Then check these, in order, and for each one say PASS or FAIL
with screenshots:

1. Sign-up form "Create your account": with the keyboard open, can you see and
   fill every field (name, email, phone, password) without typing into the wrong
   one? Do the password rules change visibly as you meet them?
2. Pay a shop: Scan, pick a shop from Recent, pay ₦100. The first payment asks
   to confirm this phone; follow it to the end. Does the payment finish?
   Android only: if the app says to set a screen lock, write down its exact
   words (PASS if it is plain language, FAIL if it shows technical error text),
   then run `adb shell locksettings set-pin 1234`, tap Try again, and enter
   1234 whenever the phone asks for its PIN. Also note whether any button
   still says "Face ID" (it should not on Android).
3. Send ₦1,000 to a bank payee. Write down the fee and total on Review, on the
   receipt, in the statement's "Money out" and the change in the wallet balance.
   Do they all agree?
4. Top up the wallet. Does the balance go up by the right amount?
5. Statement: tap Download. Do you get a file or share sheet, with no error text?
6. Go back to Home from Top up and from Statement. Does Home stay in place?
7. With your text size, are any buttons or labels cut mid-word or hidden behind
   a bottom bar? List them.

Out of scope: the camera (use Recent), translations, the sample name.
