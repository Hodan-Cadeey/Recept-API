"use strict" //het dwing code correcter en veiliger te schrijven 
const apiBasis = "http://localhost:8000/api/"
const apiRecipes = apiBasis + "recepten"

let huidigId = null

function toonMelding(tekst) {
    document.querySelector("#melding").textContent = tekst
}

async function laad() {
    toonMelding('')
    try {
        const response = await axios.get(apiRecipes)
        toonRecepten(response.data)
    } catch (error) {
        console.error(error)
        toonMelding("Fout bij laden van recepten")
    }
}

function toonRecepten(json) {
    let tabelInhoud = ''
    json.forEach(el => {
        const categories = el.categories ? el.categories.map(c => c.name).join(', ') : ''
        const ingredients = el.ingredients ? el.ingredients.map(i => `${i.name} (${i.pivot.amount} ${i.pivot.unit})`).join(', ') : ''
        const steps = el.steps ? el.steps.map(s => s.description).join('<br>') : ''

        tabelInhoud += `<tr>
                    <td data-label="Titel">${el.title}</td>
                    <td data-label="Beschrijving">${el.description}</td>
                    <td data-label="Voorbereidingstijd">${el.prep_time}</td>
                    <td data-label="Kooktijd">${el.cook_time}</td>
                    <td data-label="categories">${categories}</td>
                    <td data-label="Ingredients">${ingredients}</td>
                    <td data-label="Staps">${steps}</td>
                    <td>
                        <button onclick="bewerk(${el.id})">Bewerken</button>
                        <button onclick="verwijder(${el.id})">Verwijderen</button>
                    </td>
                </tr>`
    })
    document.querySelector("#handboekApi").innerHTML = tabelInhoud
}

async function verwijder(id) {
    if (!confirm("Weet je zeker dat je dit recept wil verwijderen?")) return
    try {
        await axios.delete(apiRecipes + "/" + id)
        toonMelding("Recept verwijderd")
        laad()
    } catch (error) {
        console.error(error)
        toonMelding("Fout bij verwijderen")
    }
}

async function toevoegen() {
    const ingredients = Array.from(document.querySelectorAll(".ingredient-row"))
        .map(row => ({  //pakt elke rij en haalt de waarden van naam, hoeveelheid en eenheid eruit. 
            name: row.querySelector(".ingredient-name").value,
            amount: row.querySelector(".ingredient-amount").value,
            unit: row.querySelector(".ingredient-unit").value
        }))
        .filter(i => i.name.trim() !== "")

    const steps = Array.from(document.querySelectorAll(".step"))
        .map(s => s.value)
        .filter(s => s.trim() !== "")

    const categories = Array.from(document.querySelectorAll(".category-name"))
        .map(c => c.value)
        .filter(c => c.trim() !== "")

    const data = {
        title: document.querySelector("#title").value,
        description: document.querySelector("#description").value,
        prep_time: document.querySelector("#prep_time").value,
        cook_time: document.querySelector("#cook_time").value,
        ingredients: ingredients,
        steps: steps,
        categories: categories
    }
    document.querySelector("#formContainer").style.display = "none"
    document.querySelector("#tableDiv").style.display = "block"

    try {
        await axios.post(apiRecipes, data)
        toonMelding("Recept toegevoegd")
        laad()
        resetForm()
    } catch (error) {
        console.error(error)
        toonMelding("Fout bij toevoegen")
    }
}

function bewerk(id) {
    huidigId = id
    document.querySelector("#formContainer").style.display = "block"
    document.querySelector("#tableDiv").style.display = "none"

    document.querySelector("#editStatus").textContent = `Je bewerkt recept ID: ${id}`;

    axios.get(apiRecipes + "/" + id).then(response => {
        const el = response.data
        document.querySelector("#title").value = el.title
        document.querySelector("#description").value = el.description
        document.querySelector("#prep_time").value = el.prep_time
        document.querySelector("#cook_time").value = el.cook_time

        // Categories
        document.querySelector("#categoriesList").innerHTML = ''
        el.categories.forEach(c => addCategory(c.name))

        // Ingredients
        document.querySelector("#ingredientsList").innerHTML = ''
        el.ingredients.forEach(i => addIngredient(i.name, i.pivot.amount, i.pivot.unit))

        // Steps
        document.querySelector("#stepsList").innerHTML = ''
        el.steps.forEach(s => addStep(s.description))
    })
}

