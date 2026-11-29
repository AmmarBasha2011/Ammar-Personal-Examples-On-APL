# مثال 717057 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717057-words-uniq-rev-distinct.apl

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
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tree market"), 1, "حالة 2")
تأكد_يساوي(ف("tree garden rocket tent kayak radar"), 2, "حالة 3")
تأكد_يساوي(ف("market dog rocket jumps ocean river stone moon"), 6, "حالة 4")
تأكد_يساوي(ف("code winter silver level level jumps item river"), 5, "حالة 5")
