# مثال 980943 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980943-words-late-rev-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over lazy ocean"), ["naeco", "revo"], "حالة 2")
تأكد_يساوي(ف("purple data night pencil code"), ["licnep", "thgin", "elprup"], "حالة 3")
تأكد_يساوي(ف("level eye fox lazy stone"), ["enots"], "حالة 4")
تأكد_يساوي(ف("cloud the lazy stone level orange"), ["egnaro", "enots", "eht"], "حالة 5")
