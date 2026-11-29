# مثال 717947 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter manyv, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717947-words-manyv-last-initials.apl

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
تأكد_يساوي(ف("star moon apple"), "ne", "حالة 2")
تأكد_يساوي(ف("tent summer rocket apple garden item"), "rtenm", "حالة 3")
تأكد_يساوي(ف("market data garden moon star stone window window"), "tanneww", "حالة 4")
تأكد_يساوي(ف("over moon silver planet item market"), "rnrtmt", "حالة 5")
