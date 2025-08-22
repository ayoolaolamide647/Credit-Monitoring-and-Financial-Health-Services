;; Financial Goals Contract
;; Manages goal creation, tracking, and achievement system

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u200))
(define-constant ERR-GOAL-NOT-FOUND (err u201))
(define-constant ERR-INVALID-AMOUNT (err u202))
(define-constant ERR-GOAL-COMPLETED (err u203))
(define-constant ERR-INVALID-DEADLINE (err u204))

;; Goal Status Constants
(define-constant STATUS-ACTIVE "active")
(define-constant STATUS-COMPLETED "completed")
(define-constant STATUS-PAUSED "paused")
(define-constant STATUS-CANCELLED "cancelled")

;; Data Variables
(define-data-var next-goal-id uint u1)

;; Data Maps
(define-map financial-goals
  { goal-id: uint }
  {
    user: principal,
    goal-type: (string-ascii 50),
    target-amount: uint,
    current-amount: uint,
    deadline: uint,
    status: (string-ascii 20),
    created-at: uint,
    updated-at: uint,
    description: (string-ascii 200)
  }
)

(define-map user-goals
  { user: principal, goal-id: uint }
  { is-owner: bool }
)

(define-map goal-milestones
  { goal-id: uint, milestone-id: uint }
  {
    target-amount: uint,
    achieved: bool,
    achieved-at: (optional uint),
    reward-claimed: bool
  }
)

;; Goal Management Functions
(define-public (create-goal
  (goal-type (string-ascii 50))
  (target-amount uint)
  (deadline uint)
  (description (string-ascii 200)))
  (let
    (
      (goal-id (var-get next-goal-id))
    )
    (asserts! (> target-amount u0) ERR-INVALID-AMOUNT)
    (asserts! (> deadline block-height) ERR-INVALID-DEADLINE)

    (map-set financial-goals
      { goal-id: goal-id }
      {
        user: tx-sender,
        goal-type: goal-type,
        target-amount: target-amount,
        current-amount: u0,
        deadline: deadline,
        status: STATUS-ACTIVE,
        created-at: block-height,
        updated-at: block-height,
        description: description
      }
    )

    (map-set user-goals
      { user: tx-sender, goal-id: goal-id }
      { is-owner: true }
    )

    (var-set next-goal-id (+ goal-id u1))
    (ok goal-id)
  )
)

(define-public (update-goal-progress (goal-id uint) (amount-to-add uint))
  (let
    (
      (goal-data (unwrap! (map-get? financial-goals { goal-id: goal-id }) ERR-GOAL-NOT-FOUND))
      (user-ownership (map-get? user-goals { user: tx-sender, goal-id: goal-id }))
    )
    (asserts! (is-some user-ownership) ERR-NOT-AUTHORIZED)
    (asserts! (is-eq (get status goal-data) STATUS-ACTIVE) ERR-GOAL-COMPLETED)
    (asserts! (> amount-to-add u0) ERR-INVALID-AMOUNT)

    (let
      (
        (new-amount (+ (get current-amount goal-data) amount-to-add))
        (target (get target-amount goal-data))
        (new-status (if (>= new-amount target) STATUS-COMPLETED STATUS-ACTIVE))
      )
      (map-set financial-goals
        { goal-id: goal-id }
        (merge goal-data {
          current-amount: new-amount,
          status: new-status,
          updated-at: block-height
        })
      )
      (ok new-amount)
    )
  )
)

(define-public (pause-goal (goal-id uint))
  (let
    (
      (goal-data (unwrap! (map-get? financial-goals { goal-id: goal-id }) ERR-GOAL-NOT-FOUND))
      (user-ownership (map-get? user-goals { user: tx-sender, goal-id: goal-id }))
    )
    (asserts! (is-some user-ownership) ERR-NOT-AUTHORIZED)
    (asserts! (is-eq (get status goal-data) STATUS-ACTIVE) ERR-GOAL-COMPLETED)

    (map-set financial-goals
      { goal-id: goal-id }
      (merge goal-data {
        status: STATUS-PAUSED,
        updated-at: block-height
      })
    )
    (ok true)
  )
)

(define-public (resume-goal (goal-id uint))
  (let
    (
      (goal-data (unwrap! (map-get? financial-goals { goal-id: goal-id }) ERR-GOAL-NOT-FOUND))
      (user-ownership (map-get? user-goals { user: tx-sender, goal-id: goal-id }))
    )
    (asserts! (is-some user-ownership) ERR-NOT-AUTHORIZED)
    (asserts! (is-eq (get status goal-data) STATUS-PAUSED) ERR-GOAL-COMPLETED)

    (map-set financial-goals
      { goal-id: goal-id }
      (merge goal-data {
        status: STATUS-ACTIVE,
        updated-at: block-height
      })
    )
    (ok true)
  )
)

(define-public (add-milestone (goal-id uint) (milestone-id uint) (target-amount uint))
  (let
    (
      (goal-data (unwrap! (map-get? financial-goals { goal-id: goal-id }) ERR-GOAL-NOT-FOUND))
      (user-ownership (map-get? user-goals { user: tx-sender, goal-id: goal-id }))
    )
    (asserts! (is-some user-ownership) ERR-NOT-AUTHORIZED)
    (asserts! (> target-amount u0) ERR-INVALID-AMOUNT)
    (asserts! (<= target-amount (get target-amount goal-data)) ERR-INVALID-AMOUNT)

    (map-set goal-milestones
      { goal-id: goal-id, milestone-id: milestone-id }
      {
        target-amount: target-amount,
        achieved: false,
        achieved-at: none,
        reward-claimed: false
      }
    )
    (ok true)
  )
)

;; Read-only Functions
(define-read-only (get-goal (goal-id uint))
  (map-get? financial-goals { goal-id: goal-id })
)

(define-read-only (get-user-goal-ownership (user principal) (goal-id uint))
  (map-get? user-goals { user: user, goal-id: goal-id })
)

(define-read-only (get-goal-progress (goal-id uint))
  (let
    (
      (goal-data (map-get? financial-goals { goal-id: goal-id }))
    )
    (match goal-data
      goal
        (some {
          current: (get current-amount goal),
          target: (get target-amount goal),
          percentage: (/ (* (get current-amount goal) u100) (get target-amount goal)),
          status: (get status goal)
        })
      none
    )
  )
)

(define-read-only (get-milestone (goal-id uint) (milestone-id uint))
  (map-get? goal-milestones { goal-id: goal-id, milestone-id: milestone-id })
)

(define-read-only (is-goal-completed (goal-id uint))
  (let
    (
      (goal-data (map-get? financial-goals { goal-id: goal-id }))
    )
    (match goal-data
      goal (is-eq (get status goal) STATUS-COMPLETED)
      false
    )
  )
)

(define-read-only (get-next-goal-id)
  (var-get next-goal-id)
)
