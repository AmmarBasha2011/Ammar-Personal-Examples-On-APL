# مثال 979746 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979746-words-evlen-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river winter"), ["retniw"], "حالة 2")
تأكد_يساوي(ف("banana banana stone eye light"), ["ananab", "ananab"], "حالة 3")
تأكد_يساوي(ف("star eye list over planet summer banana winter"), ["tsil", "tenalp", "revo", "retniw", "remmus", "rats", "ananab"], "حالة 4")
تأكد_يساوي(ف("market market dog level cloud loop jumps data tree"), ["tekram", "tekram", "pool", "eert", "atad"], "حالة 5")
