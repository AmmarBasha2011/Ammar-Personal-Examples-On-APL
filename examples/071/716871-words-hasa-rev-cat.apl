# مثال 716871 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716871-words-hasa-rev-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge bridge light"), "", "حالة 2")
تأكد_يساوي(ف("star kayak moon banana noon"), "ratskayakananab", "حالة 3")
تأكد_يساوي(ف("yellow silver pencil noon quick winter"), "", "حالة 4")
تأكد_يساوي(ف("eye data list moon orange item river lazy"), "atadegnaroyzal", "حالة 5")
