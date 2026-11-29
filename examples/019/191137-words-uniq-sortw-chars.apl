# مثال 191137 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191137-words-uniq-sortw-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop quick"), 5, "حالة 2")
تأكد_يساوي(ف("window summer brown bridge planet kayak"), 17, "حالة 3")
تأكد_يساوي(ف("noon forest light river purple market apple ocean"), 22, "حالة 4")
تأكد_يساوي(ف("bridge garden data window orange tent loop brown"), 23, "حالة 5")
