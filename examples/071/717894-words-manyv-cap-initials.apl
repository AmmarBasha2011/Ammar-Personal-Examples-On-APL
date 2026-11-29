# مثال 717894 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717894-words-manyv-cap-initials.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket night quick"), "RQ", "حالة 2")
تأكد_يساوي(ف("silver ocean dog night kayak river"), "SOKR", "حالة 3")
تأكد_يساوي(ف("cloud item quick data radar light"), "CIQDR", "حالة 4")
تأكد_يساوي(ف("cloud orange quick moon garden silver market eye"), "COQMGSME", "حالة 5")
