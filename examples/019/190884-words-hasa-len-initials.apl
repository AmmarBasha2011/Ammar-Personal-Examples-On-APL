# مثال 190884 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map len, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190884-words-hasa-len-initials.apl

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
      r.أضف(str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple dog noon"), "5", "حالة 2")
تأكد_يساوي(ف("the code item window silver kayak"), "5", "حالة 3")
تأكد_يساوي(ف("brown garden banana garden tree stone banana"), "6666", "حالة 4")
تأكد_يساوي(ف("loop quick silver winter kayak kayak orange dog over"), "556", "حالة 5")
