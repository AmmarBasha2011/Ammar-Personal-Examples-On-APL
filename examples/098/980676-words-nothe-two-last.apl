# مثال 980676 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980676-words-nothe-two-last.apl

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
    لو w != "the":
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps light"), "li", "حالة 2")
تأكد_يساوي(ف("silver stone moon yellow"), "ye", "حالة 3")
تأكد_يساوي(ف("apple ocean level star night over radar"), "ra", "حالة 4")
تأكد_يساوي(ف("silver bridge quick kayak summer rocket the"), "ro", "حالة 5")
