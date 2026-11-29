# مثال 190907 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190907-words-hasa-last-initials.apl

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
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden radar"), "nr", "حالة 2")
تأكد_يساوي(ف("window lazy planet rocket ocean"), "ytn", "حالة 3")
تأكد_يساوي(ف("cloud cloud data market level pencil"), "at", "حالة 4")
تأكد_يساوي(ف("level item light pencil noon planet purple river"), "t", "حالة 5")
