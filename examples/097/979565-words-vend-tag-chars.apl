# مثال 979565 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter vend, map tag, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979565-words-vend-tag-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river tree eye"), 4, "حالة 2")
تأكد_يساوي(ف("purple ocean kayak fox cloud"), 2, "حالة 3")
تأكد_يساوي(ف("list market jumps dog radar apple apple summer"), 4, "حالة 4")
تأكد_يساوي(ف("ocean stone purple cloud orange noon window star lazy"), 6, "حالة 5")
