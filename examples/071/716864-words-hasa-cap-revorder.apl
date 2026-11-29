# مثال 716864 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716864-words-hasa-cap-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak"), ["Kayak"], "حالة 2")
تأكد_يساوي(ف("fox rocket eye rocket"), [], "حالة 3")
تأكد_يساوي(ف("loop stone star lazy rocket"), ["Lazy", "Star"], "حالة 4")
تأكد_يساوي(ف("ocean rocket apple stone planet tree loop light rocket"), ["Planet", "Apple", "Ocean"], "حالة 5")
