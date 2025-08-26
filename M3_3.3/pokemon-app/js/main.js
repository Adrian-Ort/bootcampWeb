document.addEventListener('DOMContentLoaded', () => {
    const pokemonContainer = document.getElementById('pokemonContainer');
    const pokemons = ['pikachu', 'charizard', 'bulbasaur', 'squirtle'];

    const fetchPokemon = async (pokemonName) => {
        try {
            const response = await fetch(`https://pokeapi.co/api/v2/pokemon/${pokemonName}`);
            const data = await response.json();
            createPokemonCard(data);
        } catch (error) {
            console.error("Error fetching Pokémon:", error);
        }
    };

    const createPokemonCard = (pokemon) => {
        const card = document.createElement('div');
        card.className = 'pokemon-card';

        const types = pokemon.types.map(type => type.type.name).join(', ');

        card.innerHTML = `
            <img class="pokemon-card__image" src="${pokemon.sprites.front_default}" alt="${pokemon.name}">
            <h2 class="pokemon-card__name">${pokemon.name.toUpperCase()}</h2>
            <p>Altura: ${pokemon.height / 10}m | Peso: ${pokemon.weight / 10}kg</p>
            <div>
                ${pokemon.types.map(type => 
                    `<span class="pokemon-card__type pokemon-card__type--${type.type.name}">${type.type.name}</span>`
                ).join('')}
            </div>
            <p>Habilidades: ${pokemon.abilities.map(ability => ability.ability.name).join(', ')}</p>
        `;

        pokemonContainer.appendChild(card);
    };

    // Obtener datos de cada Pokémon
    pokemons.forEach(pokemon => fetchPokemon(pokemon));
});