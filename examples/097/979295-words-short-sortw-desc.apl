# مثال 979295 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979295-words-short-sortw-desc.apl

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
تأكد_يساوي(ف("item kayak over"), ["eorv", "eimt", "aakky"], "حالة 2")
تأكد_يساوي(ف("planet window silver moon loop radar"), ["mnoo", "loop", "aadrr"], "حالة 3")
تأكد_يساوي(ف("light loop rocket apple market summer"), ["loop", "ghilt", "aelpp"], "حالة 4")
تأكد_يساوي(ف("tent level quick forest item stone planet tree orange"), ["entt", "enost", "eimt", "eert", "eellv", "cikqu"], "حالة 5")
