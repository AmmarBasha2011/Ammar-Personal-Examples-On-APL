# مثال 191874 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191874-words-manyv-rev-sorted.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light winter loop"), ["pool", "retniw"], "حالة 2")
تأكد_يساوي(ف("radar dog forest apple"), ["elppa", "radar", "tserof"], "حالة 3")
تأكد_يساوي(ف("yellow over level orange quick"), ["egnaro", "kciuq", "level", "revo", "wolley"], "حالة 4")
تأكد_يساوي(ف("purple yellow summer bridge summer brown ocean window cloud"), ["duolc", "egdirb", "elprup", "naeco", "remmus", "remmus", "wodniw", "wolley"], "حالة 5")
