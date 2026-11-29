# مثال 979712 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979712-words-evlen-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud ocean brown"), [], "حالة 2")
تأكد_يساوي(ف("code moon window star yellow light"), ["CODE", "MOON", "STAR", "WINDOW", "YELLOW"], "حالة 3")
تأكد_يساوي(ف("bridge loop noon window item"), ["BRIDGE", "ITEM", "LOOP", "NOON", "WINDOW"], "حالة 4")
تأكد_يساوي(ف("yellow item market ocean fox planet loop"), ["ITEM", "LOOP", "MARKET", "PLANET", "YELLOW"], "حالة 5")
