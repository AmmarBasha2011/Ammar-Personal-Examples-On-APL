# مثال 717182 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717182-words-uniq-revup-last.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud cloud jumps"), "SPMUJ", "حالة 2")
تأكد_يساوي(ف("summer tent tree river brown"), "NWORB", "حالة 3")
تأكد_يساوي(ف("radar summer stone the code item list"), "TSIL", "حالة 4")
تأكد_يساوي(ف("loop market garden stone winter rocket tent kayak"), "TEKCOR", "حالة 5")
