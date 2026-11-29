# مثال 716600 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716600-words-evlen-sortw-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown"), [], "حالة 2")
تأكد_يساوي(ف("fox window silver pencil cloud"), ["eilrsv", "dinoww", "ceilnp"], "حالة 3")
تأكد_يساوي(ف("tree light the cloud moon dog orange"), ["mnoo", "eert", "aegnor"], "حالة 4")
تأكد_يساوي(ف("noon silver orange the night list winter"), ["nnoo", "ilst", "einrtw", "eilrsv", "aegnor"], "حالة 5")
