
class_name OpeningDialogue
extends RefCounted

# Project 001 - Alexis Opening Dialogue
# Shadow Forge Studios

static func get_lines() -> Array[Dictionary]:
    return [
        {
            "type": "line",
            "speaker": "Alexis",
            "text": "Damn... it's beautiful up here."
        },
        {
            "type": "line",
            "speaker": "Alexis",
            "text": "Almost makes you forget what happened to this place."
        },
        {
            "type": "line",
            "speaker": "Alexis",
            "text": "Look at that sunset. Haven't seen colours like that in years."
        },
        {
            "type": "line",
            "speaker": "Alexis",
            "text": "Wait... what's that sound?"
        },
        {
            "type": "line",
            "speaker": "Alexis",
            "text": "Oh, great. The rads are getting pretty high."
        },
        {
            "type": "choice",
            "speaker": "Alexis",
            "text": "Should probably head back...",
            "options": [
                {"text": "Head back to the bunker", "next": 6},
                {"text": "Stay a little longer", "next": 7}
            ]
        },
        {
            "type": "line",
            "speaker": "Alexis",
            "text": "Alright. Beautiful view, but I've got a bunker to get back to."
        },
        {
            "type": "line",
            "speaker": "Alexis",
            "text": "Just another minute. Then I'm heading back."
        }
    ]
