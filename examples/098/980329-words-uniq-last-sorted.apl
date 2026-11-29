# مثال 980329 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980329-words-uniq-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden"), ["n"], "حالة 2")
تأكد_يساوي(ف("yellow code silver tree"), ["e", "r"], "حالة 3")
تأكد_يساوي(ف("item stone garden market moon purple winter"), ["e", "m", "n", "r", "t"], "حالة 4")
تأكد_يساوي(ف("planet jumps jumps silver ocean kayak rocket loop forest"), ["n", "r", "s", "s", "t", "t", "t"], "حالة 5")
