# مثال 979516 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vend, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979516-words-vend-two-first.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver summer"), "", "حالة 2")
تأكد_يساوي(ف("silver ocean forest stone banana forest"), "st", "حالة 3")
تأكد_يساوي(ف("eye over apple yellow garden summer"), "ey", "حالة 4")
تأكد_يساوي(ف("the list level garden orange bridge kayak banana"), "th", "حالة 5")
