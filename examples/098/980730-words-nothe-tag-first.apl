# مثال 980730 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980730-words-nothe-tag-first.apl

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
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop planet"), "l4", "حالة 2")
تأكد_يساوي(ف("lazy rocket list silver"), "l4", "حالة 3")
تأكد_يساوي(ف("ocean data quick data stone jumps dog planet"), "o5", "حالة 4")
تأكد_يساوي(ف("quick summer banana winter orange quick code kayak loop"), "q5", "حالة 5")
