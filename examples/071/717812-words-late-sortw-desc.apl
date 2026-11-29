# مثال 717812 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717812-words-late-sortw-desc.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), [], "حالة 2")
تأكد_يساوي(ف("planet jumps the stone river"), ["enost", "eirrv", "eht", "aelnpt"], "حالة 3")
تأكد_يساوي(ف("night dog radar ocean tent noon eye radar"), ["nnoo", "ghint", "entt", "aceno", "aadrr", "aadrr"], "حالة 4")
تأكد_يساوي(ف("jumps pencil ocean pencil jumps over cloud brown"), ["eorv", "ceilnp", "ceilnp", "aceno"], "حالة 5")
