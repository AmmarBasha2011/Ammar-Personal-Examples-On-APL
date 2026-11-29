# مثال 191452 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191452-words-nothe-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon purple over"), "nnoo elppru eorv", "حالة 2")
تأكد_يساوي(ف("rocket list loop dog"), "cekort ilst loop dgo", "حالة 3")
تأكد_يساوي(ف("planet eye apple light moon"), "aelnpt eey aelpp ghilt mnoo", "حالة 4")
تأكد_يساوي(ف("purple pencil data ocean yellow tent over banana"), "elppru ceilnp aadt aceno ellowy entt eorv aaabnn", "حالة 5")
