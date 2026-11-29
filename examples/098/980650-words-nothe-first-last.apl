# مثال 980650 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980650-words-nothe-first-last.apl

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
تأكد_يساوي(ف("bridge"), "b", "حالة 2")
تأكد_يساوي(ف("ocean window garden cloud cloud"), "c", "حالة 3")
تأكد_يساوي(ف("eye data code light stone data tree garden"), "g", "حالة 4")
تأكد_يساوي(ف("yellow night purple banana rocket winter"), "w", "حالة 5")
