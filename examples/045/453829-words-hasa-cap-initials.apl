# مثال 453829 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453829-words-hasa-cap-initials.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code market tree"), "M", "حالة 2")
تأكد_يساوي(ف("stone ocean list river list market"), "OM", "حالة 3")
تأكد_يساوي(ف("winter river garden winter list market loop"), "GM", "حالة 4")
تأكد_يساوي(ف("river orange river garden brown item orange river"), "OGO", "حالة 5")
