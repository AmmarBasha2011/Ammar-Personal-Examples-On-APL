# مثال 454381 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454381-words-nothe-first-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), ["n"], "حالة 2")
تأكد_يساوي(ف("window quick loop yellow"), ["y", "l", "q", "w"], "حالة 3")
تأكد_يساوي(ف("orange tent loop summer tent yellow brown quick"), ["q", "b", "y", "t", "s", "l", "t", "o"], "حالة 4")
تأكد_يساوي(ف("ocean fox stone rocket star river"), ["r", "s", "r", "s", "f", "o"], "حالة 5")
