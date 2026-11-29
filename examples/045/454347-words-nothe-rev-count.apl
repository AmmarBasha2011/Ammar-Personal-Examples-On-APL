# مثال 454347 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454347-words-nothe-rev-count.apl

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
      r.أضف(w[::-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar rocket silver"), 3, "حالة 2")
تأكد_يساوي(ف("apple tree banana tent cloud"), 5, "حالة 3")
تأكد_يساوي(ف("dog moon planet forest bridge market cloud"), 7, "حالة 4")
تأكد_يساوي(ف("apple loop data market the over eye over radar"), 8, "حالة 5")
