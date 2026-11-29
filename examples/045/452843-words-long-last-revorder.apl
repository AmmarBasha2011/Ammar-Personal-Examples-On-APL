# مثال 452843 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452843-words-long-last-revorder.apl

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
    لو طول(w) > 3:
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy forest"), ["t", "y"], "حالة 2")
تأكد_يساوي(ف("summer jumps light loop"), ["p", "t", "s", "r"], "حالة 3")
تأكد_يساوي(ف("loop garden banana window loop bridge garden over"), ["r", "n", "e", "p", "w", "a", "n", "p"], "حالة 4")
تأكد_يساوي(ف("window garden dog apple river rocket planet yellow over"), ["r", "w", "t", "t", "r", "e", "n", "w"], "حالة 5")
