# مثال 980435 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980435-words-uniq-stars-cat.apl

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
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog rocket item"), "*dog**rocket**item*", "حالة 2")
تأكد_يساوي(ف("window jumps summer eye loop"), "*jumps*", "حالة 3")
تأكد_يساوي(ف("item noon tree bridge loop brown tree star"), "*item**bridge**brown**star*", "حالة 4")
تأكد_يساوي(ف("garden tree tent forest orange orange brown eye"), "*garden**forest**orange**orange**brown*", "حالة 5")
