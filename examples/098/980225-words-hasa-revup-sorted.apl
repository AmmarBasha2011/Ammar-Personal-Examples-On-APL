# مثال 980225 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980225-words-hasa-revup-sorted.apl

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
    لو "a" في w:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown garden"), ["NEDRAG"], "حالة 2")
تأكد_يساوي(ف("list data dog kayak orange"), ["ATAD", "EGNARO", "KAYAK"], "حالة 3")
تأكد_يساوي(ف("the rocket dog level market purple pencil item"), ["TEKRAM"], "حالة 4")
تأكد_يساوي(ف("stone the item the level night quick"), [], "حالة 5")
