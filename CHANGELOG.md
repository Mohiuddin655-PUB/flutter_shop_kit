## 0.10.0

- **More than one currency**: `ShopKit.setup(currencies: [...])` names currencies besides points, each its own balance
  on the wallet (`{currency: {amount}}`). `ShopKit.wallet.amountOf(currency)`; `spend(..., currency:)`;
  `ShopKit.wallet.exchange(currency, points, gives)` turns points into one, one way, in one write (kind
  `<currency>Bought`, with `gave` on its ledger entry); `ShopKit.catalog.passPriceIn(id, currency)` reads a pass's
  price in it (its currency's key on the pass); `ShopKit.passes.buy(id, terms, currency:, price:)` buys with it (kind
  `passBought<Currency>`). Ledger entries, refusals and spends on their way carry their `currency` (null for points).
- Nothing changes for an app that names no currencies. The rules template still covers points only.

## 0.9.1

- **A pass's and a bundle's offer**: `ShopKit.catalog.passOffer(id)` and `bundleOffer(id)` give the price and sale, as
  `offer(id)` does for an item, so a card can show the full price struck out while a sale runs.

## 0.9.0

- **Ledger and history on or off, by the app**: `ShopKit.setup(ledger: () => …, history: () => …)`, asked at each use
  (by version, a remote flag…; both on when not given). Ledger off, a spend writes no entry (one write less) and isn't
  kept to check after a restart; history off, `ShopKit.ledger.page()` reads nothing and `ShopKit.ledger.enabled` is
  false. The rules template takes a spend without an entry (and checks one that has it), as the server can't know.

## 0.8.0

- **The wallet last heard is kept on the phone** and shown at the next start before the backend answers, offline
  too, whatever the backend: the balance, items, passes and a refund never show empty. Dates keep their backend's type.
  `ShopKit.clear()` (sign-out) wipes it; the spends still on their way stay, so a refusal is still told.
- **Breaking**: `WalletDelegate.loadLocal` and `saveLocal` take a `name` (`wallet`, `pending`) for what is kept.
- The README says where each thing on screen comes from, offline and after the app was closed.
- **Server side** in the README: what a pack bought and a refund write, and `server/firebase_functions.ts`, a ready
  Cloud Functions example (`grantPack`, `refundPack`) with the Admin SDK.
- The architecture as a picture, screenshots of the example (and on pub.dev), and a fuller example app: items with a
  sale, passes, a bundle and the history, in tabs, with an offline switch.

## 0.7.0

- **Refusals after the app was closed**: a spend left on its way is kept on the phone (`WalletDelegate.loadLocal` /
  `saveLocal`) until answered; at the next `ShopKit.start`, once the phone's queue has reached the server
  (`settled`), a spend whose ledger entry isn't there (`entryOnServer`) is told in `ShopKit.wallet.refusals`.
- **Breaking**: `WalletDelegate` gives `loadLocal`, `saveLocal`, `settled` and `entryOnServer`.

## 0.6.0

- **Refunds told once**: a server taking currency back for a refund writes `lastRefund` (`{ref, amount, at}`) on the
  wallet; `ShopKit.wallet.refund` gives it until `seenRefund()` marks it told (`refundSeen`, on the server, so it is told
  once on any of the account's phones). The rules template lets the app write only that mark.

## 0.5.0

- **Refusals**: a spend (or a pass's use) the server refused after it showed is kept in `ShopKit.wallet.refusals`
  (`RefusedSpend`: its reason, ref, price given back and time), oldest first, until `ShopKit.wallet.seen(refusal)`, so
  the screen can say so once each; `ShopKit.clear()` forgets them.
- **Breaking**: `Wallet.refusedSpends` is gone (use `refusals.length`), and `Wallet.refused` takes the refused
  spend's reason, ref and price.

## 0.4.0

- **Refund debt**: `ShopKit.wallet.debt` is what is owed when the balance is below zero (a server taking back a refund
  in full), and a spend then is `SpendResult.inDebt`, before `notEnough`.
- **Breaking**: `SpendResult` has a new value, `inDebt`, so a `switch` over it needs a case for it.

## 0.3.0

- **Ledger**: every spend is recorded as a debit in the wallet's `ledger`, written in the same batch as the spend
  (offline too), with an id made by the app so a write sent twice records once. `ShopKit.ledger.page()` reads it,
  newest first, a page at a time; a server records credits (a pack bought) and refunds the same way.
- **Breaking**: `WalletDelegate.update` takes the ledger entry (`entry:`), and the delegate gives `newEntryId` and
  `ledger` (a page of entries). `Wallet.spend` takes the `reason` and `ref` it records. Item buys now name themselves in
  `lastWrite` (`itemBought`), with the spend's ledger `entry`.
- The rules template checks each spend's ledger entry.

## 0.2.0

- **Breaking**: the delegates are named for what they hand over: `ShopBackend` is `WalletDelegate` and `CatalogSource`
  is `CatalogDelegate`; `ShopKit.setup` takes `walletDelegate:` and `catalogDelegate:`.
- **Breaking**: `Clock` is gone: `ShopKit.setup` takes an optional `now` function for the server's time (the phone's
  clock, UTC, when none is given).
- The package's repository link points at `flutter_shop_kit`.

## 0.1.0

- First release: `ShopKit` with its `wallet` (balance), `inventory` (owned items), `passes` (duration, counter,
  lifetime, daily, limited, until), `bundles` (items and up to 3 passes at once) and `catalog` (prices, sales, buying
  limits), offline too.
- Delegates for the app: `WalletDelegate`, `Clock`, `CatalogDelegate`, `ErrorReporter`.
- Firestore security rules template in `rules/firestore.rules`.
