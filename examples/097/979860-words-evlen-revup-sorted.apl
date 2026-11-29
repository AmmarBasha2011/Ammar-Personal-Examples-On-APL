# مثال 979860 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979860-words-evlen-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level over"), ["REVO"], "حالة 2")
تأكد_يساوي(ف("list stone ocean moon window"), ["NOOM", "TSIL", "WODNIW"], "حالة 3")
تأكد_يساوي(ف("tree garden the data garden data level"), ["ATAD", "ATAD", "EERT", "NEDRAG", "NEDRAG"], "حالة 4")
تأكد_يساوي(ف("eye garden night tent river tent apple tent dog"), ["NEDRAG", "TNET", "TNET", "TNET"], "حالة 5")
