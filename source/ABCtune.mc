import Toybox.System;
import Toybox.Lang;

class ABCtune {
    var title as String;
    var metre as String;
    var length as String;
    var key as String;
    var notes as String;
    function initialize(
        T as String, M as String, L as String, K as String, N as String
    ) {
        title = T;
        metre = M;
        length = L;
        key = K;
        notes = N;
    }
}