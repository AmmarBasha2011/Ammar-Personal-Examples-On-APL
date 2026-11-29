# مثال 453866 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453866-words-hasa-first-initials.apl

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
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket bridge"), "", "حالة 2")
تأكد_يساوي(ف("light garden lazy star moon star"), "glss", "حالة 3")
تأكد_يساوي(ف("the bridge market code over"), "m", "حالة 4")
تأكد_يساوي(ف("orange radar level cloud level banana list code"), "orb", "حالة 5")
