# مثال 454394 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454394-words-nothe-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple river"), ["r", "e"], "حالة 2")
تأكد_يساوي(ف("over code light moon ocean data"), ["a", "n", "n", "t", "e", "r"], "حالة 3")
تأكد_يساوي(ف("winter market data garden fox loop jumps item"), ["m", "s", "p", "x", "n", "a", "t", "r"], "حالة 4")
تأكد_يساوي(ف("over stone code ocean item dog planet jumps list"), ["t", "s", "t", "g", "m", "n", "e", "e", "r"], "حالة 5")
