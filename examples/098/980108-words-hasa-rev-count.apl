# مثال 980108 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980108-words-hasa-rev-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level window"), 0, "حالة 2")
تأكد_يساوي(ف("planet moon ocean river forest quick"), 2, "حالة 3")
تأكد_يساوي(ف("tree apple purple planet night light"), 2, "حالة 4")
تأكد_يساوي(ف("purple fox banana winter pencil summer jumps"), 1, "حالة 5")
