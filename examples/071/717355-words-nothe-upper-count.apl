# مثال 717355 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717355-words-nothe-upper-count.apl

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
    لو w != "the":
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("moon item window"), 3, "حالة 2")
تأكد_يساوي(ف("summer data lazy item rocket"), 5, "حالة 3")
تأكد_يساوي(ف("level banana banana data yellow apple radar cloud"), 8, "حالة 4")
تأكد_يساوي(ف("river summer kayak orange radar star lazy"), 7, "حالة 5")
