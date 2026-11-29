# مثال 191022 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191022-words-uniq-upper-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy"), ["LAZY"], "حالة 2")
تأكد_يساوي(ف("planet jumps tree planet list"), ["PLANET", "PLANET", "LIST", "JUMPS"], "حالة 3")
تأكد_يساوي(ف("data over orange radar level cloud dog"), ["OVER", "ORANGE", "DOG", "CLOUD"], "حالة 4")
تأكد_يساوي(ف("cloud stone window level brown pencil item market"), ["STONE", "PENCIL", "MARKET", "ITEM", "CLOUD", "BROWN"], "حالة 5")
