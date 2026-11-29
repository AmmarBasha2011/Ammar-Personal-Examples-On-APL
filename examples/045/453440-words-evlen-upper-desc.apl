# مثال 453440 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453440-words-evlen-upper-desc.apl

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
تأكد_يساوي(ف("list"), ["LIST"], "حالة 2")
تأكد_يساوي(ف("dog star the bridge orange"), ["STAR", "ORANGE", "BRIDGE"], "حالة 3")
تأكد_يساوي(ف("summer eye tree item data lazy jumps eye"), ["TREE", "SUMMER", "LAZY", "ITEM", "DATA"], "حالة 4")
تأكد_يساوي(ف("level purple loop data tree list garden tree jumps"), ["TREE", "TREE", "PURPLE", "LOOP", "LIST", "GARDEN", "DATA"], "حالة 5")
