# مثال 716246 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vend, map len, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716246-words-vend-len-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye river eye"), "3 3", "حالة 2")
تأكد_يساوي(ف("orange cloud forest orange loop winter"), "6 6", "حالة 3")
تأكد_يساوي(ف("rocket summer window radar bridge ocean data"), "6 4", "حالة 4")
تأكد_يساوي(ف("summer garden market yellow data jumps quick winter cloud"), "4", "حالة 5")
