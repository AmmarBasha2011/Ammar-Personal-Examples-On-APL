# مثال 453457 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453457-words-evlen-rev-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver brown over"), "revlisrevo", "حالة 2")
تأكد_يساوي(ف("code garden brown yellow window brown"), "edocnedragwolleywodniw", "حالة 3")
تأكد_يساوي(ف("silver loop moon stone list level winter"), "revlispoolnoomtsilretniw", "حالة 4")
تأكد_يساوي(ف("ocean radar tree list ocean purple moon garden"), "eerttsilelprupnoomnedrag", "حالة 5")
