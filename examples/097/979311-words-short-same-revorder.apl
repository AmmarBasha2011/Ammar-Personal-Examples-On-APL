# مثال 979311 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979311-words-short-same-revorder.apl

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
    لو طول(w) < 6:
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar bridge"), ["radar"], "حالة 2")
تأكد_يساوي(ف("ocean purple bridge window lazy"), ["lazy", "ocean"], "حالة 3")
تأكد_يساوي(ف("dog summer rocket jumps star fox"), ["fox", "star", "jumps", "dog"], "حالة 4")
تأكد_يساوي(ف("fox quick star list noon item summer window ocean"), ["ocean", "item", "noon", "list", "star", "quick", "fox"], "حالة 5")
