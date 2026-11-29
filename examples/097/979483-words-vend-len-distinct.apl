# مثال 979483 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter vend, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979483-words-vend-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("night bridge star"), 1, "حالة 2")
تأكد_يساوي(ف("brown tree garden loop fox stone"), 2, "حالة 3")
تأكد_يساوي(ف("data garden ocean rocket winter pencil"), 1, "حالة 4")
تأكد_يساوي(ف("kayak kayak fox winter over night bridge light silver"), 1, "حالة 5")
