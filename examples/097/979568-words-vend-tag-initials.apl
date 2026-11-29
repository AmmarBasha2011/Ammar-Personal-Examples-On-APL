# مثال 979568 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter vend, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979568-words-vend-tag-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market"), "", "حالة 2")
تأكد_يساوي(ف("summer purple window yellow ocean stone"), "ps", "حالة 3")
تأكد_يساوي(ف("window forest dog planet over cloud night bridge"), "b", "حالة 4")
تأكد_يساوي(ف("silver winter jumps kayak night market code"), "c", "حالة 5")
