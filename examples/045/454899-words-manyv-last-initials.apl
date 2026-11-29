# مثال 454899 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter manyv, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454899-words-manyv-last-initials.apl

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
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden tent yellow"), "nw", "حالة 2")
تأكد_يساوي(ف("the eye purple item purple"), "eeme", "حالة 3")
تأكد_يساوي(ف("loop summer yellow noon code silver banana"), "prwnera", "حالة 4")
تأكد_يساوي(ف("ocean window pencil tent pencil kayak loop eye radar"), "nwllkper", "حالة 5")
