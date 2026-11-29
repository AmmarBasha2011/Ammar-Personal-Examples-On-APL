# مثال 979785 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979785-words-evlen-last-initials.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden lazy pencil"), "nyl", "حالة 2")
تأكد_يساوي(ف("pencil jumps lazy light orange loop"), "lyep", "حالة 3")
تأكد_يساوي(ف("bridge market eye list summer"), "ettr", "حالة 4")
تأكد_يساوي(ف("rocket banana planet brown dog winter kayak silver"), "tatrr", "حالة 5")
