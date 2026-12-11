import 'models/first_aid_guide.dart';

class StepText {
  final String title;
  final String instruction;
  final String? importantNote;
  final String? whatNotToDo;
  const StepText({
    required this.title,
    required this.instruction,
    this.importantNote,
    this.whatNotToDo,
  });
}

class GuideText {
  final String title;
  final String description;
  final List<StepText> steps;
  const GuideText({
    required this.title,
    required this.description,
    required this.steps,
  });
}

// Arabic texts. The steps must be in the SAME ORDER and the SAME NUMBER as
// the English steps in first_aid_data.dart (CPR 6, bleeding 11, burns 9,
// fainting 7, carbon monoxide 12).
// TO BE REVIEWED by an Arabic speaker and a first-aid trainer before release.
const Map<String, GuideText> guideTextsAr = {
  'cpr': GuideText(
    title: 'الإنعاش القلبي الرئوي',
    description: 'إعادة التنفس والدورة الدموية',
    steps: [
      StepText(
        title: 'تعرّف على الحالة',
        instruction:
            'أبعد الشخص عن الخطر. تحقّق من استجابته، ثم من تنفّسه (10 ثوانٍ كحدّ أقصى).',
      ),
      StepText(
        title: 'اطلب المساعدة',
        instruction:
            'اتصل بخدمات الطوارئ واطلب جهاز مزيل الرجفان (جهاز صدمات القلب).',
      ),
      StepText(
        title: 'ابدأ ضغطات الصدر',
        instruction:
            'ضع الشخص على سطح صلب مع كشف الصدر. ضع يديك معًا في منتصف الصدر وذراعاك مستقيمتان، واضغط على عظمة القص بمقدار 4-5 سم.',
        importantNote: 'اضغط بمعدل 100-120 ضغطة في الدقيقة.',
        whatNotToDo: 'لا تترك الشخص وحده إلا إذا اضطررت إلى طلب المساعدة.',
      ),
      StepText(
        title: 'الأنفاس الإنقاذية',
        instruction:
            'بعد 30 ضغطة، أعطِ نَفَسين مدة كلٍّ منهما ثانية واحدة (مع إمالة الرأس إلى الخلف وسدّ الأنف).',
        importantNote: 'لا توقف الضغطات أكثر من 10 ثوانٍ.',
      ),
      StepText(
        title: 'استخدم جهاز مزيل الرجفان',
        instruction:
            'عند وصول الجهاز، شغّله واتبع تعليماته الصوتية. استأنف الضغطات فور أي صدمة.',
      ),
      StepText(
        title: 'بعد الإفاقة',
        instruction:
            'إذا عاد الشخص إلى التنفس، ابقَ بجانبه وراقبه حتى يصل فريق الإسعاف.',
      ),
    ],
  ),
  'bleeding': GuideText(
    title: 'النزيف',
    description: 'السيطرة على فقدان الدم بأمان',
    steps: [
      StepText(
        title: 'احمِ نفسك',
        instruction: 'اغسل يديك أو ارتدِ قفازات.',
      ),
      StepText(
        title: 'نظّف الجرح',
        instruction: 'اشطف الجرح جيدًا بالماء، مع الصابون أو من دونه.',
      ),
      StepText(
        title: 'عقّم الجرح',
        instruction: 'ضع مطهّرًا.',
      ),
      StepText(
        title: 'غطِّ الجرح',
        instruction: 'غطِّه بضمادة.',
      ),
      StepText(
        title: 'احمِ نفسك',
        instruction: 'في الجرح العميق، اغسل يديك أو ارتدِ قفازات.',
      ),
      StepText(
        title: 'غطِّه بقطعة قماش نظيفة',
        instruction:
            'غطِّ الجرح بقطعة قماش نظيفة لحمايته من العدوى دون لمسه. سيعالجه الطبيب.',
      ),
      StepText(
        title: 'جسم عالق في الجرح',
        instruction:
            'إذا كان هناك جسم عالق في الجرح، تجنّب إزالته أو تحريكه.',
        whatNotToDo: 'لا تنزع الجسم العالق.',
      ),
      StepText(
        title: 'نزيف شديد: اضغط واتصل',
        instruction:
            'إذا كان الجرح ينزف ولا يوجد جسم عالق فيه، اضغط على الجرح واتصل بخدمات الطوارئ.',
      ),
      StepText(
        title: 'تجنّب ملامسة الدم',
        instruction: 'تجنّب أي تلامس مع الدم قدر الإمكان.',
      ),
      StepText(
        title: 'اضغط على الجرح',
        instruction:
            'اضغط بقوة بقطعة قماش نظيفة. لا تضغط إذا كان هناك جسم في الجرح، أو جروح متعددة، أو نزيف لا يمكنك السيطرة عليه.',
      ),
      StepText(
        title: 'نزيف لا يتوقف',
        instruction: 'ضع عاصبة (رباطًا ضاغطًا) وسجّل وقت وضعها.',
        importantNote: 'اكتب وقت وضع العاصبة.',
      ),
    ],
  ),
  'burns': GuideText(
    title: 'الحروق',
    description: 'برّد الجلد واحمِه',
    steps: [
      StepText(
        title: 'أزل السبب',
        instruction:
            'أزل ما تسبّب في الحرق. انزع الملابس الملامسة للجلد.',
      ),
      StepText(
        title: 'برّد بالماء',
        instruction: 'استخدم ماءً جاريًا باردًا (وليس مثلّجًا) حتى يزول الألم.',
      ),
      StepText(
        title: 'ضمادة معقّمة',
        instruction: 'غطِّ الحرق بشاش معقّم.',
      ),
      StepText(
        title: 'راقب',
        instruction:
            'إذا احمرّ الحرق وسخن وازداد ألمه فراجع الطبيب. وإذا لم تكن متأكدًا من خطورته فاتصل بالطوارئ لطلب النصيحة.',
        whatNotToDo: 'لا تفقأ الفقاعة أبدًا.',
      ),
      StepText(
        title: 'لقاح الكزاز (التيتانوس)',
        instruction: 'تأكد من أن اللقاح محدَّث.',
      ),
      StepText(
        title: 'ما يجب تجنّبه',
        instruction: 'لا تضع أي مادة أخرى على الحرق.',
        whatNotToDo: 'لا زبدة ولا معجون أسنان ولا ثلج.',
      ),
      StepText(
        title: 'إذا اشتعلت الملابس: احمِ نفسك',
        instruction: 'لا تعرّض حياتك للخطر.',
      ),
      StepText(
        title: 'إذا اشتعلت الملابس: وجّه الشخص',
        instruction:
            'اصرخ عليه ألّا يركض، وأن يحمي عنقه ووجهه، وأن يتدحرج على الأرض لإطفاء اللهب.',
      ),
      StepText(
        title: 'إذا اشتعلت الملابس: ساعده',
        instruction:
            'دحرج الشخص على الأرض، أو اسكب عليه الماء بحسب نوع الحريق.',
      ),
    ],
  ),
  'fainting': GuideText(
    title: 'الإغماء',
    description: 'ضع الشخص في الوضعية الصحيحة وراقبه',
    steps: [
      StepText(
        title: 'التحضير',
        instruction:
            'أبعد الشخص عن الخطر واتصل بالطوارئ. تحقّق من استجابته ثم من تنفّسه (10 ثوانٍ كحدّ أقصى).',
      ),
      StepText(
        title: 'اضبط وضعية الجسم',
        instruction:
            'ضع الساقين في امتداد الجسم. اثنِ الذراع القريبة بزاوية قائمة وراحة اليد إلى الأعلى.',
      ),
      StepText(
        title: 'اليد على الخد',
        instruction:
            'أمسك اليد البعيدة وضعها على الخد القريب منك، وأبقِها ممسوكة.',
      ),
      StepText(
        title: 'اثنِ الساق',
        instruction:
            'أمسك الساق البعيدة من خلف الركبة، واثنِها بزاوية 90° وقرّب القدم من الأرداف.',
      ),
      StepText(
        title: 'اقلب الشخص',
        instruction:
            'تراجع قليلًا واضغط على الركبة لتقلبه حتى تلامس الركبة الأرض.',
      ),
      StepText(
        title: 'ثبّت الوضعية',
        instruction:
            'أبقِ الساق العلوية بزاوية 90° مع الفخذ. اسحب يدك برفق مع ترك يد الشخص تحت رأسه.',
      ),
      StepText(
        title: 'راقب',
        instruction:
            'أبقِ الرأس مائلًا إلى الخلف، وافتح الفم ليخرج السوائل، وراقب التنفس.',
      ),
    ],
  ),
  'co': GuideText(
    title: 'أول أكسيد الكربون',
    description: 'التسمم بالغاز: أخرج الشخص إلى الهواء النقي بسرعة',
    steps: [
      StepText(
        title: 'التهوية',
        instruction: 'افتح الأبواب والنوافذ.',
      ),
      StepText(
        title: 'أطفئ الجهاز',
        instruction: 'أطفئ الجهاز المتسبب في المشكلة.',
      ),
      StepText(
        title: 'اخرج إلى الخارج',
        instruction: 'انقل الشخص إلى الهواء الطلق.',
      ),
      StepText(
        title: 'وضعية مريحة',
        instruction: 'ساعد الشخص على اتخاذ وضعية مريحة وأبقِه هادئًا.',
      ),
      StepText(
        title: 'اطلب المساعدة',
        instruction: 'اتصل بالحماية المدنية: 14.',
      ),
      StepText(
        title: 'فاقد الوعي: هوِّ وأطفئ',
        instruction: 'افتح النوافذ وأطفئ الجهاز.',
      ),
      StepText(
        title: 'فاقد الوعي: أخرجه',
        instruction:
            'نقل طارئ إلى الهواء الطلق: اسحب الشخص من كاحليه أو من معصميه.',
      ),
      StepText(
        title: 'فاقد الوعي: تحقّق من التنفس',
        instruction:
            'يتنفس: ضعه في وضعية الإفاقة، واطلب المساعدة، وغطِّه وراقبه. لا يتنفس: اطلب المساعدة ثم ابدأ الإنعاش القلبي الرئوي (30 ضغطة ونَفَسان؛ ضغطات فقط إن لم تستطع إعطاء الأنفاس).',
      ),
      StepText(
        title: 'غرفة مليئة بالدخان',
        instruction:
            'احبس نَفَسك (قطعة القماش على الفم لا تحميك). لا تبقَ أكثر من 30 ثانية.',
        whatNotToDo: 'لا تعتمد على قطعة قماش على فمك.',
      ),
      StepText(
        title: 'حريق',
        instruction: 'غطِّ نفسك قدر الإمكان بالملابس واحمِ وجهك ويديك.',
      ),
      StepText(
        title: 'تسرّب الغاز',
        instruction:
            'لا تتسبّب في أي شرارة (مفاتيح الإضاءة، الجرس، المصباح).',
        whatNotToDo: 'لا تستخدم المفاتيح الكهربائية أو الجرس أو المصباح.',
      ),
      StepText(
        title: 'خطر كهربائي',
        instruction: 'اقطع التيار الكهربائي قبل لمس الشخص.',
      ),
    ],
  ),
};

/// Returns the texts of a guide in the requested language.
/// English comes from the guide itself. Arabic comes from guideTextsAr,
/// and falls back to English if the Arabic entry is missing or incomplete.
extension FirstAidGuideText on FirstAidGuide {
  GuideText textFor(String languageCode) {
    final ar = guideTextsAr[id];
    if (languageCode == 'ar' && ar != null && ar.steps.length == steps.length) {
      return ar;
    }
    return GuideText(
      title: title,
      description: description,
      steps: [
        for (final s in steps)
          StepText(
            title: s.title,
            instruction: s.instruction,
            importantNote: s.importantNote,
            whatNotToDo: s.whatNotToDo,
          ),
      ],
    );
  }
}