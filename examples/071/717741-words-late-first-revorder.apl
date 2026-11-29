# مثال 717741 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717741-words-late-first-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow kayak winter"), ["w", "y"], "حالة 2")
تأكد_يساوي(ف("the night yellow level"), ["y", "n", "t"], "حالة 3")
تأكد_يساوي(ف("tent rocket brown tent market tree yellow"), ["y", "t", "m", "t", "r", "t"], "حالة 4")
تأكد_يساوي(ف("jumps cloud noon loop yellow planet apple"), ["p", "y", "n"], "حالة 5")
