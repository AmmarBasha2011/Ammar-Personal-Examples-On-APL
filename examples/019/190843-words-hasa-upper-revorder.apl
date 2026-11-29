# مثال 190843 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190843-words-hasa-upper-revorder.apl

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
تأكد_يساوي(ف("cloud eye"), [], "حالة 2")
تأكد_يساوي(ف("garden bridge data tent jumps window"), ["DATA", "GARDEN"], "حالة 3")
تأكد_يساوي(ف("ocean night yellow winter jumps data fox"), ["DATA", "OCEAN"], "حالة 4")
تأكد_يساوي(ف("ocean star moon bridge moon code pencil"), ["STAR", "OCEAN"], "حالة 5")
