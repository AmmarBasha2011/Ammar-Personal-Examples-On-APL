# مثال 191138 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191138-words-uniq-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver window"), ["eilrsv"], "حالة 2")
تأكد_يساوي(ف("lazy window star lazy winter jumps"), ["jmpsu", "einrtw", "alyz", "arst", "alyz"], "حالة 3")
تأكد_يساوي(ف("moon fox data loop tree"), ["fox"], "حالة 4")
تأكد_يساوي(ف("moon garden stone garden dog tree list item dog"), ["dgo", "eimt", "ilst", "dgo", "adegnr", "enost", "adegnr"], "حالة 5")
