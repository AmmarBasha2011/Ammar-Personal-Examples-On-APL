# مثال 454301 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454301-words-exact-same-cat.apl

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
      r.أضف(w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow lazy"), "yellow", "حالة 2")
تأكد_يساوي(ف("garden fox code market"), "gardenmarket", "حالة 3")
تأكد_يساوي(ف("banana loop fox banana lazy kayak"), "bananabanana", "حالة 4")
تأكد_يساوي(ف("quick tent apple yellow garden moon brown night"), "yellowgarden", "حالة 5")
