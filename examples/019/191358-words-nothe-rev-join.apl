# مثال 191358 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191358-words-nothe-rev-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet"), "tenalp", "حالة 2")
تأكد_يساوي(ف("kayak orange stone stone river yellow"), "kayak egnaro enots enots revir wolley", "حالة 3")
تأكد_يساوي(ف("code bridge tree bridge kayak lazy"), "edoc egdirb eert egdirb kayak yzal", "حالة 4")
تأكد_يساوي(ف("market banana banana kayak loop noon river purple"), "tekram ananab ananab kayak pool noon revir elprup", "حالة 5")
