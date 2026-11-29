# مثال 716882 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter hasa, map rev, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716882-words-hasa-rev-avglen.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy brown item"), 4, "حالة 2")
تأكد_يساوي(ف("forest summer star rocket night winter"), 4, "حالة 3")
تأكد_يساوي(ف("forest moon level radar yellow stone bridge garden"), 5, "حالة 4")
تأكد_يساوي(ف("market window jumps window loop window summer winter"), 6, "حالة 5")
