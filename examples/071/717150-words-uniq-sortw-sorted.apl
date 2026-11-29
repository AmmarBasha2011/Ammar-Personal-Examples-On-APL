# مثال 717150 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717150-words-uniq-sortw-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple"), [], "حالة 2")
تأكد_يساوي(ف("apple bridge code silver apple jumps"), ["bdegir", "cdeo", "eilrsv", "jmpsu"], "حالة 3")
تأكد_يساوي(ف("bridge stone code dog noon banana eye river"), ["bdegir", "cdeo", "dgo", "enost"], "حالة 4")
تأكد_يساوي(ف("summer banana kayak cloud orange data loop yellow"), ["aegnor", "cdlou"], "حالة 5")