async function update() {
    if (!huidigId) {
        toonMelding("Geen recept geselecteerd")
        return
    }

    const ingredients = Array.from(document.querySelectorAll(".ingredient-row"))
        .map(row => ({  //Voor elke rij maken we een object met drie eigenschappen: 
            name: row.querySelector(".ingredient-name").value,
            amount: row.querySelector(".ingredient-amount").value,
            unit: row.querySelector(".ingredient-unit").value
        }))
        .filter(i => i.name.trim() !== "") 

    const steps = Array.from(document.querySelectorAll(".step"))
        .map(s => s.value)
        .filter(s => s.trim() !== "")

    const categories = Array.from(document.querySelectorAll(".category-name"))
        .map(c => c.value)
        .filter(c => c.trim() !== "")

    const data = {
        title: document.querySelector("#title").value,
        description: document.querySelector("#description").value,
        prep_time: document.querySelector("#prep_time").value,
        cook_time: document.querySelector("#cook_time").value,
        ingredients: ingredients,
        steps: steps,
        categories: categories
    }
    document.querySelector("#formContainer").style.display = "none"
    document.querySelector("#tableDiv").style.display = "block"

    try {
        await axios.put(apiRecipes + "/" + huidigId, data)
        toonMelding("Recept bijgewerkt")
        laad()
        resetForm()
    } catch (error) {
        console.error(error)
        toonMelding("Fout bij updaten")
    }
}

function addIngredient(name = "", amount = "", unit = "") {
    const div = document.createElement("div")
    div.classList.add("ingredient-row")
    div.innerHTML = `
                <input type="text" class="ingredient-name" placeholder="Ingredient naam" value="${name}">
                <input type="text" class="ingredient-amount" placeholder="Hoeveelheid" value="${amount}">
                <input type="text" class="ingredient-unit" placeholder="Eenheid" value="${unit}">
                <button type="button" class="remove-btn" onclick="this.parentElement.remove()">X</button>
            `
    document.querySelector("#ingredientsList").appendChild(div)
}

function addStep(value = '') {
    const div = document.createElement('div')
    div.innerHTML = `
                <input type="text" class="step" placeholder="Stap beschrijving" value="${value}">
                <button type="button" class="remove-btn" onclick="this.parentElement.remove()">X</button>
            `
    document.querySelector("#stepsList").appendChild(div)
}

function addCategory(name = '') {
    const div = document.createElement("div")
    div.classList.add("category-row")
    div.innerHTML = `
        <input type="text" class="category-name" placeholder="Categorie naam" value="${name}">
        <button type="button" class="remove-btn" onclick="this.parentElement.remove()">X</button>
    `
    document.querySelector("#categoriesList").appendChild(div)
}

function resetForm() {
    document.querySelector("#receptForm").reset()

    document.querySelector("#ingredientsList").innerHTML = `
        <div class="ingredient-row">
            <input type="text" class="ingredient-name" placeholder="Ingredient naam">
            <input type="text" class="ingredient-amount" placeholder="Hoeveelheid">
            <input type="text" class="ingredient-unit" placeholder="Eenheid">
        </div>
    `

    document.querySelector("#stepsList").innerHTML = `
        <div class="step-row">
            <input type="text" class="step" placeholder="Stap beschrijving">
        </div>
    `

    document.querySelector("#categoriesList").innerHTML = `
        <div class="category-row">
            <input type="text" class="category-name" placeholder="Categorie naam">
        </div>
    `
    huidigId = null
}
function toggleForm() {
    const form = document.querySelector("#formContainer")
    const table = document.querySelector("#tableDiv")

    if (form.style.display === "none" || form.style.display === "") {
        form.style.display = "block"
        table.style.display = "none"
    } else {
        form.style.display = "none"
        table.style.display = "block"
    }
}


async function zoekOpTitel() {
    const titel = document.querySelector("#zoekTitel").value.toLowerCase().trim()

    if (titel === "") {
        toonMelding("Voer een recept in")
        return
    }

    try {
        const response = await axios.get(apiRecipes)

        const gefilterd = response.data.filter(recept =>
            recept.title.toLowerCase().includes(titel)
        )

        toonRecepten(gefilterd)

        if (gefilterd.length === 0) {
            toonMelding("Geen recepten gevonden met deze titel")
        } else {
            toonMelding(`${gefilterd.length} recept(en) gevonden`)
        }

    } catch (error) {
        console.error(error)
        toonMelding("Fout bij zoeken op titel")
    }
}

async function zoekOpIngredient() {
    
    const zoek = document.querySelector("#zoekIngredient").value.toLowerCase().trim()

    if (zoek === "") {
        toonMelding("Voer een ingrediënt in")
        return
    }

    try {
        const response = await axios.get(apiRecipes)

        const gefilterd = response.data.filter(recept =>
            recept.ingredients &&
            recept.ingredients.some(i =>
                i.name.toLowerCase().includes(zoek)
            )
        )

        toonRecepten(gefilterd)

        if (gefilterd.length === 0) {
            toonMelding("Geen recepten gevonden met dit ingrediënt")
        } else {
            toonMelding(`${gefilterd.length} recept(en) gevonden`)
        }

    } catch (error) {
        console.error(error)
        toonMelding("Fout bij zoeken op ingrediënt")
    }
}