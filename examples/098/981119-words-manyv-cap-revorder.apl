# مثال 981119 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981119-words-manyv-cap-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent"), [], "حالة 2")
تأكد_يساوي(ف("yellow code tent market forest silver"), ["Silver", "Forest", "Market", "Code", "Yellow"], "حالة 3")
تأكد_يساوي(ف("pencil tent eye orange garden window noon"), ["Noon", "Window", "Garden", "Orange", "Eye", "Pencil"], "حالة 4")
تأكد_يساوي(ف("over radar jumps forest rocket window planet window noon"), ["Noon", "Window", "Planet", "Window", "Rocket", "Forest", "Radar", "Over"], "حالة 5")
