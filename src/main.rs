use rand::RngExt;

fn main() {
    // money_game();
    // mult_table();
    // println!("{:?}", sumup(10000));
}

#[expect(dead_code, reason = "Already tested this before")]
fn mult_table() {
    for i in 1..=10 {
        for j in 1..=10 {
            println!("{} * {} = {}", i, j, i * j);
        }
        println!("{}", "-".repeat(20) );
    }
}


#[expect(dead_code, reason = "Already tested this before")]
fn sumup(target: i32) -> i32 {
    let mut sum: i32 = 0;
    for i in 0..=target {
        sum += i
    }

    sum
} 

struct Player {
    coins: u8,
    name: &'static str,
}

#[expect(dead_code, reason = "Already tested this before")]
fn money_game() {
    let mut rng = rand::rng();
    let mut players = [
        Player {
            coins: 3,
            name: "Fibi",
        },
        Player {
            coins: 3,
            name: "Jane",
        },
        Player {
            coins: 3,
            name: "Miyabi",
        },
    ];

    let total_coins: u8 = players.iter().map(|player| player.coins).sum();

    loop {
        if let Some(winner) = players.iter().find(|player| player.coins == total_coins) {
            println!("{} wins with all {} coins!", winner.name, winner.coins);
            break;
        }

        let giver_index = loop {
            let index = rng.random_range(0..players.len());
            if players[index].coins > 0 {
                break index;
            }
        };

        let receiver_index = loop {
            let index = rng.random_range(0..players.len());
            if index != giver_index {
                break index;
            }
        };

        players[giver_index].coins -= 1;
        players[receiver_index].coins += 1;

        let balances = players
            .iter()
            .map(|player| format!("{}: {}", player.name, player.coins))
            .collect::<Vec<_>>()
            .join(", ");

        println!(
            "{} gives 1 coin to {} | {}",
            players[giver_index].name, players[receiver_index].name, balances
        );
    }
}
