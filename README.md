# RecipePro Initial Feature List

## 5 Tab Screens
* ### Recipe list view
    * Sorting
        * Sort by category/tag
        * Sort by ingredient (includes, excludes, ingredient substitutes)
        * Sort by newest/oldest
        * Sort by most viewed/least viewed
        * Sort A-Z (default)
    * Search button
    * Sort button
    * Add button
    * Trash button
        * Click into the trash to view deleted recipes and have the ability to restore them.
    * Context menu
        * Hold on a recipe to show shortcuts (delete, add category/tag, share, …etc)
    * Multi select
        * Select multiple recipes to add them all to a category, add a tag, grocery list, meal plan, share, delete, …etc
    * Swipe actions
        * Swipe a recipe to show hidden actions/shortcuts
    * Recipe thumbnail
        * Each recipe should be able to have a small thumbnail of what the recipe should look like.
* ### Calendar
    * Appear like Apple’s calendar
    * Sync to Apple calendar
    * Sync to Google calendar
    * Add button
    * Context menu
        * Hold on a calendar item to show shortcuts (delete)
* ### Shopping list
    * Add button
    * Select recipes to create a shopping list from
    * Select a time range to pull recipes from to create a shopping list
    * Auto group same ingredients
    * Auto group ingredient categories
    * Delete items
*  ### Settings
    * Default units
    * API management
    * Show tips again
    * Change theme
* ### Explore recipes
    * Search for a recipe
        * Pull from All-Recipes or other sites and display results
    * Show search results
        * Have the ability to save a result as your own recipe
            * Edit recipe parts before saving it
## Other Views
* ### Add recipe
    * Ingredient field
        * Plus button below to add more fields
        * Tapping on the ingredient field should show a list of ingredients to choose from or search
            * Have a button that triggers a sheet to quickly add a new ingredient to use
            * Select multiple ingredients and automatically add the fields for them
    * Instruction field
        * Plus button below to add more fields
        * Automatically match ingredient names used and include the measurement in the instructions
    * Add another recipe/recipe part into this one
        * Add all ingredient and instruction fields to the recipe as a recipe part
            * Select specific ingredients or instructions to include from a different recipe
        * Add a recipe from the recipe explore view (or a link from an integrated source)
    * Scan images
        * Auto fill fields
            * Have a section for data that couldn’t be automatically placed
                * Allow the user to easily put it where it belongs
        * User confirmation that everything is correct
        * Appear in a sheet
    * Add a picture
        * Will be used as the thumbnail and as the main picture in the recipe view
* ### View/edit recipe
    * Display all recipe info
    * Have a play button at the end of each line and the beginning of each section
        * The button should trigger Siri to read the line/box or section
    * Voice commands should be available to proceed to the next step, repeat the current step, or go back to the previous step
    * Show recipe picture
    * Edit/save button
* ### Create calendar item
    * Inputs for name, date, time, place, …etc
    * Input for color
        * Color can be related to a category, random, user chosen, apple calendar (shared or whatnot), …etc
    * Show/hide recipe thumbnail(s) on calendar item
    * Add recipes to attach to the calendar event
        * When the calendar event is synced to Apple or Google calendar then the body of the event should contain a link back to the calendar item in the app
* ### View/edit calendar item
    * Show name, date, time, place, …etc
    * Have a carousel of the recipe thumbnails
    * List associated recipes
        * Click the recipe to go to the recipe view
        * Context menu for deleting a recipe from the calendar item
    * Edit/save button
