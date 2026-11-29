# مثال 980231 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980231-words-hasa-revup-initials.apl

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
    لو "a" في w:
      r.أضف(w[::-1].علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps the night"), "", "حالة 2")
تأكد_يساوي(ف("yellow item bridge window code"), "", "حالة 3")
تأكد_يساوي(ف("forest banana item item jumps kayak brown the"), "AK", "حالة 4")
تأكد_يساوي(ف("tent stone pencil star star radar apple yellow star"), "RRRER", "حالة 5")
