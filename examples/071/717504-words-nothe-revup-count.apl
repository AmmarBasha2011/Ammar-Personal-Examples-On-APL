# مثال 717504 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717504-words-nothe-revup-count.apl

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
      r.أضف(w[::-1].علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code bridge garden"), 3, "حالة 2")
تأكد_يساوي(ف("pencil summer moon jumps noon window"), 6, "حالة 3")
تأكد_يساوي(ف("summer code purple planet eye dog level bridge"), 8, "حالة 4")
تأكد_يساوي(ف("noon item rocket jumps over banana"), 6, "حالة 5")
