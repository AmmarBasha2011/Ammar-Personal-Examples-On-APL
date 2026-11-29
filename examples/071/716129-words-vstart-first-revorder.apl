# مثال 716129 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vstart, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716129-words-vstart-first-revorder.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon stone"), [], "حالة 2")
تأكد_يساوي(ف("eye list star cloud window purple"), ["e"], "حالة 3")
تأكد_يساوي(ف("loop garden eye data moon cloud orange winter"), ["o", "e"], "حالة 4")
تأكد_يساوي(ف("loop ocean noon noon quick the silver lazy cloud"), ["o"], "حالة 5")
