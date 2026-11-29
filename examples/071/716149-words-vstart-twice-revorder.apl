# مثال 716149 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vstart, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716149-words-vstart-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent fox"), [], "حالة 2")
تأكد_يساوي(ف("window radar star yellow"), [], "حالة 3")
تأكد_يساوي(ف("star stone loop moon river moon orange"), ["orangeorange"], "حالة 4")
تأكد_يساوي(ف("cloud over dog apple over jumps loop light forest"), ["overover", "appleapple", "overover"], "حالة 5")
