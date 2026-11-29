# مثال 980940 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980940-words-late-rev-sorted.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w[0] >= "m":
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), ["thgin"], "حالة 2")
تأكد_يساوي(ف("level tent light window cloud planet"), ["tenalp", "tnet", "wodniw"], "حالة 3")
تأكد_يساوي(ف("yellow cloud moon moon planet eye night jumps"), ["noom", "noom", "tenalp", "thgin", "wolley"], "حالة 4")
تأكد_يساوي(ف("the the purple window level garden level"), ["eht", "eht", "elprup", "wodniw"], "حالة 5")
