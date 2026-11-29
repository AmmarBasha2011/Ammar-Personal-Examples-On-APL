# مثال 453775 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter early, map revup, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453775-words-early-revup-last.apl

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
    لو w[0] < "m":
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light rocket brown"), "NWORB", "حالة 2")
تأكد_يساوي(ف("bridge rocket kayak garden"), "NEDRAG", "حالة 3")
تأكد_يساوي(ف("bridge garden brown the winter orange"), "NWORB", "حالة 4")
تأكد_يساوي(ف("data silver moon purple stone night item"), "METI", "حالة 5")
