# مثال 980090 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980090-words-hasa-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night tent apple"), ["APPLE"], "حالة 2")
تأكد_يساوي(ف("noon banana kayak list"), ["KAYAK", "BANANA"], "حالة 3")
تأكد_يساوي(ف("radar item eye yellow the river moon"), ["RADAR"], "حالة 4")
تأكد_يساوي(ف("radar dog purple silver loop light the radar"), ["RADAR", "RADAR"], "حالة 5")
