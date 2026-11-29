# مثال 453062 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter vstart, map len, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453062-words-vstart-len-initials.apl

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
    لو w[0] في "aeiou":
      r.أضف(str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market"), "", "حالة 2")
تأكد_يساوي(ف("dog planet forest garden"), "", "حالة 3")
تأكد_يساوي(ف("jumps winter light river apple orange rocket star"), "56", "حالة 4")
تأكد_يساوي(ف("market kayak rocket fox apple window winter winter"), "5", "حالة 5")
