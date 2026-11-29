# مثال 980707 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980707-words-nothe-sortw-join.apl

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
تأكد_يساوي(ف("loop"), "loop", "حالة 2")
تأكد_يساوي(ف("level item apple radar dog stone"), "eellv eimt aelpp aadrr dgo enost", "حالة 3")
تأكد_يساوي(ف("quick tent apple jumps yellow data"), "cikqu entt aelpp jmpsu ellowy aadt", "حالة 4")
تأكد_يساوي(ف("cloud apple kayak apple radar garden lazy rocket"), "cdlou aelpp aakky aelpp aadrr adegnr alyz cekort", "حالة 5")
