# مثال 717153 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717153-words-uniq-sortw-revorder.apl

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
تأكد_يساوي(ف("list"), ["ilst"], "حالة 2")
تأكد_يساوي(ف("planet silver summer code"), ["cdeo", "eilrsv", "aelnpt"], "حالة 3")
تأكد_يساوي(ف("level stone window radar river dog market night"), ["ghint", "aekmrt", "dgo", "enost"], "حالة 4")
تأكد_يساوي(ف("orange night brown radar moon code banana star fox"), ["fox", "arst", "cdeo", "bnorw", "ghint", "aegnor"], "حالة 5")
