import 'package:flutter/material.dart';
import '../models/first_aid_guide.dart';


const List<FirstAidGuide> firstAidGuides = [
  // ───────────── CPR
  FirstAidGuide(
    id: 'cpr',
    title: 'CPR',
    description: 'Restart breathing and circulation',
    category: GuideCategory.urgent,
    icon: Icons.monitor_heart_outlined,
    color: Color(0xFFE5393F),
    isHighPriority: true,
    imageFolder: 'rcp',
    coverImage: 'assets/images/cover_cpr.png',
    steps: [
      GuideStep(
        title: 'Recognize the emergency',
        instruction:
            'Move the person away from danger. Check if they respond, then check their breathing (10 seconds maximum).',
        image: 'rcp_01_',
      ),
      GuideStep(
        title: 'Call for help',
        instruction: 'Call emergency services and ask for a defibrillator.',
        image: 'rcp_02_',
      ),
      GuideStep(
        title: 'Begin chest compressions',
        instruction:
            'Lay the person on a hard surface with the chest bare. Place both hands at the center of the chest, arms straight, and push the breastbone down 4-5 cm.',
        importantNote: 'Aim for 100-120 compressions per minute.',
        whatNotToDo: 'Never leave the person alone unless you must call for help.',
        image: 'rcp_03_',
      ),
      GuideStep(
        title: 'Rescue breaths',
        instruction:
            'After 30 compressions, give 2 breaths of 1 second each (head tilted back, nose pinched).',
        importantNote: 'Do not stop compressions for more than 10 seconds.',
        image: 'rcp_04_',
      ),
      GuideStep(
        title: 'Use a defibrillator',
        instruction:
            'If a defibrillator (AED) arrives, switch it on and follow its voice instructions. Resume compressions right after any shock.',
        image: 'rcp_05_',
      ),
      GuideStep(
        title: 'After recovery',
        instruction:
            'If the person starts breathing again, keep watching them until the emergency team arrives.',
        image: 'rcp_06_',
      ),
    ],
  ),

  // ───────────── Bleeding
  FirstAidGuide(
    id: 'bleeding',
    title: 'Bleeding',
    description: 'Control blood loss safely',
    category: GuideCategory.urgent,
    icon: Icons.water_drop_outlined,
    color: Color(0xFFE5393F),
    isHighPriority: true,
    imageFolder: 'plaie',
    coverImage: 'assets/images/cover_bleeding.png',
    steps: [
      GuideStep(
        title: 'Protect yourself',
        instruction: 'Wash your hands or put on gloves.',
        image: 'plaie_01_',
      ),
      GuideStep(
        title: 'Clean the wound',
        instruction: 'Rinse the wound well with water, with or without soap.',
        image: 'plaie_02_',
      ),
      GuideStep(
        title: 'Disinfect',
        instruction: 'Apply an antiseptic.',
        image: 'plaie_03_',
      ),
      GuideStep(
        title: 'Cover the wound',
        instruction: 'Cover it with a dressing.',
        image: 'plaie_04_',
      ),
      GuideStep(
        title: 'Protect yourself',
        instruction: 'For a deeper wound, wash your hands or put on gloves.',
        image: 'plaie_05_',
      ),
      GuideStep(
        title: 'Cover with a clean cloth',
        instruction:
            'Cover the wound with a clean cloth to protect it from infection, without touching it. A doctor will treat it.',
        image: 'plaie_06_',
      ),
      GuideStep(
        title: 'Object in the wound',
        instruction:
            'If an object is stuck in the wound, avoid removing or moving it.',
        whatNotToDo: 'Do not pull out the object.',
        image: 'plaie_07_',
      ),
      GuideStep(
        title: 'Heavy bleeding: press and call',
        instruction:
            'If the wound is bleeding and nothing is stuck in it, press on the wound and call emergency services.',
        image: 'plaie_08_',
      ),
      GuideStep(
        title: 'Avoid contact with blood',
        instruction:
            'Avoid any contact with the blood as far as possible.',
        image: 'plaie_09_',
      ),
      GuideStep(
        title: 'Press on the wound',
        instruction:
            'Press firmly with a clean cloth. Do not press if there is an object in the wound, multiple wounds, or bleeding you cannot control.',
        image: 'plaie_10_',
      ),
      GuideStep(
        title: 'Bleeding you cannot stop',
        instruction: 'Apply a tourniquet and note the time it was applied.',
        importantNote: 'Write down the time the tourniquet was applied.',
        image: 'plaie_11_',
      ),
    ],
  ),

  // ───────────── Burns
  FirstAidGuide(
    id: 'burns',
    title: 'Burns',
    description: 'Cool and protect the skin',
    category: GuideCategory.injury,
    icon: Icons.local_fire_department_outlined,
    color: Color(0xFFF59E0B),
    imageFolder: 'brulure',
    coverImage: 'assets/images/cover_burns.png',
    steps: [
      GuideStep(
        title: 'Remove the cause',
        instruction:
            'Remove whatever caused the burn. Take off clothing touching the skin.',
        image: 'brulure_01_',
      ),
      GuideStep(
        title: 'Cool with water',
        instruction:
            'Use cool running water (not ice-cold) until the pain goes away.',
        image: 'brulure_02_',
      ),
      GuideStep(
        title: 'Sterile dressing',
        instruction: 'Cover with sterile gauze.',
        image: 'brulure_03_',
      ),
      GuideStep(
        title: 'Monitor',
        instruction:
            'If the burn becomes red, hot and painful, see a doctor. If you are unsure how serious it is, call emergency services for advice.',
        whatNotToDo: 'Never pop a blister.',
        image: 'brulure_04_',
      ),
      GuideStep(
        title: 'Tetanus vaccine',
        instruction: 'Make sure the vaccine is up to date.',
        image: 'brulure_05_',
      ),
      GuideStep(
        title: 'What not to do',
        instruction: 'Do not put any other substance on the burn.',
        whatNotToDo: 'No butter, toothpaste or ice.',
        image: 'brulure_06_',
      ),
      GuideStep(
        title: 'If clothes are on fire: protect yourself',
        instruction: 'Do not put your own life in danger.',
        image: 'brulure_07_',
      ),
      GuideStep(
        title: 'If clothes are on fire: tell the person',
        instruction:
            'Shout at them not to run, to protect their neck and face, and to roll on the ground to put out the flames.',
        image: 'brulure_08_',
      ),
      GuideStep(
        title: 'If clothes are on fire: help',
        instruction:
            'Roll the person on the ground, or douse them with water depending on the type of fire.',
        image: 'brulure_09_',
      ),
    ],
  ),

  // ───────────── Fainting 
  FirstAidGuide(
    id: 'fainting',
    title: 'Fainting',
    description: 'Position and monitor safely',
    category: GuideCategory.basics,
    icon: Icons.favorite_border,
    color: Color(0xFF7C4DDB),
    imageFolder: 'pls',
    coverImage: 'assets/images/cover_fainting.png',
    steps: [
      GuideStep(
        title: 'Prepare',
        instruction:
            'Move the person away from danger and call emergency services. Check if they respond, then check breathing (10 seconds maximum).',
        image: 'pls_01_',
      ),
      GuideStep(
        title: 'Align the body',
        instruction:
            'Place the legs in line with the body. Bend the nearest arm at a right angle, palm facing up.',
        image: 'pls_02_',
      ),
      GuideStep(
        title: 'Hand against the cheek',
        instruction:
            'Take the far hand and place it against the cheek nearest to you. Keep holding it.',
        image: 'pls_03_',
      ),
      GuideStep(
        title: 'Bend the leg',
        instruction:
            'Hold the far leg behind the knee, bend it to 90° and bring the foot close to the buttock.',
        image: 'pls_04_',
      ),
      GuideStep(
        title: 'Roll the person',
        instruction:
            'Step back and push on the knee to roll the person over until the knee touches the ground.',
        image: 'pls_05_',
      ),
      GuideStep(
        title: 'Lock the position',
        instruction:
            'Keep the top leg at 90° to the thigh. Gently remove your hand, leaving the person\'s hand under their head.',
        image: 'pls_06_',
      ),
      GuideStep(
        title: 'Monitor',
        instruction:
            'Keep the head tilted back, open the mouth to let fluids drain, and watch the breathing.',
        image: 'pls_07_',
      ),
    ],
  ),

  // ───────────── Carbon monoxide
  FirstAidGuide(
    id: 'co',
    title: 'Carbon monoxide',
    description: 'Gas poisoning: get fresh air fast',
    category: GuideCategory.urgent,
    icon: Icons.cloud_outlined,
    color: Color(0xFF475569),
    isHighPriority: true,
    imageFolder: 'co',
    coverImage: 'assets/images/cover_co.png',
    steps: [
      GuideStep(
        title: 'Ventilate',
        instruction: 'Open the doors and windows.',
        image: 'co_01_',
      ),
      GuideStep(
        title: 'Switch off the device',
        instruction: 'Turn off the device causing the problem.',
        image: 'co_02_',
      ),
      GuideStep(
        title: 'Move outside',
        instruction: 'Take the person into the fresh air.',
        image: 'co_03_',
      ),
      GuideStep(
        title: 'Comfortable position',
        instruction:
            'Help the person into a comfortable position and keep them calm.',
        image: 'co_04_',
      ),
      GuideStep(
        title: 'Call for help',
        instruction: 'Call Civil Protection: 14.',
        image: 'co_05_',
      ),
      GuideStep(
        title: 'Unconscious: ventilate and switch off',
        instruction: 'Open the windows and turn off the device.',
        image: 'co_06_',
      ),
      GuideStep(
        title: 'Unconscious: move them out',
        instruction:
            'Emergency move to fresh air: pull the person by the ankles or by the wrists.',
        image: 'co_07_',
      ),
      GuideStep(
        title: 'Unconscious: check breathing',
        instruction:
            'Breathing: recovery position, call for help, cover and watch them. Not breathing: call for help, then start CPR (30 compressions and 2 breaths; compressions only if you cannot give breaths).',
        image: 'co_08_',
      ),
      GuideStep(
        title: 'Smoke-filled room',
        instruction:
            'Hold your breath (a cloth over the mouth does not protect you). Stay no more than 30 seconds.',
        whatNotToDo: 'Do not rely on a cloth over your mouth.',
        image: 'co_09_',
      ),
      GuideStep(
        title: 'Fire',
        instruction:
            'Cover yourself as much as possible with clothing and protect your face and hands.',
        image: 'co_10_',
      ),
      GuideStep(
        title: 'Gas leak',
        instruction:
            'Do not create sparks (light switches, doorbell, flashlight).',
        whatNotToDo: 'Do not use switches, the doorbell or a flashlight.',
        image: 'co_11_',
      ),
      GuideStep(
        title: 'Electrical danger',
        instruction: 'Cut the power before touching the person.',
        image: 'co_12_',
      ),
    ],
  ),
];