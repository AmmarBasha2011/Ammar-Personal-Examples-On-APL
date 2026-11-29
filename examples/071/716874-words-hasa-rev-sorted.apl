# مثال 716874 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716874-words-hasa-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter list"), [], "حالة 2")
تأكد_يساوي(ف("ocean market jumps tent quick"), ["naeco", "tekram"], "حالة 3")
تأكد_يساوي(ف("star orange loop jumps bridge"), ["egnaro", "rats"], "حالة 4")
تأكد_يساوي(ف("garden radar over noon ocean data level night"), ["atad", "naeco", "nedrag", "radar"], "حالة 5")
