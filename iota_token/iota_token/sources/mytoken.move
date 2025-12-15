module iota_token::jawa {
    use iota::coin;
    use iota::url;

    // nama modul wajib kaopital
    public struct JAWA has drop {}

    fun init(witness: JAWA, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness, 
            6,
            b"JAWA", 
            b"JAWA Coin",  // Add name
            b"An JAWA coin",  // Add description
            option::some(url::new_unsafe_from_bytes(b"https://cache.lahelu.com/image-PVp0SNGEk-76791")),
            ctx
        );
        
        transfer::public_freeze_object(metadata);
        transfer::public_transfer(treasury, tx_context::sender(ctx));
    }

    public fun mint(
        treasury: &mut coin::TreasuryCap<JAWA>,
        amount: u64, 
        recipient: address, 
        ctx: &mut TxContext
    ) {
        let minted_coins = coin::mint(treasury, amount, ctx);
        transfer::public_transfer(minted_coins, recipient);
    }

    public fun burn(
        treasury: &mut coin::TreasuryCap<JAWA>, 
        coins: coin::Coin<JAWA>
    ) {
        coin::burn(treasury, coins);
    }
}