# مثال 454993 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454993-words-manyv-same-initials.apl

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
      r.أضف(w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level ocean"), "lo", "حالة 2")
تأكد_يساوي(ف("jumps jumps quick planet tree the"), "qpt", "حالة 3")
تأكد_يساوي(ف("tent tree quick river level"), "tqrl", "حالة 4")
تأكد_يساوي(ف("forest fox light radar summer fox brown kayak apple"), "frska", "حالة 5")
