# مثال 979400 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vstart, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979400-words-vstart-sortw-revorder.apl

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
    لو w[0] في "aeiou":
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list tree ocean"), ["aceno"], "حالة 2")
تأكد_يساوي(ف("over moon banana silver loop quick"), ["eorv"], "حالة 3")
تأكد_يساوي(ف("pencil light star light tent cloud fox"), [], "حالة 4")
تأكد_يساوي(ف("pencil quick dog moon yellow star window cloud"), [], "حالة 5")
