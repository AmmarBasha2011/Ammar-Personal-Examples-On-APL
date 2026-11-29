# مثال 979353 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter vstart, map len, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979353-words-vstart-len-initials.apl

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
تأكد_يساوي(ف("orange kayak cloud"), "6", "حالة 2")
تأكد_يساوي(ف("summer brown stone item bridge tent"), "4", "حالة 3")
تأكد_يساوي(ف("winter noon loop star apple forest item night"), "54", "حالة 4")
تأكد_يساوي(ف("the code radar fox forest pencil ocean yellow noon"), "5", "حالة 5")
