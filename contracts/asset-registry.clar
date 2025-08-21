;; Asset Registry Contract
;; Manages registration and ownership of precious metals and gemstones

;; Error constants
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-ASSET-EXISTS (err u101))
(define-constant ERR-ASSET-NOT-FOUND (err u102))
(define-constant ERR-INVALID-INPUT (err u103))

;; Data variables
(define-data-var contract-owner principal tx-sender)

;; Asset data structure
(define-map assets
  { asset-id: (string-ascii 50) }
  {
    asset-type: (string-ascii 20),
    weight: uint,
    description: (string-ascii 500),
    owner: principal,
    registered-at: uint,
    status: (string-ascii 20)
  }
)

;; Asset ownership tracking
(define-map asset-owners
  { owner: principal }
  { asset-count: uint }
)

;; Public functions

;; Register a new asset
(define-public (register-asset (asset-id (string-ascii 50)) (asset-type (string-ascii 20)) (weight uint) (description (string-ascii 500)))
  (let ((existing-asset (map-get? assets { asset-id: asset-id })))
    (asserts! (is-none existing-asset) ERR-ASSET-EXISTS)
    (asserts! (> weight u0) ERR-INVALID-INPUT)
    (asserts! (> (len asset-id) u0) ERR-INVALID-INPUT)
    (asserts! (> (len asset-type) u0) ERR-INVALID-INPUT)

    (map-set assets
      { asset-id: asset-id }
      {
        asset-type: asset-type,
        weight: weight,
        description: description,
        owner: tx-sender,
        registered-at: block-height,
        status: "active"
      }
    )

    ;; Update owner asset count
    (let ((current-count (default-to u0 (get asset-count (map-get? asset-owners { owner: tx-sender })))))
      (map-set asset-owners
        { owner: tx-sender }
        { asset-count: (+ current-count u1) }
      )
    )

    (ok asset-id)
  )
)

;; Transfer asset ownership
(define-public (transfer-asset (asset-id (string-ascii 50)) (new-owner principal))
  (let ((asset-data (unwrap! (map-get? assets { asset-id: asset-id }) ERR-ASSET-NOT-FOUND)))
    (asserts! (is-eq (get owner asset-data) tx-sender) ERR-NOT-AUTHORIZED)
    (asserts! (not (is-eq tx-sender new-owner)) ERR-INVALID-INPUT)

    ;; Update asset owner
    (map-set assets
      { asset-id: asset-id }
      (merge asset-data { owner: new-owner })
    )

    ;; Update old owner count
    (let ((old-count (default-to u0 (get asset-count (map-get? asset-owners { owner: tx-sender })))))
      (if (> old-count u0)
        (map-set asset-owners
          { owner: tx-sender }
          { asset-count: (- old-count u1) }
        )
        true
      )
    )

    ;; Update new owner count
    (let ((new-count (default-to u0 (get asset-count (map-get? asset-owners { owner: new-owner })))))
      (map-set asset-owners
        { owner: new-owner }
        { asset-count: (+ new-count u1) }
      )
    )

    (ok true)
  )
)

;; Update asset status
(define-public (update-asset-status (asset-id (string-ascii 50)) (new-status (string-ascii 20)))
  (let ((asset-data (unwrap! (map-get? assets { asset-id: asset-id }) ERR-ASSET-NOT-FOUND)))
    (asserts! (is-eq (get owner asset-data) tx-sender) ERR-NOT-AUTHORIZED)
    (asserts! (> (len new-status) u0) ERR-INVALID-INPUT)

    (map-set assets
      { asset-id: asset-id }
      (merge asset-data { status: new-status })
    )

    (ok true)
  )
)

;; Read-only functions

;; Get asset details
(define-read-only (get-asset (asset-id (string-ascii 50)))
  (map-get? assets { asset-id: asset-id })
)

;; Get asset owner
(define-read-only (get-asset-owner (asset-id (string-ascii 50)))
  (match (map-get? assets { asset-id: asset-id })
    asset-data (some (get owner asset-data))
    none
  )
)

;; Get owner asset count
(define-read-only (get-owner-asset-count (owner principal))
  (default-to u0 (get asset-count (map-get? asset-owners { owner: owner })))
)

;; Check if asset exists
(define-read-only (asset-exists (asset-id (string-ascii 50)))
  (is-some (map-get? assets { asset-id: asset-id }))
)

;; Get contract owner
(define-read-only (get-contract-owner)
  (var-get contract-owner)
)
