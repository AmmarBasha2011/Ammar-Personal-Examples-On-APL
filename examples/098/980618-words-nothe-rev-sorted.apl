# مثال 980618 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980618-words-nothe-rev-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana fox pencil"), ["ananab", "licnep", "xof"], "حالة 2")
تأكد_يساوي(ف("pencil cloud kayak code"), ["duolc", "edoc", "kayak", "licnep"], "حالة 3")
تأكد_يساوي(ف("rocket stone data the apple brown winter"), ["atad", "elppa", "enots", "nworb", "retniw", "tekcor"], "حالة 4")
تأكد_يساوي(ف("planet fox stone purple item planet"), ["elprup", "enots", "meti", "tenalp", "tenalp", "xof"], "حالة 5")
