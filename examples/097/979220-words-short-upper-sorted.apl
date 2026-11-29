# مثال 979220 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979220-words-short-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple eye kayak"), ["EYE", "KAYAK"], "حالة 2")
تأكد_يساوي(ف("loop banana brown apple"), ["APPLE", "BROWN", "LOOP"], "حالة 3")
تأكد_يساوي(ف("tree level fox moon code moon pencil"), ["CODE", "FOX", "LEVEL", "MOON", "MOON", "TREE"], "حالة 4")
تأكد_يساوي(ف("level garden river bridge kayak rocket code light the"), ["CODE", "KAYAK", "LEVEL", "LIGHT", "RIVER", "THE"], "حالة 5")
