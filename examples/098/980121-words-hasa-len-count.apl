# مثال 980121 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980121-words-hasa-len-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market summer"), 1, "حالة 2")
تأكد_يساوي(ف("silver rocket radar the pencil river"), 1, "حالة 3")
تأكد_يساوي(ف("noon forest light light forest tent moon yellow"), 0, "حالة 4")
تأكد_يساوي(ف("dog level star planet summer noon level"), 2, "حالة 5")
