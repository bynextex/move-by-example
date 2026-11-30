module move_by_example::escrow {
    use sui::balance::{Self, Balance};
    use sui::clock::{Self, Clock};
    use sui::coin::{Self, Coin};
    use sui::object::{Self, UID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};

    const EStillLocked: u64 = 1;
    const ENotRecipient: u64 = 2;
    const ENotSender: u64 = 3;
    const EAlreadyUnlocked: u64 = 4;

    /// Escrow object locking coins until a specified timestamp
    struct Escrow<phantom T> has key, store {
        id: UID,
        sender: address,
        recipient: address,
        unlock_time_ms: u64,
        balance: Balance<T>,
    }

    /// Deposit coins into a time-locked escrow
    public fun create_escrow<T>(
        coins: Coin<T>,
        recipient: address,
        unlock_time_ms: u64,
        ctx: &mut TxContext
    ) {
        let sender = tx_context::sender(ctx);
        let escrow = Escrow<T> {
            id: object::new(ctx),
            sender,
            recipient,
            unlock_time_ms,
            balance: coin::into_balance(coins),
        };
        transfer::share_object(escrow);
    }

    /// Claim tokens once the lock period has elapsed
    public fun claim<T>(
        escrow: &mut Escrow<T>,
        clock: &Clock,
        ctx: &mut TxContext
    ) {
        assert!(tx_context::sender(ctx) == escrow.recipient, ENotRecipient);
        assert!(clock::timestamp_ms(clock) >= escrow.unlock_time_ms, EStillLocked);

        let amount = balance::value(&escrow.balance);
        let payout = balance::split(&mut escrow.balance, amount);
        let coin = coin::from_balance(payout, ctx);
        transfer::public_transfer(coin, escrow.recipient);
    }

    /// Cancel escrow and retrieve funds prior to unlock
    public fun refund<T>(
        escrow: &mut Escrow<T>,
        clock: &Clock,
        ctx: &mut TxContext
    ) {
        assert!(tx_context::sender(ctx) == escrow.sender, ENotSender);
        assert!(clock::timestamp_ms(clock) < escrow.unlock_time_ms, EAlreadyUnlocked);

        let amount = balance::value(&escrow.balance);
        let payout = balance::split(&mut escrow.balance, amount);
        let coin = coin::from_balance(payout, ctx);
        transfer::public_transfer(coin, escrow.sender);
    }

    public fun unlock_time_ms<T>(escrow: &Escrow<T>): u64 {
        escrow.unlock_time_ms
    }

    public fun remaining_balance<T>(escrow: &Escrow<T>): u64 {
        balance::value(&escrow.balance)
    }
}
