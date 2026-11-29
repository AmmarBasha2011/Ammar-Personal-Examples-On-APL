# مثال 716844 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716844-words-hasa-upper-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item"), "", "حالة 2")
تأكد_يساوي(ف("market item lazy lazy noon dog"), "MARKETLAZYLAZY", "حالة 3")
تأكد_يساوي(ف("forest ocean kayak lazy ocean window planet tree"), "OCEANKAYAKLAZYOCEANPLANET", "حالة 4")
تأكد_يساوي(ف("summer stone winter purple cloud winter noon silver summer"), "", "حالة 5")
