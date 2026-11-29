# مثال 979299 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979299-words-short-tag-revorder.apl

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
    لو طول(w) < 5:
      r.أضف(w[0] + str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps noon quick"), ["n4"], "حالة 2")
تأكد_يساوي(ف("stone river orange rocket stone"), [], "حالة 3")
تأكد_يساوي(ف("dog orange rocket code rocket market summer"), ["c4", "d3"], "حالة 4")
تأكد_يساوي(ف("cloud level loop winter market cloud orange star night"), ["s4", "l4"], "حالة 5")
