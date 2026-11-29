# مثال 980647 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980647-words-nothe-first-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar data"), 2, "حالة 2")
تأكد_يساوي(ف("stone cloud cloud tent stone"), 5, "حالة 3")
تأكد_يساوي(ف("lazy winter over apple orange rocket item"), 7, "حالة 4")
تأكد_يساوي(ف("bridge bridge item market market night ocean item"), 8, "حالة 5")
