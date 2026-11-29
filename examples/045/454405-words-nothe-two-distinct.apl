# مثال 454405 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454405-words-nothe-two-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code"), 1, "حالة 2")
تأكد_يساوي(ف("dog list purple noon pencil list"), 5, "حالة 3")
تأكد_يساوي(ف("market river over summer radar orange stone"), 7, "حالة 4")
تأكد_يساوي(ف("eye the apple orange window winter"), 4, "حالة 5")
