# مثال 454383 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454383-words-nothe-first-last.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar code stone"), "s", "حالة 2")
تأكد_يساوي(ف("noon loop level light loop eye"), "e", "حالة 3")
تأكد_يساوي(ف("dog radar lazy eye tree planet item"), "i", "حالة 4")
تأكد_يساوي(ف("bridge eye moon stone rocket river summer window radar"), "r", "حالة 5")
