# مثال 453446 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453446-words-evlen-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), ["Item"], "حالة 2")
تأكد_يساوي(ف("level light stone jumps"), [], "حالة 3")
تأكد_يساوي(ف("planet fox purple garden tree"), ["Garden", "Planet", "Purple", "Tree"], "حالة 4")
تأكد_يساوي(ف("apple radar rocket over market data star"), ["Data", "Market", "Over", "Rocket", "Star"], "حالة 5")
