# مثال 716692 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716692-words-early-rev-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox tent"), ["xof"], "حالة 2")
تأكد_يساوي(ف("data yellow eye fox"), ["xof", "eye", "atad"], "حالة 3")
تأكد_يساوي(ف("star cloud item loop quick garden market river"), ["nedrag", "pool", "meti", "duolc"], "حالة 4")
تأكد_يساوي(ف("pencil rocket night ocean star purple eye brown"), ["nworb", "eye"], "حالة 5")
