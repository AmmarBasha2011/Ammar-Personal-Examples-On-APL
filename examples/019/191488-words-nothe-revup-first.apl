# مثال 191488 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191488-words-nothe-revup-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge market moon"), "EGDIRB", "حالة 2")
تأكد_يساوي(ف("over tent planet ocean"), "REVO", "حالة 3")
تأكد_يساوي(ف("brown pencil item tree tree stone"), "NWORB", "حالة 4")
تأكد_يساوي(ف("code jumps apple data star market forest list dog"), "EDOC", "حالة 5")
