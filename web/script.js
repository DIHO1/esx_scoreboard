$(function() {
    window.addEventListener('message', function(event) {
        var item = event.data;

        if (item.type === "ui") {
            if (item.status == true) {
                $('#scoreboard').fadeIn(400);
            } else {
                $('#scoreboard').fadeOut(400);
            }
        } else if (item.type === "updateData") {
            var playerList = $('.player-list');
            var factionList = $('.faction-list');
            playerList.empty();
            factionList.empty();

            $('#player-count').text(item.players.length);

            item.players.forEach(function(player) {
                var playerRow = `
                    <div class="player-row">
                        <span class="player-name">${player.name}</span>
                        <span class="player-ping">${player.ping} ms</span>
                    </div>
                `;
                playerList.append(playerRow);
            });

            item.factions.forEach(function(faction) {
                var factionRow = `
                    <div class="player-row">
                        <span class="player-name">${faction.name}</span>
                        <span class="player-ping">${faction.online} online</span>
                    </div>
                `;
                factionList.append(factionRow);
            });
        }
    });
});
