# مثال 979506 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق آخر حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter vend, map last, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979506-words-vend-last-last.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree cloud eye"), "e", "حالة 2")
تأكد_يساوي(ف("brown data river summer market"), "a", "حالة 3")
تأكد_يساوي(ف("data tree window moon kayak loop silver cloud"), "e", "حالة 4")
تأكد_يساوي(ف("banana rocket quick quick tent tent radar river summer"), "a", "حالة 5")
