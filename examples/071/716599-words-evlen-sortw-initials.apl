# مثال 716599 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716599-words-evlen-sortw-initials.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code brown jumps"), "c", "حالة 2")
تأكد_يساوي(ف("item purple banana bridge"), "eeab", "حالة 3")
تأكد_يساوي(ف("orange dog ocean river bridge summer"), "abe", "حالة 4")
تأكد_يساوي(ف("night noon radar forest tree apple summer"), "neee", "حالة 5")
