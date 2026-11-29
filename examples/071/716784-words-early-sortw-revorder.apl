# مثال 716784 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716784-words-early-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow"), [], "حالة 2")
تأكد_يساوي(ف("rocket radar over night data forest"), ["eforst", "aadt"], "حالة 3")
تأكد_يساوي(ف("item planet item lazy over rocket"), ["alyz", "eimt", "eimt"], "حالة 4")
تأكد_يساوي(ف("orange river code code code night radar rocket tent"), ["cdeo", "cdeo", "cdeo"], "حالة 5")
