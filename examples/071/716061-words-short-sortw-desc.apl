# مثال 716061 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716061-words-short-sortw-desc.apl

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
    لو طول(w) < 6:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean"), ["aceno"], "حالة 2")
تأكد_يساوي(ف("tent moon yellow summer"), ["mnoo", "entt"], "حالة 3")
تأكد_يساوي(ف("item list star yellow radar list forest purple"), ["ilst", "ilst", "eimt", "arst", "aadrr"], "حالة 4")
تأكد_يساوي(ف("dog fox code yellow summer noon window fox pencil"), ["nnoo", "fox", "fox", "dgo", "cdeo"], "حالة 5")
