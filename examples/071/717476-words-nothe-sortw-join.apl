# مثال 717476 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717476-words-nothe-sortw-join.apl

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
تأكد_يساوي(ف("kayak ocean"), "aakky aceno", "حالة 2")
تأكد_يساوي(ف("lazy garden noon garden"), "alyz adegnr nnoo adegnr", "حالة 3")
تأكد_يساوي(ف("tent brown dog night apple dog night orange"), "entt bnorw dgo ghint aelpp dgo ghint aegnor", "حالة 4")
تأكد_يساوي(ف("loop rocket garden orange purple star"), "loop cekort adegnr aegnor elppru arst", "حالة 5")
