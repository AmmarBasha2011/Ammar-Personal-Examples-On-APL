# مثال 190899 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190899-words-hasa-last-cat.apl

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
      r.أضف(w[-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow tree kayak"), "k", "حالة 2")
تأكد_يساوي(ف("market noon night item list over"), "t", "حالة 3")
تأكد_يساوي(ف("brown night window ocean market level radar quick"), "ntr", "حالة 4")
تأكد_يساوي(ف("cloud jumps ocean winter radar apple rocket"), "nre", "حالة 5")
