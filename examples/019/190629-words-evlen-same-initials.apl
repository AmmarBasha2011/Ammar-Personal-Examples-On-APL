# مثال 190629 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190629-words-evlen-same-initials.apl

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
      r.أضف(w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star kayak planet"), "sp", "حالة 2")
تأكد_يساوي(ف("list ocean ocean quick code noon"), "lcn", "حالة 3")
تأكد_يساوي(ف("quick light eye cloud yellow forest garden"), "yfg", "حالة 4")
تأكد_يساوي(ف("tree silver summer yellow summer rocket code list code"), "tssysrclc", "حالة 5")
