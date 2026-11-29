# مثال 980719 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980719-words-nothe-sortw-desc.apl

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
تأكد_يساوي(ف("item stone"), ["enost", "eimt"], "حالة 2")
تأكد_يساوي(ف("brown the tree level"), ["eert", "eellv", "bnorw"], "حالة 3")
تأكد_يساوي(ف("kayak rocket radar cloud code"), ["cekort", "cdlou", "cdeo", "aakky", "aadrr"], "حالة 4")
تأكد_يساوي(ف("fox pencil jumps bridge stone cloud item tree yellow"), ["jmpsu", "fox", "enost", "ellowy", "eimt", "eert", "ceilnp", "cdlou", "bdegir"], "حالة 5")
