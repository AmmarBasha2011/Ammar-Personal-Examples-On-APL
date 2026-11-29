# مثال 716240 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق عكس الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter vend, map rev, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716240-words-vend-rev-chars.apl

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
      r.أضف(w[::-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer tree kayak"), 4, "حالة 2")
تأكد_يساوي(ف("garden moon eye garden"), 3, "حالة 3")
تأكد_يساوي(ف("yellow radar night the window list banana tree"), 13, "حالة 4")
تأكد_يساوي(ف("purple pencil loop planet the tent rocket banana"), 15, "حالة 5")
