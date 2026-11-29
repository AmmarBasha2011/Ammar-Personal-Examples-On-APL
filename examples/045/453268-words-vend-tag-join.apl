# مثال 453268 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vend, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453268-words-vend-tag-join.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star"), "", "حالة 2")
تأكد_يساوي(ف("winter pencil rocket dog moon garden"), "", "حالة 3")
تأكد_يساوي(ف("list fox list market forest tree jumps silver"), "t4", "حالة 4")
تأكد_يساوي(ف("dog orange ocean loop rocket ocean over yellow eye"), "o6 e3", "حالة 5")
