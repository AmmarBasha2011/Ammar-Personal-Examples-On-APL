# مثال 717397 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717397-words-nothe-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river night star"), 3, "حالة 2")
تأكد_يساوي(ف("list item window night"), 4, "حالة 3")
تأكد_يساوي(ف("yellow tree item noon radar stone jumps over"), 8, "حالة 4")
تأكد_يساوي(ف("tent apple planet eye the summer silver night light"), 8, "حالة 5")
