# مثال 717317 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717317-words-exact-tag-revorder.apl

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
    لو طول(w) == 5:
      r.أضف(w[0] + str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow the"), [], "حالة 2")
تأكد_يساوي(ف("eye fox lazy market market over"), [], "حالة 3")
تأكد_يساوي(ف("ocean apple level summer item purple forest bridge"), ["l5", "a5", "o5"], "حالة 4")
تأكد_يساوي(ف("over orange brown eye code purple item stone kayak"), ["k5", "s5", "b5"], "حالة 5")
