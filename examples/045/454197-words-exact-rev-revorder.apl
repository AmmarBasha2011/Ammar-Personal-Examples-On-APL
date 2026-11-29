# مثال 454197 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454197-words-exact-rev-revorder.apl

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
    لو طول(w) == 3:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market eye"), ["eye"], "حالة 2")
تأكد_يساوي(ف("code garden summer list"), [], "حالة 3")
تأكد_يساوي(ف("level yellow orange dog silver silver tree list"), ["god"], "حالة 4")
تأكد_يساوي(ف("pencil radar winter river market silver summer light kayak"), [], "حالة 5")
