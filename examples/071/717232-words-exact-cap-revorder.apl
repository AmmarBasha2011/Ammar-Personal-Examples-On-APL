# مثال 717232 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717232-words-exact-cap-revorder.apl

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
    لو طول(w) == 6:
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest night jumps"), ["Forest"], "حالة 2")
تأكد_يساوي(ف("apple list brown item"), [], "حالة 3")
تأكد_يساوي(ف("code tent level banana forest stone tent"), ["Forest", "Banana"], "حالة 4")
تأكد_يساوي(ف("market river ocean yellow garden dog garden kayak"), ["Garden", "Garden", "Yellow", "Market"], "حالة 5")
