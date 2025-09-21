import Toybox.Lang;

// Function to determine if a character is present in a character array
function contains(array as Array<Char>, element as Char) as Boolean {

    if (array == null) {
        return false;
    }

    var length = array.size();
    for (var i = 0; i < length; i++) {
        if (array[i] == element) {
            return true;
        }
    }

    return false;
}