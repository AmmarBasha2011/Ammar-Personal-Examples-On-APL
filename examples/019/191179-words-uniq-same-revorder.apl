# مثال 191179 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191179-words-uniq-same-revorder.apl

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
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest fox lazy"), ["lazy", "fox", "forest"], "حالة 2")
تأكد_يساوي(ف("brown silver window window list light"), ["light", "list", "silver", "brown"], "حالة 3")
تأكد_يساوي(ف("light light garden lazy ocean garden light"), ["light", "garden", "ocean", "lazy", "garden", "light", "light"], "حالة 4")
تأكد_يساوي(ف("banana loop summer rocket orange orange noon list purple"), ["list", "orange", "orange", "rocket"], "حالة 5")
