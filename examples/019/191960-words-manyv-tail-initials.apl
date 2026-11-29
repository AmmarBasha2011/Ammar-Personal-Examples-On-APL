# مثال 191960 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191960-words-manyv-tail-initials.apl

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
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data cloud code"), "alo", "حالة 2")
تأكد_يساوي(ف("brown kayak tent list"), "a", "حالة 3")
تأكد_يساوي(ف("jumps code yellow lazy silver tent rocket river"), "oeioi", "حالة 4")
تأكد_يساوي(ف("lazy garden eye planet night item ocean fox moon"), "ayltco", "حالة 5")
