# مثال 716960 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716960-words-hasa-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple"), [], "حالة 2")
تأكد_يساوي(ف("list item ocean star winter"), ["aceno", "arst"], "حالة 3")
تأكد_يساوي(ف("list light stone loop rocket"), [], "حالة 4")
تأكد_يساوي(ف("river planet yellow lazy code jumps night"), ["aelnpt", "alyz"], "حالة 5")
