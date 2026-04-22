package com.football.draft.config;

import com.football.draft.model.Player;
import com.football.draft.repository.PlayerRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.Arrays;
import java.util.List;

@Component
public class DataLoader implements CommandLineRunner {

    private static final Logger log = LoggerFactory.getLogger(DataLoader.class);

    private final PlayerRepository playerRepository;

    public DataLoader(PlayerRepository playerRepository) {
        this.playerRepository = playerRepository;
    }

    @Override
    public void run(String... args) throws Exception {
        if (playerRepository.count() == 0) {
            log.info("Seeding player database...");
            List<Player> players = Arrays.asList(
                    new Player(null, "Lionel Messi", "RW", 93, "Inter Miami", "Argentina", "assets/messi.png"),
                    new Player(null, "Kylian Mbappé", "ST", 91, "PSG", "France", "assets/mbappe.png"),
                    new Player(null, "Erling Haaland", "ST", 91, "Man City", "Norway", "assets/haaland.png"),
                    new Player(null, "Kevin De Bruyne", "CM", 90, "Man City", "Belgium", "assets/debruyne.png"),
                    new Player(null, "Jude Bellingham", "CM", 88, "Real Madrid", "England", "assets/bellingham.png"),
                    new Player(null, "Thibaut Courtois", "GK", 90, "Real Madrid", "Belgium", "assets/courtois.png"),
                    new Player(null, "Alisson Becker", "GK", 89, "Liverpool", "Brazil", "assets/alisson.png"),
                    new Player(null, "Ederson", "GK", 89, "Man City", "Brazil", "assets/ederson.png"),
                    new Player(null, "Virgil van Dijk", "CB", 89, "Liverpool", "Netherlands", "assets/vandijk.png"),
                    new Player(null, "Rúben Dias", "CB", 88, "Man City", "Portugal", "assets/dias.png"),
                    new Player(null, "Marquinhos", "CB", 88, "PSG", "Brazil", "assets/marquinhos.png"),
                    new Player(null, "Trent Alexander-Arnold", "RB", 87, "Liverpool", "England", "assets/taa.png"),
                    new Player(null, "Achraf Hakimi", "RB", 86, "PSG", "Morocco", "assets/hakimi.png"),
                    new Player(null, "Andrew Robertson", "LB", 87, "Liverpool", "Scotland", "assets/robertson.png"),
                    new Player(null, "Theo Hernández", "LB", 86, "AC Milan", "France", "assets/theo.png"),
                    new Player(null, "Luka Modrić", "CM", 88, "Real Madrid", "Croatia", "assets/modric.png"),
                    new Player(null, "Toni Kroos", "CM", 88, "Real Madrid", "Germany", "assets/kroos.png"),
                    new Player(null, "Rodri", "CDM", 89, "Man City", "Spain", "assets/rodri.png"),
                    new Player(null, "Bruno Fernandes", "CAM", 88, "Man United", "Portugal", "assets/bruno.png"),
                    new Player(null, "Martin Ødegaard", "CAM", 87, "Arsenal", "Norway", "assets/odegaard.png"),
                    new Player(null, "Vinícius Júnior", "LW", 89, "Real Madrid", "Brazil", "assets/vini.png"),
                    new Player(null, "Mohamed Salah", "RW", 90, "Liverpool", "Egypt", "assets/salah.png"),
                    new Player(null, "Neymar Jr.", "LW", 89, "Al Hilal", "Brazil", "assets/neymar.png"),
                    new Player(null, "Harry Kane", "ST", 90, "Bayern", "England", "assets/kane.png"),
                    new Player(null, "Robert Lewandowski", "ST", 90, "Barcelona", "Poland", "assets/lewa.png"),
                    new Player(null, "Federico Valverde", "CM", 86, "Real Madrid", "Uruguay", "assets/valverde.png"),
                    new Player(null, "Pedri", "CM", 86, "Barcelona", "Spain", "assets/pedri.png"),
                    new Player(null, "João Cancelo", "RB", 86, "Barcelona", "Portugal", "assets/cancelo.png"),
                    new Player(null, "Antonio Rüdiger", "CB", 87, "Real Madrid", "Germany", "assets/rudiger.png"),
                    new Player(null, "Bernardo Silva", "RW", 88, "Man City", "Portugal", "assets/bernardo.png"),
                    new Player(null, "Phil Foden", "LW", 86, "Man City", "England", "assets/foden.png"),
                    new Player(null, "Sandro Tonali", "CDM", 85, "Newcastle", "Italy", "assets/tonali.png"),
                    new Player(null, "Rafael Leão", "LW", 86, "AC Milan", "Portugal", "assets/leao.png"),
                    new Player(null, "Bukayo Saka", "RW", 86, "Arsenal", "England", "assets/saka.png"),
                    new Player(null, "Jamál Musiala", "CAM", 86, "Bayern", "Germany", "assets/musiala.png"),
                    new Player(null, "Joshua Kimmich", "CDM", 88, "Bayern", "Germany", "assets/kimmich.png"),
                    new Player(null, "Kyle Walker", "RB", 85, "Man City", "England", "assets/walker.png"),
                    new Player(null, "Eder Militão", "CB", 86, "Real Madrid", "Brazil", "assets/militao.png"),
                    new Player(null, "Alphonso Davies", "LB", 86, "Bayern", "Canada", "assets/davies.png"),
                    new Player(null, "Son Heung-min", "LW", 88, "Spurs", "Korea", "assets/son.png"),
                    new Player(null, "Jordan Pickford", "GK", 78, "Everton", "England", "assets/pickford.png"),
                    new Player(null, "Aaron Ramsdale", "GK", 77, "Arsenal", "England", "assets/ramsdale.png"),
                    new Player(null, "Ben White", "CB", 79, "Arsenal", "England", "assets/benwhite.png"),
                    new Player(null, "Nathan Aké", "CB", 78, "Man City", "Netherlands", "assets/ake.png"),
                    new Player(null, "Marcos Acuña", "LB", 77, "Sevilla", "Argentina", "assets/acuna.png"),
                    new Player(null, "Nahuel Molina", "RB", 76, "Atlético Madrid", "Argentina", "assets/molina.png"),
                    new Player(null, "Declan Rice", "CDM", 79, "Arsenal", "England", "assets/rice.png"),
                    new Player(null, "Mason Mount", "CM", 78, "Man United", "England", "assets/mount.png"),
                    new Player(null, "Enzo Fernández", "CM", 79, "Chelsea", "Argentina", "assets/enzo.png"),
                    new Player(null, "James Maddison", "CAM", 78, "Spurs", "England", "assets/maddison.png"),
                    new Player(null, "Jack Grealish", "LW", 79, "Man City", "England", "assets/grealish.png"),
                    new Player(null, "Raphinha", "RW", 78, "Barcelona", "Brazil", "assets/raphinha.png"),
                    new Player(null, "Gabriel Jesus", "ST", 79, "Arsenal", "Brazil", "assets/jesus.png"),
                    new Player(null, "Ollie Watkins", "ST", 77, "Aston Villa", "England", "assets/watkins.png"),
                    new Player(null, "Dominic Calvert-Lewin", "ST", 75, "Everton", "England",
                            "assets/calvertlewin.png"),
                    new Player(null, "Ivan Toney", "ST", 76, "Brentford", "England", "assets/toney.png"),
                    new Player(null, "Jarrod Bowen", "RW", 77, "West Ham", "England", "assets/bowen.png"),
                    new Player(null, "Anthony Gordon", "LW", 75, "Newcastle", "England", "assets/gordon.png"),
                    new Player(null, "Conor Gallagher", "CM", 76, "Chelsea", "England", "assets/gallagher.png"),
                    new Player(null, "Kobbie Mainoo", "CM", 74, "Man United", "England", "assets/mainoo.png"));

            playerRepository.saveAll(players);
            log.info("Seeded {} players.", players.size());
        } else {
            log.info("Database already seeded with players.");
        }
    }
}
