# مثال 981230 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981230-words-manyv-sortw-desc.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown market market"), ["aekmrt", "aekmrt"], "حالة 2")
تأكد_يساوي(ف("jumps quick noon garden"), ["nnoo", "cikqu", "adegnr"], "حالة 3")
تأكد_يساوي(ف("code lazy banana tree garden rocket"), ["eert", "cekort", "cdeo", "adegnr", "aaabnn"], "حالة 4")
تأكد_يساوي(ف("orange silver fox data apple apple stone"), ["enost", "eilrsv", "aelpp", "aelpp", "aegnor", "aadt"], "حالة 5")
