# مثال 717488 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717488-words-nothe-sortw-desc.apl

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
    لو w != "the":
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window"), ["dinoww"], "حالة 2")
تأكد_يساوي(ف("cloud purple eye loop"), ["loop", "elppru", "eey", "cdlou"], "حالة 3")
تأكد_يساوي(ف("market silver banana lazy silver river code garden"), ["eirrv", "eilrsv", "eilrsv", "cdeo", "alyz", "aekmrt", "adegnr", "aaabnn"], "حالة 4")
تأكد_يساوي(ف("winter river dog cloud item ocean light"), ["ghilt", "eirrv", "einrtw", "eimt", "dgo", "cdlou", "aceno"], "حالة 5")
