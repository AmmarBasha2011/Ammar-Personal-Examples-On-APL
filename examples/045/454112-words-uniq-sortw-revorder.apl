# مثال 454112 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454112-words-uniq-sortw-revorder.apl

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
تأكد_يساوي(ف("ocean"), ["aceno"], "حالة 2")
تأكد_يساوي(ف("tent ocean brown river list apple"), ["ilst", "bnorw", "aceno"], "حالة 3")
تأكد_يساوي(ف("market bridge tree over loop stone code"), ["cdeo", "enost", "eorv", "bdegir", "aekmrt"], "حالة 4")
تأكد_يساوي(ف("lazy night market loop light bridge"), ["bdegir", "ghilt", "aekmrt", "ghint", "alyz"], "حالة 5")
