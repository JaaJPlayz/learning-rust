use rand::RngExt;

fn main() {
    const MAX_SPEED: i32 = 60;

    loop {
        let mut rng = rand::rng();
        let mut cur_spd = rng.random_range(1..100);

        println!("Speed acceptable: {}", cur_spd);

        if cur_spd > MAX_SPEED {
            println!("Broke the speed limit: {}", cur_spd); 
            break;
        }
    }
}

