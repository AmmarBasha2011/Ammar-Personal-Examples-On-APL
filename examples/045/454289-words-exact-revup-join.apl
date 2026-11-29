# مثال 454289 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454289-words-exact-revup-join.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil moon"), "LICNEP", "حالة 2")
تأكد_يساوي(ف("forest jumps jumps level tent night"), "TSEROF", "حالة 3")
تأكد_يساوي(ف("forest quick yellow summer quick lazy"), "TSEROF WOLLEY REMMUS", "حالة 4")
تأكد_يساوي(ف("bridge level pencil brown noon pencil banana summer the"), "EGDIRB LICNEP LICNEP ANANAB REMMUS", "حالة 5")
