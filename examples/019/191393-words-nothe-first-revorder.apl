# مثال 191393 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191393-words-nothe-first-revorder.apl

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
    لو w != "the":
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick jumps level"), ["l", "j", "q"], "حالة 2")
تأكد_يساوي(ف("code ocean moon planet data moon"), ["m", "d", "p", "m", "o", "c"], "حالة 3")
تأكد_يساوي(ف("fox star bridge planet eye apple silver list"), ["l", "s", "a", "e", "p", "b", "s", "f"], "حالة 4")
تأكد_يساوي(ف("rocket apple market yellow market list lazy brown noon"), ["n", "b", "l", "l", "m", "y", "m", "a", "r"], "حالة 5")
