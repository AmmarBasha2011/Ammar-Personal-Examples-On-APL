# مثال 453238 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453238-words-vend-twice-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window code"), ["codecode"], "حالة 2")
تأكد_يساوي(ف("forest list purple moon yellow"), ["purplepurple"], "حالة 3")
تأكد_يساوي(ف("apple winter cloud river market stone the"), ["thethe", "stonestone", "appleapple"], "حالة 4")
تأكد_يساوي(ف("lazy radar item apple kayak jumps the brown lazy"), ["thethe", "appleapple"], "حالة 5")
