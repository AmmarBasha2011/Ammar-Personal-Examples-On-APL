# مثال 191558 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق طول الكلمة كنص، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasoo, map len, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191558-words-hasoo-len-initials.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud orange"), "", "حالة 2")
تأكد_يساوي(ف("fox kayak purple planet apple garden"), "5", "حالة 3")
تأكد_يساوي(ف("window river tree banana stone apple purple orange"), "45", "حالة 4")
تأكد_يساوي(ف("list market list banana stone list quick bridge window"), "", "حالة 5")
