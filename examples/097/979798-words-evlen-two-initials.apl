# مثال 979798 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979798-words-evlen-two-initials.apl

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
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge item item"), "bii", "حالة 2")
تأكد_يساوي(ف("radar window yellow rocket loop garden"), "wyrlg", "حالة 3")
تأكد_يساوي(ف("radar apple eye light eye quick night"), "", "حالة 4")
تأكد_يساوي(ف("market stone list apple list banana market purple"), "mllbmp", "حالة 5")
