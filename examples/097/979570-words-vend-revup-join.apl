# مثال 979570 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vend, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979570-words-vend-revup-join.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange moon"), "EGNARO", "حالة 2")
تأكد_يساوي(ف("window bridge noon garden data"), "EGDIRB ATAD", "حالة 3")
تأكد_يساوي(ف("data garden tree radar forest apple lazy"), "ATAD EERT ELPPA", "حالة 4")
تأكد_يساوي(ف("over jumps garden orange garden kayak orange garden river"), "EGNARO EGNARO", "حالة 5")
