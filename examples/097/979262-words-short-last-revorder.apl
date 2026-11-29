# مثال 979262 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979262-words-short-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver"), [], "حالة 2")
تأكد_يساوي(ف("window window code star radar"), ["r", "e"], "حالة 3")
تأكد_يساوي(ف("level code kayak night stone data purple kayak"), ["a", "e"], "حالة 4")
تأكد_يساوي(ف("eye jumps yellow item bridge code winter pencil tree"), ["e", "e", "m", "e"], "حالة 5")
