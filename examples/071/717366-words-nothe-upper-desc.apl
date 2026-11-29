# مثال 717366 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717366-words-nothe-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data silver level"), ["SILVER", "LEVEL", "DATA"], "حالة 2")
تأكد_يساوي(ف("summer river list summer ocean star"), ["SUMMER", "SUMMER", "STAR", "RIVER", "OCEAN", "LIST"], "حالة 3")
تأكد_يساوي(ف("lazy purple orange yellow bridge rocket noon"), ["YELLOW", "ROCKET", "PURPLE", "ORANGE", "NOON", "LAZY", "BRIDGE"], "حالة 4")
تأكد_يساوي(ف("noon banana loop river moon night item bridge"), ["RIVER", "NOON", "NIGHT", "MOON", "LOOP", "ITEM", "BRIDGE", "BANANA"], "حالة 5")
