# مثال 979487 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter vend, map len, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979487-words-vend-len-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick loop noon"), "", "حالة 2")
تأكد_يساوي(ف("brown stone summer pencil quick pencil"), "5", "حالة 3")
تأكد_يساوي(ف("dog eye rocket yellow item winter jumps"), "3", "حالة 4")
تأكد_يساوي(ف("moon rocket brown orange winter the jumps orange quick"), "6", "حالة 5")
