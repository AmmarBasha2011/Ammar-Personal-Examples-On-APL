# مثال 717960 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717960-words-manyv-two-initials.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown orange noon"), "on", "حالة 2")
تأكد_يساوي(ف("noon data orange yellow noon"), "ndoyn", "حالة 3")
تأكد_يساوي(ف("code silver night river code the window"), "csrcw", "حالة 4")
تأكد_يساوي(ف("rocket lazy quick summer light fox"), "rqs", "حالة 5")
