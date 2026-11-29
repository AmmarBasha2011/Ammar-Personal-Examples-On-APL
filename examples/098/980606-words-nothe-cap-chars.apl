# مثال 980606 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980606-words-nothe-cap-chars.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent rocket"), 10, "حالة 2")
تأكد_يساوي(ف("level jumps pencil window silver purple"), 34, "حالة 3")
تأكد_يساوي(ف("over garden item summer yellow fox radar forest"), 40, "حالة 4")
تأكد_يساوي(ف("level light quick window stone silver"), 32, "حالة 5")
