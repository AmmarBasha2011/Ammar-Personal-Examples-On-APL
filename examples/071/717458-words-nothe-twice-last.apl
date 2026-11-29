# مثال 717458 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717458-words-nothe-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox light"), "lightlight", "حالة 2")
تأكد_يساوي(ف("garden forest code bridge garden night"), "nightnight", "حالة 3")
تأكد_يساوي(ف("tree summer loop moon ocean loop jumps purple"), "purplepurple", "حالة 4")
تأكد_يساوي(ف("star rocket tree jumps moon yellow rocket dog"), "dogdog", "حالة 5")
