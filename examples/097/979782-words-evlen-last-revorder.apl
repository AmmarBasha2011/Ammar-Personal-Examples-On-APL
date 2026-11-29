# مثال 979782 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979782-words-evlen-last-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow"), ["w"], "حالة 2")
تأكد_يساوي(ف("brown purple rocket forest jumps stone"), ["t", "t", "e"], "حالة 3")
تأكد_يساوي(ف("night rocket noon bridge code rocket dog noon"), ["n", "t", "e", "e", "n", "t"], "حالة 4")
تأكد_يساوي(ف("purple garden purple night tree night"), ["e", "e", "n", "e"], "حالة 5")
