# مثال 980084 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980084-words-hasa-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list over"), "", "حالة 2")
تأكد_يساوي(ف("dog orange stone rocket rocket kayak"), "ORANGE KAYAK", "حالة 3")
تأكد_يساوي(ف("rocket yellow window forest stone lazy moon code"), "LAZY", "حالة 4")
تأكد_يساوي(ف("rocket eye kayak data market silver cloud winter ocean"), "KAYAK DATA MARKET OCEAN", "حالة 5")
