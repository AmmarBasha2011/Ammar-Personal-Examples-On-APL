# مثال 189982 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189982-words-short-rev-join.apl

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
    لو طول(w) < 5:
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple market star"), "rats", "حالة 2")
تأكد_يساوي(ف("list loop silver star"), "tsil pool rats", "حالة 3")
تأكد_يساوي(ف("yellow code apple over market"), "edoc revo", "حالة 4")
تأكد_يساوي(ف("silver noon tree rocket river forest garden"), "noon eert", "حالة 5")
