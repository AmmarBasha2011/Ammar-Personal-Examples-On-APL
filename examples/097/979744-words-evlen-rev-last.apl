# مثال 979744 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979744-words-evlen-rev-last.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak list data"), "atad", "حالة 2")
تأكد_يساوي(ف("cloud night garden tent forest"), "tserof", "حالة 3")
تأكد_يساوي(ف("pencil purple fox forest light orange"), "egnaro", "حالة 4")
تأكد_يساوي(ف("moon ocean cloud loop star list apple over"), "revo", "حالة 5")
