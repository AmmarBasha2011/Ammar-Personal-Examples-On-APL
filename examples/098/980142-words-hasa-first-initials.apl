# مثال 980142 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980142-words-hasa-first-initials.apl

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
تأكد_يساوي(ف("star bridge apple"), "sa", "حالة 2")
تأكد_يساوي(ف("cloud bridge summer pencil"), "", "حالة 3")
تأكد_يساوي(ف("summer market radar market planet garden brown level"), "mrmpg", "حالة 4")
تأكد_يساوي(ف("list item rocket list the tent summer data"), "d", "حالة 5")
