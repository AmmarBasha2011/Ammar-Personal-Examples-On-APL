# مثال 980125 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasa, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980125-words-hasa-len-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent"), 0, "حالة 2")
تأكد_يساوي(ف("planet bridge pencil planet lazy radar"), 3, "حالة 3")
تأكد_يساوي(ف("yellow market apple star garden window the planet"), 3, "حالة 4")
تأكد_يساوي(ف("kayak apple radar river level silver loop fox dog"), 1, "حالة 5")
