# مثال 453848 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map len, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453848-words-hasa-len-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak"), ["5"], "حالة 2")
تأكد_يساوي(ف("planet level radar summer level market"), ["5", "6", "6"], "حالة 3")
تأكد_يساوي(ف("summer river yellow dog tree jumps summer star"), ["4"], "حالة 4")
تأكد_يساوي(ف("noon tent list purple stone summer brown river cloud"), [], "حالة 5")
