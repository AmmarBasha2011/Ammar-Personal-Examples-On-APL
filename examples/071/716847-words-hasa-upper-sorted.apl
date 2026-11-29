# مثال 716847 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716847-words-hasa-upper-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge apple night"), ["APPLE"], "حالة 2")
تأكد_يساوي(ف("pencil apple tree yellow light silver"), ["APPLE"], "حالة 3")
تأكد_يساوي(ف("jumps code loop radar market star star"), ["MARKET", "RADAR", "STAR", "STAR"], "حالة 4")
تأكد_يساوي(ف("night tree quick over summer dog eye eye"), [], "حالة 5")
