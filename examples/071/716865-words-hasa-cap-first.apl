# مثال 716865 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716865-words-hasa-cap-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet forest loop"), "Planet", "حالة 2")
تأكد_يساوي(ف("window list market river forest ocean"), "Market", "حالة 3")
تأكد_يساوي(ف("loop night tent eye list winter forest"), "", "حالة 4")
تأكد_يساوي(ف("the item code forest brown tree ocean"), "Ocean", "حالة 5")
