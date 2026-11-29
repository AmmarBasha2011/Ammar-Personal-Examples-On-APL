# مثال 979719 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979719-words-evlen-upper-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night forest"), ["FOREST"], "حالة 2")
تأكد_يساوي(ف("the list noon jumps"), ["NOON", "LIST"], "حالة 3")
تأكد_يساوي(ف("pencil stone noon data item"), ["PENCIL", "NOON", "ITEM", "DATA"], "حالة 4")
تأكد_يساوي(ف("dog level quick forest summer code winter window"), ["WINTER", "WINDOW", "SUMMER", "FOREST", "CODE"], "حالة 5")
