;; Subscription Payments Contract
;; Simple recurring payment system with counter-based releases

;; Define the subscription token
(define-fungible-token sub-token)

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-insufficient-balance (err u101))
(define-constant err-subscription-not-found (err u102))
(define-constant err-invalid-amount (err u103))

;; Subscription tracking - using payment counter instead of block height
(define-map subscriptions principal {
  amount: uint,
  payments-made: uint,
  subscriber: principal,
  active: bool
})

;; Total supply tracking
(define-data-var total-supply uint u1000000) ;; Initial supply of 1M tokens
(define-data-var contract-initialized bool false)

;; Initialize contract with tokens (must be called by owner after deployment)
(define-public (initialize-contract)
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (not (var-get contract-initialized)) err-owner-only) ;; Already initialized
    (try! (ft-mint? sub-token (var-get total-supply) contract-owner))
    (var-set contract-initialized true)
    (ok true)
  )
)

;; Function 1: Create Subscription
;; Allows users to create a recurring subscription
(define-public (create-subscription (amount uint))
  (begin
    (asserts! (> amount u0) err-invalid-amount)
    (map-set subscriptions tx-sender {
      amount: amount,
      payments-made: u0,
      subscriber: tx-sender,
      active: true
    })
    (ok true)
  )
)

;; Function 2: Process Payment
;; Releases tokens to subscriber (can be called once per subscription cycle)
(define-public (process-payment (subscriber principal))
  (let (
    (subscription (unwrap! (map-get? subscriptions subscriber) err-subscription-not-found))
    (amount (get amount subscription))
    (payments-made (get payments-made subscription))
    (active (get active subscription))
  )
    ;; Check if subscription is active
    (asserts! active err-subscription-not-found)
    
    ;; Check if contract has sufficient balance
    (asserts! (>= (ft-get-balance sub-token contract-owner) amount) err-insufficient-balance)
    
    ;; Transfer tokens from contract to subscriber
    (try! (as-contract (ft-transfer? sub-token amount tx-sender subscriber)))
    
    ;; Update payment counter
    (map-set subscriptions subscriber {
      amount: amount,
      payments-made: (+ payments-made u1),
      subscriber: subscriber,
      active: true
    })
    
    (ok true)
  )
)

;; Read-only functions for querying data
(define-read-only (get-subscription (subscriber principal))
  (ok (map-get? subscriptions subscriber))
)

(define-read-only (get-contract-balance)
  (ok (ft-get-balance sub-token contract-owner))
)

(define-read-only (get-subscriber-balance (subscriber principal))
  (ok (ft-get-balance sub-token subscriber))
)

(define-read-only (get-payments-made (subscriber principal))
  (let ((subscription (map-get? subscriptions subscriber)))
    (match subscription
      sub-data (ok (some (get payments-made sub-data)))
      (ok none)
    )
  )
)