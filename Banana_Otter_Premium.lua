if not game:IsLoaded() then
    game.Loaded:Wait()
end

-- Logo (dùng chung cho Blox Fruits và Steal An Egg)
local LogoAsset = nil
local LogoLabels = {}
local LogoBytes = nil
local LogoFile = "banana_otter_logo_v102.png"
local LOGO_B64 = [==[
iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAt40lEQVR42u29aZicV3Uu+q699/fVV0OP6kEtWYNlW7It2djIxsQG
JIFtDLaBxG4dSIhxgMeQ4ZyQ5J4bn5Mnt9UZCDnkBghcO5xwCIcEHNQMARtwDLYkG4MnWdZozZbUaqnVU3V1Td+w9173x/6qum1I
DrYlD+DSo0djd1Xttdf0vu9aRXgJHhv7++X6oSEDAHzvhzofeOjo2yfL9WvHZuqXtuVVV+DLr/R/6id/PDAAMTgIi1+iB53Jb84A
kXsOe+8fXrto/4nR362F8fuq9WRxPYoxU9c4f1EeS+b7pq3VW3L1x7eP/LIZQZyxw2cQASyEsJ/uv+j3H9x5aPvw2MwfHx4tLx6Z
qtmZujbWJnZkdNx4piK7CvJSANiwsp9+mTxAnbGbT+CTX35/fui7u/73qamZm8ZKIbRh7flSKiVEGNahKEIYWm3iGFkRXQXgns27
x36pDCDOUNjByOdvy3393t3fPTI6fdNUTSeep9j3PRUnmkYmp2E4QS4joZSksWIEE+urAGDthi3mNQO8iMf6/n5BBH54z+G/q1Ti
NUwi9jzPiw3TyWIZh8emkVgLEBAZwBKJqYpBpa5X8TffNo8IzAx6zQAv4DEwADE0NGTu/e83nj1eKn3oyFRZjxQr3v4TY9g7Mo7J
Sg1SEogI5bpBbCwMQMWqtfV60pEUJ1cBwNDQmctNv9AGGBwEA6BScWb8vscOPH5g5JQaKU6bapRASULGE2BmJIYRaaCeAKFmFOvG
RpFGtW4vA4Du3Wte84AXmgIGAFp/x5bKwu62d/V1FnZ15DzlSRhPpskBgLGMxDIqEaOaECJLNDwZYaYWXQkA43u28GsGeKFeANiB
AYg7thwd7WnLXtfZmj3ckVdSSlilBDxPwjJDW0aYGNQjg7oBHRiLUarFb+Dv3JBbPwTD+OXIA2ck1g4Owvb3Q37qgeMj81vzN7Tm
g8l8RlHGI5tRAoEvwczQFggTi9iwODaleXQqOSsZP3YRb1qjDnzvXJ83rVHMA+I1A7yAx9AQzJo1UP/jh0ef9qX3vvacz4Ei9hQ4
m1HwJIHBSCwQG2Cios2JqRihFW+ldVv08ncejGjdFk00aF1j1y9/EaujM/6GblsN739uRfJf1vXdHsXJX41XIgOG1IYxU9cwhpHx
CILZXnSWJ267off44usXfik4t7cO1sfjKrZnOr+1fbbD7pfAkCUCv2aAn/M5BtZA/tmDpH9v7fwflqr1t03XjBGCZD0yqNQ1pCBk
PEaiLW6+vIBfv74DQW8W2XNage48YPG4Ye+LsvPcrxJ9dqZhCKIh81oI+nma47WwzEzzO1p+T0FOASwSY5nSa2yYESZAqIHHj0S8
+eFp/fC/Htc//v/2mGPf3g8UK5fLvLnTjj+9nSeu/xgf+4Ms0ZBhBr3ac8RLFlMH1kANboH+61uW3vP4UxPXz0QwRJDVUEMbCxAh
7xNaAoGMD1y5Ko83XZyBxxZKkO1d2cqdl8yTyGeAKu+Gl/tzmnfP1wCAN61RWLvFvBrD0hk3ADMIm9dIWrdFc339J5686+n/6/Y/
30taeoKZYQEYw2gNCJetzGD1RRmcv7yA+X0eggxBZH2w9MHM8DqzlplZBkLCV7CJuE9w7nbq+c4291wDopG0XzNAwwCb1ihat0Xz
1Dv+Com+/XMfe8Ju2qMFs4WSQBwTlp+t8KvXt+KSiwJkA8AYQGvAWgLYQBBB5nwgCCBb8mBBlo1h2aqkjSkC5CdFz1V/TjQYN57v
NQMA2LRpjVq3bouOn7n6t70luGPnvxzTn/vMiIyVIjDBaIt3vLWAd93QinyBUK8z2AIEBhEBDV6GAVhHMAhfQbbmgXwOzNYQrBTz
MkBVPAKb+wjNv3sHb+yX6H9xlZIreQfoTHvUmSNkNvbLdeu2aJ741TfKVvFZjMyYejGUhoiyHmA146or8njf+zvheYxajSGIICRB
SAESAAkCiECCQJ4AlAAbA12cgR2fAsWxhJBsJrUG6TcClR/r0bd/hNYPGYeqvvAETQQmGrQ8AMEb++WrygDMIPRfyMy35Yyuf0nE
oYwPT6K9wJTPEgQIHa2Ed9/QDhMbMAiecuSlEACJn/ErMYgYEAJMAiaMYSamgVKZiI0ytcRwEuWlH/29OfG2fzy1q79ANGhd3/B8
bz4wsf+6Vp54zwU0CEvrh8zAAATz6T+vM+QB/YJo0Oqx438mW8yK+sGTOqknMsgKtLcQrGGse0sr5i/ykCQMoah52CAGCQBSgIRw
t58oZZdF0yOgJJgEdLkOO1ECxYm0ltiUIiOC6NauztEHw6fXrSAaMrxpjXo+rx0A2irhBoyN7zJPvvnuZM+11wwOwhKdfq5anInQ
QzRko6mbLla+/n39zCmjK3VpQcgGEm0FiXntAm98YwE2MRCC0IzUBLio0zh0AYYAEwFCNlzBGYEAdnECVhuYYhmohUREUk/FWkhz
qdemH0yG37aW1m3RP48RHJU6ZJg/78HQjahGQnB4g4rK9+ntV32fD731Ytd7nL7ceaZyAMu49nGYUCVjZUBIIingeUDWM7jowgA9
CxR0Yt2lhsM+SSA9YHccBAshMCcnuDBExOm/u6/j9GqaUhW2VIUQpEwlMYKTHuHF/6ZHrv51WrdF/x/DEQ+4g93zrVXE9XNMzFbX
jUkqYSJb+DpT1p8hAuM0Ekbi9Mb+fknrh0w81b9GBrg+fmbcWGOlO0CXYLNZwsqLsiC2QANzJoC5kfxotjij1CXS4yYS6V+7ish5
inC/pu7D9RBcqYIY0tSMRRh50qt/JRleez3RkPkPE+rmzQIATBS+VQZMDFgQCaEE2RIMK++v0zD1Sg1BFzIASF27HeEM9EwNkBIM
d6uJgJ5uDwvOysBq2yRo0Ag5z/Jsci+PRTPkuPif5gXhMjZR488MIguSBA4ToFaDECw4sRZRwsImX+DSe+Zh99C/zzlv3mIBwFp9
LYwBwMQMIwueslr+tbfq/nt5o7tkjYSdorQvvNo6rbF//ZCJijddqnTpcXv4OMXlSFgiMBOEIDAD9Qho7808K4SAGwmWZ10BcDmA
Z5m0xismZpc2mOe4j3WGti6Y2yiG15Z1/YJlLTs9pave33qLt/zRzwLy2LUezCPv69LDRw4ojtoTQ9rLe0pH8kF1xdXrgD3UQGLn
GmLu1798HpB6pdLJ7wqKZVKPrUV6q9NkSURo7/TQyLrsAnh6wo3DT/MBEQgWRBZgO/vvbNOvblRGnDZs7rmYAFKEuG5QGS6BNANE
EmVtBccf4amrFwND9qdvrat+dGn6jSpH7dpCS0XCxCiqlrZbXEPmPJw3QtL6IcP7r+tOdv7KndG2K299oX2HOD2xv1E93NYF1jfZ
kSKsgSQpnu1ngmA5Paz0rGejATdvPcGRNc4eaQ6wPPvfOE3cDQMiNWCaJ9gy/JYMasUQ1eEipBRkDFtRoLyeCf/A3dTnKPA2p4Kw
qL4GEgCEEbmMgPQ/Siu/d5S5X2JoDxGBaT1Msuuam2156gml9EdFZD7Nu67tBAaft6TmNHnAGpfYSsVrhYra42LNuKzoqhyQTcOL
SZ+Rm0/PDBhjYW0alNiR9tbC/TQWnB4yN4znvunczA1mSn3A/V4FPjJtOZSGp5GUQpCQ0lYsk8AH+OSv9gBDlgfmvP+1WwzzgCBj
rkFNG1XwMkkov6Aue3AjP7Haw+YxovVDho99qNM89aZ/ULo0JLRenEyaSGVtm4nDjxKBsXmNfBkM0MMAYE38HlRrzMbwbERJYz1b
MHMaSVxgF4rgBwKZvIKf9+DlJbwcwc9L+DkJP6/gFzx4GQGpXOK1lsGGYa2ddQcQSMjUsVwwthbIzsvBWmB6/xiImdiwkXl0mGjq
I0RgrF0jGh4snEspCIrQHUgdib3e5Ys/xk+s9nDZVk3rtuhkz1uusRO7HxMy+bCuxkYnbAF4SMhyHN3GIzfkXLn783sBnZ7wA2b+
jVYzOrFfjJ3srU9UmcHUOGhODwYMZAsevLYACBmVUoLpokZxKkGpZBCFFsRpRSQEgkCivdNDa7tEazsh3yohfACGoRPrgLtm8URo
OMhsVwVMHiwiKtbRe2kfMj1tFpLJxBiRhUUXoGeo2nSgxvsYf1cLIropqphHgvPv2QsAz/BAsHjHA38pbPKH0BpJxJocomLBRAIs
RXcWOsrf5F30b998PojsaRDn9gtgyCRlvM6TpjeeqXMaxNMYz7DM8AMfUUXjqYencXjE4MAzEWZmgHpNAvCQDbLIeAGIBJR0P4kN
tNaQMkIhbxEUCMvOlTh/VYD5C314OQsbWWjT8ASRHjw3w1y23Ud9oo5oqopMZyC0Fka1Z84y4cR6Rfii65C36EYFQ93fKQP4UhMX
2vO2S+zOB/5BqGS1LsUaEJaIfOULICMEWMLEmLJ1ekTl/H0MENautcAWvEQGcMnLM/XLwRHYGAOwYua0/mcEgcLwMzV8//tF/GR7
goRz6O3uwYKeDixZFKCjNUAuUNCxhhAE5SsXsrQFeR7iWKNaqaFSrmHbY3U89nAFLW2M11+Rweor8gjahSMR4NKMTgiA+3PQ6sPL
KoTTEVrCBCLwgCRhxPZ3mAe+BAz+VDmKrasVVt9ggKmCibb/QMpwnpk2rPJKwZNACBiWB8nKB6zv36uWnfMwtfz92GxcGfy5y9EX
b4DNjVeerEKtBtYMSALYgiSD4OGh+4v4/v0VlOMOnHfefKxY0oV8oNDocaWSSBIDJQmer5xmSFv4gQflefCVQD4j0Te/HYaB6WIN
J0aL+PY3p3Dffcex7Lw8uloVCllg2QofC5Z6MK6lgswoZDt8ROUYup5ASSFtVViZlav1oQfWeufigbl9gfOErQnzVgH0V0mIbcjl
r+Y4mbKGnhR+7gF0qE3y7HOeIvps5N78D5CWtfx8e4HTYIBG95gsEVEMEMgahvQUotDiX791Eo/uUDjn7Atw1Vm98JWEMRZxpKE8
BamkS6IMqIyPjO8hCqP03xR0omESA89X0BZIogSFfAbnn9eHpUu7cWR4Cjt3lJHzBTKKsGtbjHf+KmPpSg9JCEACmZYMknIMExl4
eYY1xsLzhAjxnwE8gKGfnd6IhmztwK0fzPrTF6iFHdtowT+OPxd6cb8besFI6WnphJmZzKm375Anj66qT0ZWZZRIYotvD41j+8FW
XLTqAvR05BFFiSPgmWEtIxNkZvWiiYaf8QC2sNpAZjIgYiRRAqkkiAhRGIHZGRcgCCHgKYVyLcLYeBHjUzOIQ4uliyL85m0Z18AJ
AVM3qByfQX5BAdnuPIxhplwGUJkkobZVwaLvHvh5+GQegMDaNQLjPfxiGbfTUobOlltbFZI4i8RC+gozRcY/f2UC+4934a1vWo3u
9iyiKAERQUkBQQJSCAhBju8VAsrzXC1oGcKTEML1ByI9/CROABD8jA8ppTOiMQjjBBlfYclZ3Vi2ZD5a27LYd0Dj6GEJL+/DJAZC
ATKQsNo6aAMgTrQRLeR7qN8yF4j76UMfEA1VHg3C0rotusG4veyc8GwJyjI5/JanvfGT5z35o4p98CEtqrYDl158HjwlEMUaJASE
cB5rtIMTlCdTRDPlfKV7OVKmAl5tIAiw2gAEd/Mtg1MsyFoGW1dlAQRPCRhrsXX7IfTMq+DX+vPoXkBINBBNhSAC8gtb0wKNrGwP
hIm9gzK5dBWWfzZOS9eXVNryojyAKMXKSBqhzQxXDXZuA+D1YM0VKyCYkSQaggApJIRwLJdUElKKpgUJgJQEISWE8hwTYAESjpAR
SkF6XhP/aYQkwIUyMEMQQxsDqRQue/1ydLQvxabvW+x5UkMpH14+k6IaDgYhZmGr2sqcOBct+3/F/W3/Sy7yevFPuBECsKBaZSSp
M8ZLHq84byHCxMKAQCQhpNeEkKlxgCLtXtNDFZ4HEhJNaI0IQkiQdF8npYRKDSGUS9DK85DJBgiyAZSnoJSroIgZnfO6kW1dih8/
5GHT9ysAKWTbcg5TSilO1sbCZ9gkvvFZeNBL+HjxVVD3GmLeQtiZGa6ULBb1dXFneyvK9RieLxw+QwIsXLsp0sOUSsAa17r62Syk
ktCJhgSgtQEEp/IUBSEllJ8BSemGjh1I5MKPNS4/MAPWhTajDbRlKC+LoGU+vnffIQwPT+E3PtjtSmSbMm8ggVoMTswa10C99AOC
p2VMlQi8744jj3d6C7Hmzatw+EQNyvdcb5T2+Q6pJDAxlO+jo2c+kjgGSYWgUACMgU5iGMsoT45DxyGE9CCVQr6lBUE26263cGNO
tXoI1gbGaIBqIAgYYQBtwNKD0RpxouEJiVw+j80Pn0JP7wTe+f4emFnIgxAxQLwCozf2EN196oXi+i+LAZhBGzZsscy7/PC7n76W
QHhq9ySF2sVz6XKmM0CaZLO5PNp7F6Klo9vBaEI26QAQYHSCIJfH9NgorDUgIuzYN4zNj+9DaaaOzo5WLF86H29786XItecQVipg
krBcBScxLAPSkWhIEo1s4GPVeX04OV7GTx6r4rr3GAgvxabAZCLNst0rJDZcAeBUA1p5dXjAhgHasGElHfrCx7/W26beMzzJtq6F
9AIPgID0fBhrEYcRAINMLofeJeciKLTChWKR4v6pEo4ZQirk2jqRyRcwPTaKz3zxe/jag3txxcUXIkkK+NaTu5DHLjy09RA+9lvv
QE93BywTdKKhoxAAoBMNZgu2DKMNctksLl65FM8cPojiBDBvkYCNuUHyG/hGefX6SgAPvtR5QLyY20+Dgxb3PRrsP3Ry3amStcWZ
kMgPkGubh3l9C5DJ5ZEvtKKrpwv59ja0dfUhU2iDZReDGwgpUrKdCbDMMIbR3tGFf928B19+cC+yuU6ct+IC5Nvb0OK1IMgVcM9T
z+DzX70PbCxIKlgGoiiB0RYgAT8IUGgtoNBagDaMhd1tWNQzDyeP1tM3YB1wZDVgLazhC/AyPNSLifsbN/ZLevv/W9356Xf/W9aT
67UITGFel4zCGN/97k/wo637MVGu48qLl+E/3XAVuvoWIEyc2JaNS5oNarcpwAJBehLjE1P41g8ehUcKiYnwhaFvAAA8QdDGAZH7
j41heqaKQiELay2yLS2w2qIeaUyUaqjVQ4RhgkLWw/yuNkiVwYmRClaxAKABZjATIWGwxfKUmLGvmiTcEGesWHlubeTYFHLtbQzh
4W+++G1864nDWDqvF+96x/X4yje/h/u3H8OXP/l76OvrRhxrWJ3Aap0SK4D0PFdGkoAXBBgeHsXY5AwUMXRSgycdeybAaMl4KNVj
dHe2Yn5fLxgM3/fw5Lbd2LlzPyw7PqG1kEc2m0GLn4WXzyMotGFi7ASgzVwempAwiGQfMxMRvToMkL5Yw7ypULr3e9fNGB8tHe3y
X+7+Ee5+4jA6gnbUtcWjO/YgE2Sx9+Qp/PO3tuBPfv+9qFaq8IRANpeDtRae5yExBiZluZI4xsL5XbjsgiW4d9thdAceDOCgagJq
tRiL2wP84YfejUJbC6IohpfJoNDeiavWXIkMJygUcgiCAJaBWq2OJI6gTYTpqRBJzUAGKbXJTIgNWMQ9mHh3AUD5payEXrgHDK0X
PDDAeOr+JaXxid5KxUAWEmzbcxQkBBIToliaxqkd4/AIEEJg98HjiMM6lBTQBnjykadQnJhCsVzDW9ddgQWL+pAkBswOiv7L229F
7z98Cz96ch88NggTjWwuize9bhl+5zffiRUrlqJaD0Ek4GUy6OvpxK7dhzAxNuGwJEsIMh4WLuxFT08nRk9NY/liAc8jmAbJTwAS
C86gA1J3AihjQ5Plf+UZoHE7muKkDd8M8wcnSOsylBRoz2dB1iLIMCwrSBIALGqJxjVXXgTfz0BID9u37cFn7rgLLBXmd7Xjbeuu
SLVBFlIStLHomd+Nj//Jh3ByfBpTk1OIE435PfPQ19MBAqNejxz1ANeY+b6P7u425AIfURghjDXq9RBhLcHwM4cxv7OIa97eAh3H
gFJO8iKIjCZWWZtBpdwL4ChW9hP+HYz6dD/ohSVgwt4vfHTZgWNj88kX1xaEHSj0LraLly8Xj/x4O35nw/9CpZYg60sXWgyw/h2X
4b//wW/ANIh5Y7FnzyFs2fQIbr31JvQu6EUYJ/CDDOI4grUWbAwgCJ7nQaVQho4TxLEGW+OEFo6GdzC1lPB9hdJ0BWMnxxxkrXyc
HD6MPU8+gHfdkMElq3MIIwMV+GnxRbAg63Xnhdb567xlm//tpZzA/Lk9YGBgQGwYHORtf/f+i6cmyx94ctdBNVUxp5jshecunY+e
9k6E9Tpef8m5+F9/8WF8f9NWTE6X0dHegjVXvR5XXHY+LAiUAmZeIcCFK5biqYcewSMPPYrVl18MSIXx8UmctXQhWtpbwSyaOSFO
ZSjUkKdDgq1NyXgLay2MtYjCEKXJSdSrdUhP4dTRw9i/42H8yhskLrwoj3rdKbKttq7yAhwUKwAjZOGlLkOftwfcc/v1HY8/tc8M
3ntwBgC2/9Pv/Fddi/9Hy/wlJpfJSJ0kyPo+pFJIGFCeBxYC1WoIEKCUwvHDRzFTLGHkyDCCbID2jjbk81lMTE5DG+CSK1cj31KA
NeY52h+b6n4cF5Cy/rDGwFoDk8So1WqYGp1AtVrHgQP7cer4Prz9mizesrYN1jr9kRAEVtJ154JABOMvKkhDuferhQ995aWcM3te
OYABok98t3hq00DhdZds/WixVL78zju/R2+95orqm5dl8kkYg5gQxho2cYR6aGJHsshZ5DOT8SAIuGLtlejq7kzhZ4tzhIDnZZAk
ieMAMKsBbUjOmDkVaLkXZHQCozWM0YjqMcrTVUyMnsThfduQ9afx/vd14qJLcwjrBoAT8jLDcdcNZgDkOHxB8qX2gOeXhBngDQPi
6/c88sGpmZo9Mnzy9r9/dHj8zq/95dXlo2PZYqRByhNgR6q4AQs4BBIO3zfGomfRWehbuhgmMajWwpSsASAUjA7TJ7NNF3WCrllj
WGvS22xhEo1EG0S1CioTxzCybxsCNYG3vklh1esXItcC1KsmDVuOwCFBLr+4KQ9YGMAwoKR+RRvA1caDDODvGsm4/2aWdmb6Sy09
7X86WawnxBZEadf0XIqJLQQAkxjoOAGRgPQzs0gcGMwmjfWiiaSycUlXG+Mg7HR6Jo5ilKfGMH3iIOLJ/WjNTuGSlcCS89uRbfOR
JAb1uk31ohYgCSJu6kzZGDA5yBxxAibjrL+255WPhm7s75e7LxziDRhg7O4erC891bOgr/Mj4xNlxJq1ZUNCCAEiIiEaDpTCDY2S
djaUNG65tTa97ak411owW1jLMJYRRyFqpUmUxoZRnTwC355AT5fGgsuz6OzrQCavYK1FFJmUi5gz7JH6FMHCGvc9m91wBKhsUH7F
J+F/NzcAPHHvX92SCPkXRGKRtkCsLYw2c/5fI47PHggzu9vZ0I42vCGdCTOJRhRWUZ8+ifL4MVSKJyB5Ah3tCRaenUXPghyyLQpC
EYxm5yEOXGoaXaQGsNxg2oAkjGFNWsIa5nxnnrxzl15O3d9/4rna/1c8ISPgtPFE/+3Lj372d79LGe+9EOq9Fnx5EASelFKQlJBC
pjJOd+hamyYQJ6WAICCKDaIwRFidRlgZB4djkPoUAjWDvnaN9vN8dPS0ItuagZAErR3kbCI7e50a+3pBIJ6lIBvBkEmk6msGW8uC
mcLIxl5h3qQDuS7kV5UHNG/4xo2S1q9v3pyv/t4l75vXUv9qYjOssh2UybVCyAAJWgCVReBnIJUCwCgWSyhOnkLen0RWTqEQVNDW
lqCtU6K100cmpyCUI/LZWhjNqcSE0vNO1RLNiRoni2ywcc4PGr7KiCqR0ygZYk9Y4mz2VPs1v3Ye0SdfUizotJMPvLFf/gTwr1w/
VAeA/Z/rfbo8HZ5fi2BJktCWMFWW2H6QUYly6JjXi1qthjg8gRuvy+GC5RkEWQk/42QrTALGuEO3ZnY6ci5YQ81Rpdl39NzBjzn3
H74vUJsOEYcMbWADYYSW/tbudw9fZtkS4VVCST4XHcXQepHGzjrzP7bjoV03PrzpB6q1MMqdBYb0AekTlniEJUsM7rr7FEaGnab1
gx/ow2VXFhCVE7B1xEwcG4DSWQ+kquc5M2SUNrHNsSZBKSzx7OENmsM5SCkwfMxg/84alLA4e5lvvZwQ5TIfZrZO5bEe5lVlADec
TQaA4cN/tgKj5VtLX//hb0yfqiza9KMqFi8TWHclUWJcnDYG6Or2cfnrWrBzb4yWFg/Lzs4hKhuYxKZhhd28VxrSU1q/iQjyXEPQ
nLAz16mb/50hJMGywP33R9i9g9CRn4euPGOEQuTPiZHU60/wxn65G7slsOfVY4BGxcBH/3oBJqYHyjuf+c1KMcoeOjyOPYfHjVUZ
MTYVUtAqISINkJOjKI9wzrIAu/YmyOcJQdbdUqGUi+duZimV/PNPl5KUsoqNk55tJdIp+9lJHIeXCtxzd4STwy1YvLATgi3aWn2s
urCPJE1ipjxTTb3XvCLBuP/w8PcMvNccOfapmRMz8/cdnMR0NdH1SMtEs1SeQL0uUY8FsjkPxjKEAaQSKLRa5LOEhX0+ggwjStLI
nc4MoTmuNyfiNy4+UzqIkXpEahSkqw9SyR4sA5nAww9/EGNkuAVn9cxzfbYlTFUMdu4tit7uAi88a+Hf8I9WvwH5jgGiwSNu4nGQ
z3QyFi/28PUTf/z/8Imxuw5sH5m/Y9+EnomZheepxDAZa5H1gGKJMV0W8AMJIQWU7yqaQo7QWiB0dSs42Whj3pebU6jcTLqN1JhO
UKYVzazi7tm9BcihC55POHaU8fSuAL3d8wAiJImF8nzkWwoIDdHxsZB27j4VFIcnb9FTY0/wY390G9GgmwceOLM76cSLu/l/9mE5
Ux3c9sRRPVqMrYZUlkFaW2QCH5lMJh22FqjXBZRHc9bQOO2QUoTuXtXsgBvrCRjc5IuZZw8V4PSmz8b9xtqC5uGL2cRgmfH0bkZL
vg1KShf+pESQy0JI5V4fEUIjsPPAtN771PF5dmrm8/zE7f/EJ7+cp8FBeyaNIF5ItUPrhwzzl3tmnjn5yae2HrWVRAgDIbSxsOxu
npQS2VwGnpLIZnxEMUN5wp2vIEhPIIwsWloIC8/KIEnDTzqQCnpWyKfZabxGU0ViNuxgTuPV8BxmSAmUS4TxcYlMRsFTyqGxgQ/l
pYMhJGBZQBuGgVBTdeLHt43q6cOj77f7n/ohz3y+iwYH7cAZMsLz/6abNzjI9rGn310rVtsnSrFNDIS27uC1cdWLMQYZ3+OML60x
1viZxuHLpgzdU4TVq1sQ5FxnCnLzAW6s0i3goGbgT1Mx0XMp0tnOQLiqNIkclC0FY3yCUS4rBBmXfzzPRyYTwOq0c05njpkkLCRA
gjSk2nWgmJw6MvHG6S07vsG8y9+AufMQL2sI2gwAmDo2enZxsmy0kJxYt/lQG7A1bHVstBAwvi9ISiGsSaSQ1Jx6d1tPBHwF9J3l
w2jrpOuN9TOYBeO4OVVPzZ8M4SqgdJdcIwkzCNVKgih0eyMsAzPTBtVygkRbCLhpTQiC9L10tlhASAUplZumYYJmAQjl7RsuJeWJ
8lum7r7zv9DgoN28YY182augze78kVi5E14gGQm0toaIIKWUSgjyJAltNIrFclKuRXsQ2H19Z/k36zgURIBgcmhkYiF9OafvpJ/R
p3OzEaAGfTJnRwcTNzdpJZFBpRSjrTNwuD8R6hWNcpkQhjFacoED46Rbz9UUhM1itQAJaGuh2UIpJcZKsS3o8i3MGz8FWm9edgOs
G9yiBwYgjk+Lrx8/Vrw28LxbpXBA2sR0Ja7U430tgfd4tR7eT1R74mNf27Gf+YbfxKGT/TMHK0YqJQlAHFoIJaB8x8/ONcAsFpBW
P3OYsdlZuNk9QmCAJKFaMbAW8PwUCWXC/PmAkjUcPDqOagScc/YCqIwPozWY3c4OgnVrFWazD0hKaGtErZ6QNbYXe5/J0RnQDNGL
+DoGgDtvWf0GIbxzdZTUhk+c2vWJLccPPitGP/2uFp0tHRClyd7aRN2mZQfq5Ri5Nh9+q5o1AM++s9ka386W/zyn0mnwCHCS9bBu
MXK4gpb2DLp7fVh2MnbfIzy2pYjNP4owUxc4b0kvuroXIJtvR5ALAGthjG2MqIoUx0gXsxgTZBSRlHvf9Ee/djHRenu69UIvtBHj
ZkVE9BiAx+ZKVr52883ykt8qq+XvvDcyueQ/qzbqDU9pQ+Qmh40BpO92QbC1zUqGgWZ4adxvfhbq1gS/HWVJ7joazRg5XEa1rNGz
IOdKUuuygrGMCy7OIp6pQxuLan0YkyeHWao8yWBBNVvoC3u6Wuf5nocw1kis0ZQuBiGhOJcNvHJkvkC03pwJnuBFZ/WN/f1y99gY
rezp4d0XDvHgIJh5gIBBxsR7+2w8sVuYWmv92ATZmIlB0LGFFwj4KXtFc0oablaV6QKHdD8QM80inDybH5gEhvfNYHIsQr7Fw7IL
WiBl03Hc2CsL7H9iEqdGI0hPQYCtUiROTNhbdm1d+L1zV/deYy1ubm9veWdvV1tWCPdaamGCqZnaP8/PVX5rM9bawcFBPt0ecEa0
8A0sxRy/9u9Fq/lIcmjc2HJdGkvN8OHnlGu4muXM7EtqrlrhZpxpxvRmVSQIJIGRgxVMnAxhAXTPD7BwSZBOyTsyhgRQmdY49vQM
pksW2jB70lChJVe+4qY159Dyoebw9cdvvPTchYvnXW1A5woTV0+Nzzz4x9/Ydv9zw+4rEo6ePfwBAQxaLv3aeTYs32rHq9ZWQ8Fo
rC1zc8CuALZNCIEtgyDmrCJroPhurMnxiY4jRron7uQzFYyP1CCkmzXu6Mo0tQBIdw+xBSZGqqhUNJRbeWPznhB9yzq20Iqvj28a
gBrf08/oB9avHzoI4OBPNZ5zt3+80g0A7CEiWHOy+geiYDL6RFWDoQAHCxARSEkXYxuH30QybbPmoYYMo9H9CMxKSkAojtYxdrwK
Id2Cp3nzfOQLEkbrtHKygCBMj4WYOBkBIEhy9OWC89pp8RsW3QXeh7Vr14AGhwyG3OegrcWaZm80vqeHU5j9VUJJuvXPliu39dnK
4b2olVvM6DTSUA6p4PY/C5lSiLZZ2TiJm53DZnFzd7cr2BmQCnEtwcx4HdWygTZArabBDCxb0YJsXsGmRrIWKE/HGDlYRa2cuHdq
rM1nBS1/0+ITLW9+8/lEd1T5ZRjOPi1o6M9+uNtj6qPvFy2y1ZYqhq0hIQHlS+zdWcPkqQhSziVU5q7NlXMI9ZS8h1vCR0KhXopR
PFFHveq0Qcoj+IHCvK4M8nnZDD1h1WBitIZTI3WEdQshJKQkGG3s8pUd1LKk+06iOyq8aY18uT/04TQbYIthZkJUvhn1OpPRJDMC
liUeuLeIhzeVUK24HdFuTf2chXtzNl81+RcJCAUkoUHxRAVTxyuIQgNjAcuEJAZ8RWjv8GGt25RYHAsxMVpDtWxQn0lclUUWRLDd
85REW34Ui1fcwfzyzAWfMQM4WQoYxVsWwVOvqx6epLBmRLnE+MZdY/jJIzVQ4KHvrAx0bNNud85ibm6wKIBQbp+cjixKJ2oYe6aM
0mSExAJaWxhjYbQTV2V8iTg0GD9Rx+hIiNJ0Am2BelkjqrkYZhlQxGbJeR2Um9/1fxPdWcSQ+9DRl9sA6nQmXwBACy6lXaXMxs8d
MZOhkkIwKmWgpgmLz80i26UQlZJ0T6sFuzEhpw2F617jSoLqVB31coI4ZliQu/XWwM6hIZUS0NpiuqiRmLQ6lYBJGFElcawaE6RC
0jff8+oy/7XW8x/8p8beT7wCHqfNAJs3DBEAzDx88O2Vncd5clrydJx2txLQbHHgcIhVhxOctdjtBdKRBQmn1YzrFnElQn0mQlRL
nBSFCFYImMTCGG4An7DNTbwC9ciABEP5AkkClCtAddoiDiVyAZAvCNvVqbwQ3qOZI/gwD7BA/yvnI9NPexka7ps6vPWAod0nDTpb
HflCVkBKwjPPxPjMp0ewfHkW69a2YskiifKYu+lJ3Wk1reXmwg5rGcYYWMMwcyrxxlZFEMPzCMWyxJEDPo6OKEyXCASDjNIIvMQu
7E3E6wv+Ix0t3Tf2fnBrZWAAYvAV9GlLp293dGPY/el3Ff733zyx64GnphdP12EjY0VHQSHnC4SJQWwYU9MJzl/m4b99uB31qm4m
4dkdQG7AzklGLSwz2M6uQFZKIBNITJcl9hzycWTYgzUBWnIZZAOFwFew1nIcx6hVS+UdR46fc9fWysTGfsj1Q3hFffjbafMAIvDG
fki64DvlrX++/COP7p35xnBRB0qCT0zGRAR4yn0OgBUCvV0KSawRanaDdsyNNmDOwTuBlnWLrlhIiCBDqEeE7TsU9h3KQMoWnDW/
Da05r9lBENxHFoADs7C9q7B+zXnvvWvr3Z9Dfz8wNPRKOv/TjgVRCiXQ7dctO7jt8MjZdQ2rhBRE7NaVCUaiGR+4Po/XryBEMTcK
IEvUWFfMDLYsJcECUvmCsjmFKLE8WfTokafymC5lcHZfG3rmFaA8iThxCjq39sw6dQozZ6DxxpVdte6lCy+hdZ86xAMDbsXCL2IO
2LixX6B/o/3xJ9avveicZWeH1rdPD58U1TCCTJVuXspIdbUJmMjAxO6WE1iA3fZbIQHPl24JhxUolsToIztCW65mF5TKndaXGXHp
+Z3IZxVMKoHP+J4D92y6Y4gIVscEeKZUt/nM+NQdRHTt0Mo94hcyBAFA9+4xovXExaHfvmZsrIiFXR22o7VVnJgoolSpoBpHiJIE
7VmLU2MJ4rqFNoSMR8hl1QmjOYoTLseJPSkEHymHZncY05PHR1t3D357FH9647IHFnTmLs0XMrpQCBQsww88VxE1aEslUoibQVJC
CJaHTlRMR2vmmuTu29arGz6/8aXU/79kBuCBAUGDg4Z/8vtL7WTtQ4Ev2LKVShAW98xD1NmJWFvU4hi+TPD40zVUarHJ+kKGSfiF
X795wcdKJ3J2/acerf808FiEEIRzz+58j2Xxg7MWdC6vlqtWCCGElG6Jk3ayRzeAkQJ8SrmFTpbo6Ikyk5R/wbzpO8C66KVezHTm
PWDlHgdBJvSJ6WKtO7FsetpzslSNUaol6TAGIfB9GOvBz2a5zTfC87zq+V0L//Lt//Xb1VljQmxOu/TxPeD+Idj1N7H4wN/98NgX
//Daq0t1fXdrS+HiJEksCSms1k5k1YDyyO0UZWa4EQAjTk4nZl5Hcl7hnq++J3Mj/mXTgNsZ/QthgObijpOf7Jl8cPeNOw6WDJTP
LXky9dgg66cVjgYsW6SCBXhSCE8wrbrALzJAGwZAg4OwNOjagGc9yRDMQP+F/gf/9r7hO3/7ms92nbPg8xbCWJMoIWX6yYc2pRKa
o6wspPuYJmOEPjZaFaVa/G4A//JKyQGnNyGRR6WZZMZAyFzgqzCy0mqWge/JXODLrK9kxlPS96RQQgglRZkYd159+9DMBrjD/4++
/doLuy0zaMminpZcoCRZ63uuwiK2ltKBQGr8kCSEL4QIMr70fJXRkFSu8ZMAML6y5xXRjJ2+RiyF1E7ddds5B4/NvGGqEvWOnJzq
qtSSvGYpY62N1lxJDKaY7ISn5Amh/EODX9ty5Hk2e7zlb2/ri5P6nySJXkmCupi5la3NMFi62QFoZhvC2hmApqSSI4Jorw/+8dv+
dOiBV1IV9P8DwVY7hPkUz3sAAAAASUVORK5CYII=
]==]

local function decodeLogoBytes()
    if LogoBytes then return LogoBytes end
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local lookup = {}
    for i = 1, #alphabet do
        lookup[alphabet:sub(i, i)] = i - 1
    end
    local data = LOGO_B64:gsub("%s", "")
    local out, buf, bufLen = {}, 0, 0
    for i = 1, #data do
        local v = lookup[data:sub(i, i)]
        if v then
            buf = buf * 64 + v
            bufLen = bufLen + 6
            if bufLen >= 8 then
                bufLen = bufLen - 8
                local p = 2 ^ bufLen
                out[#out + 1] = string.char(math.floor(buf / p))
                buf = buf % p
            end
        end
    end
    LogoBytes = table.concat(out)
    return LogoBytes
end

local function tryLoadLogo()
    local ok, asset = pcall(function()
        local getAsset = getcustomasset or getsynasset or (getgenv and getgenv().getcustomasset)
        if not (writefile and getAsset) then return nil end
        if not (isfile and isfile(LogoFile)) then writefile(LogoFile, decodeLogoBytes()) end
        local a = getAsset(LogoFile)
        if type(a) ~= "string" or a == "" then return nil end
        local probe = Instance.new("ImageLabel")
        probe.Image = a
        task.spawn(function() -- một số executor treo ở đây nên không chờ
            pcall(function() game:GetService("ContentProvider"):PreloadAsync({ probe }) end)
            probe:Destroy()
        end)
        return a
    end)
    if ok and asset then
        LogoAsset = asset
        for _, label in ipairs(LogoLabels) do
            if label and label.Parent then
                label.Image = asset
                local fb = label:FindFirstChild("BO_LogoFallback")
                if fb then fb:Destroy() end
            end
        end
        return true
    end
    return false
end

local function bindLogo(label)
    if LogoAsset then
        label.Image = LogoAsset
    else
        local fb = Instance.new("TextLabel")
        fb.Name = "BO_LogoFallback"
        fb.Size = UDim2.new(1, 0, 1, 0)
        fb.BackgroundTransparency = 1
        fb.Text = "BO"
        fb.TextColor3 = Color3.fromRGB(255, 205, 40)
        fb.Font = Enum.Font.GothamBlack
        fb.TextScaled = true
        fb.Parent = label
        table.insert(LogoLabels, label)
    end
end

task.spawn(function()
    local tries = 0
    while not LogoAsset do
        if tryLoadLogo() then break end
        tries = tries + 1
        task.wait(tries < 10 and 0.5 or 3)
    end
end)


-- ═══════════ BANANA OTTER · UI KIT (dùng chung cho mọi hub) ═══════════
-- Một bảng màu, một bộ thành phần, một hộp xác nhận. Hub nào cũng gọi từ đây để giao diện đồng nhất.
local BO = {}

-- icon tab: emoji màu, chung một khung vuông căn giữa nên thẳng hàng
function BO.drawIcon(btn, name)
    local icons = {
        Farm = "⚔️", SeaEvent = "🌊", Event = "🎁", Combat = "🥊", Hunt = "🎯", Teleport = "🧭",
        Fruit = "🍎", ESP = "👁️", Shop = "🛒", Items = "🎒", Race = "🧬", Raid = "🏰",
        Settings = "⚙️", Auto = "⚡", Eggs = "🥚", Filter = "🔎", Noel = "🎄",
    }
    local icon = Instance.new("TextLabel")
    icon.Name = "Icon"
    icon.AnchorPoint = Vector2.new(0.5, 0.5)
    icon.Position = UDim2.new(0, -14, 0.5, 0) -- tâm icon cách mép nút 14px
    icon.Size = UDim2.fromOffset(18, 18)
    icon.BackgroundTransparency = 1
    icon.Text = icons[name] or "•"
    icon.TextSize = 14
    icon.Font = Enum.Font.SourceSans
    icon.TextXAlignment = Enum.TextXAlignment.Center
    icon.TextYAlignment = Enum.TextYAlignment.Center
    icon.Parent = btn
end
do
    local TS = game:GetService("TweenService")
    local UIS = game:GetService("UserInputService")

    local C = {
        Bg = Color3.fromRGB(14, 18, 26),
        Panel = Color3.fromRGB(19, 23, 32),
        Row = Color3.fromRGB(27, 31, 42),
        RowHover = Color3.fromRGB(39, 44, 58),
        Field = Color3.fromRGB(36, 41, 54),
        Line = Color3.fromRGB(52, 58, 74),
        Text = Color3.fromRGB(242, 243, 247),
        Sub = Color3.fromRGB(165, 171, 185),
        Accent = Color3.fromRGB(255, 198, 45),
        AccentDim = Color3.fromRGB(150, 120, 45),
        OnAccent = Color3.fromRGB(24, 20, 8),
        Danger = Color3.fromRGB(236, 92, 82),
        DangerDim = Color3.fromRGB(120, 55, 55),
    }
    BO.C = C

    local function corner(o, r)
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, r)
        c.Parent = o
        return c
    end
    local function stroke(o, col, th)
        local s = Instance.new("UIStroke")
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Color = col
        s.Thickness = th or 1
        s.Parent = o
        return s
    end
    local function tw(o, t, props)
        pcall(function()
            TS:Create(o, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
        end)
    end
    BO.corner, BO.stroke, BO.tween = corner, stroke, tw

    function BO.label(parent, text, size, font, color, xalign)
        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.BorderSizePixel = 0
        l.Text = text or ""
        l.TextSize = size or 12
        l.Font = font or Enum.Font.Gotham
        l.TextColor3 = color or C.Text
        l.TextXAlignment = xalign or Enum.TextXAlignment.Left
        l.Parent = parent
        return l
    end

    -- Hàng nền đặc, viền mảnh, sáng nhẹ khi rê chuột
    function BO.row(parent, h, clickable)
        local row = Instance.new(clickable and "TextButton" or "Frame")
        row.Size = UDim2.new(1, -4, 0, h or 36)
        row.BackgroundColor3 = C.Row
        row.BackgroundTransparency = 0.15
        row.BorderSizePixel = 0
        if clickable then
            row.Text = ""
            row.AutoButtonColor = false
        end
        row.Parent = parent
        corner(row, 10)
        local st = stroke(row, C.Line, 1)
        if clickable then
            row.MouseEnter:Connect(function() tw(row, 0.1, { BackgroundColor3 = C.RowHover }) end)
            row.MouseLeave:Connect(function() tw(row, 0.1, { BackgroundColor3 = C.Row }) end)
        end
        return row, st
    end

    -- Ô vuông bo góc: tắt = chỉ có khung, bật = tô vàng
    function BO.checkBox(parent, x)
        local box = Instance.new("Frame")
        box.AnchorPoint = Vector2.new(1, 0.5)
        box.Position = UDim2.new(1, x, 0.5, 0)
        box.Size = UDim2.new(0, 20, 0, 20)
        box.BackgroundTransparency = 1
        box.BorderSizePixel = 0
        box.Parent = parent
        corner(box, 6)
        stroke(box, Color3.fromRGB(255, 205, 40), 2)
        local fill = Instance.new("Frame")
        fill.AnchorPoint = Vector2.new(0.5, 0.5)
        fill.Position = UDim2.new(0.5, 0, 0.5, 0)
        fill.Size = UDim2.new(1, -6, 1, -6)
        fill.BackgroundColor3 = Color3.fromRGB(255, 205, 40)
        fill.BorderSizePixel = 0
        fill.Parent = box
        corner(fill, 4)
        local function paint(on)
            fill.Visible = on and true or false
        end
        paint(false)
        return paint
    end

    function BO.switch(row, on)
        local paint = BO.checkBox(row, -10)
        paint(on)
        return paint
    end

    -- Ô vuông cho nút dạng TextButton có padding (chữ canh trái, ô nằm bên phải)
    function BO.jobMark(b)
        b.TextXAlignment = Enum.TextXAlignment.Left
        local pad = b:FindFirstChildOfClass("UIPadding")
        if pad then pad.PaddingRight = UDim.new(0, 40) end
        return BO.checkBox(b, 30)
    end

    -- Ô giá trị bên phải (dùng cho hàng đổi giá trị)
    function BO.chip(row)
        local chip = BO.label(row, "", 11, Enum.Font.GothamSemibold, C.Accent, Enum.TextXAlignment.Center)
        chip.AnchorPoint = Vector2.new(1, 0.5)
        chip.Position = UDim2.new(1, -8, 0.5, 0)
        chip.Size = UDim2.new(0, 0, 0, 22)
        chip.AutomaticSize = Enum.AutomaticSize.X
        chip.BackgroundTransparency = 0
        chip.BackgroundColor3 = C.Field
        corner(chip, 5)
        local pad = Instance.new("UIPadding")
        pad.PaddingLeft = UDim.new(0, 9)
        pad.PaddingRight = UDim.new(0, 9)
        pad.Parent = chip
        return chip
    end

    -- Nút bấm: accent (viền vàng) · danger (đỏ) · ghost (trung tính)
    function BO.button(parent, text, variant, h)
        variant = variant or "accent"
        local fg, edge, fill, fgHover = C.Accent, C.AccentDim, C.Accent, C.OnAccent
        if variant == "danger" then
            fg, edge, fill, fgHover = C.Danger, C.DangerDim, C.Danger, Color3.fromRGB(255, 255, 255)
        elseif variant == "ghost" then
            fg, edge, fill, fgHover = C.Text, C.Line, C.RowHover, C.Text
        end
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -4, 0, h or 34)
        btn.BackgroundColor3 = C.Row
        btn.BackgroundTransparency = 0.15
        btn.BorderSizePixel = 0
        btn.AutoButtonColor = false
        btn.Text = text or ""
        btn.TextColor3 = fg
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 12
        btn.Parent = parent
        corner(btn, 6)
        local st = stroke(btn, edge, 1)
        local solid = variant ~= "ghost"
        btn.MouseEnter:Connect(function()
            tw(btn, 0.12, { BackgroundColor3 = fill, TextColor3 = fgHover })
            tw(st, 0.12, { Color = solid and fill or C.Sub })
        end)
        btn.MouseLeave:Connect(function()
            tw(btn, 0.12, { BackgroundColor3 = C.Row, TextColor3 = fg })
            tw(st, 0.12, { Color = edge })
        end)
        btn.MouseButton1Down:Connect(function() tw(btn, 0.06, { BackgroundTransparency = 0.35 }) end)
        btn.MouseButton1Up:Connect(function() tw(btn, 0.1, { BackgroundTransparency = 0.15 }) end)
        return btn
    end

    -- Nút danh sách (mục xổ xuống, mục chọn): nền đặc, tự giãn cao khi chữ dài
    function BO.listButton(b)
        b.Size = UDim2.new(1, -4, 0, 34)
        b.AutomaticSize = Enum.AutomaticSize.Y
        b.BackgroundColor3 = C.Row
        b.BackgroundTransparency = 0.15
        b.BorderSizePixel = 0
        b.AutoButtonColor = false
        b.TextColor3 = C.Text
        b.Font = Enum.Font.GothamMedium
        b.TextSize = 12
        b.TextWrapped = true
        corner(b, 10)
        stroke(b, C.Line, 1)
        local pad = Instance.new("UIPadding")
        pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 8), UDim.new(0, 8)
        pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 12), UDim.new(0, 12)
        pad.Parent = b
        b.MouseEnter:Connect(function() tw(b, 0.1, { BackgroundColor3 = C.RowHover }) end)
        b.MouseLeave:Connect(function() tw(b, 0.1, { BackgroundColor3 = C.Row }) end)
        return b
    end

    -- Tiêu đề nhóm: chữ nhỏ vàng + đường kẻ mảnh
    function BO.section(parent, text)
        local f = Instance.new("Frame")
        f.Name = "BO_Section"
        f.Size = UDim2.new(1, -4, 0, 32)
        f.BackgroundTransparency = 1
        f.BorderSizePixel = 0
        f.Parent = parent
        local lbl = BO.label(f, text or "", 12, Enum.Font.GothamBold, C.Text, Enum.TextXAlignment.Center)
        lbl.Size = UDim2.new(1, 0, 0, 24)
        local bar = Instance.new("Frame") -- gạch vàng dưới tiêu đề
        bar.Size = UDim2.new(1, -24, 0, 2)
        bar.Position = UDim2.new(0, 12, 1, -5)
        bar.BackgroundColor3 = Color3.fromRGB(255, 205, 40)
        bar.BorderSizePixel = 0
        bar.Parent = f
        corner(bar, 1)
        local fade = Instance.new("UIGradient")
        fade.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.85),
            NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 0.85) })
        fade.Parent = bar
        return f, lbl
    end

    -- Nút điều khiển cửa sổ (thu nhỏ / đóng), vẽ bằng khung để nét sắc
    local function control(parent, kind, fromRight)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0, 26, 0, 26)
        b.AnchorPoint = Vector2.new(1, 0.5)
        b.Position = UDim2.new(1, -fromRight, 0.5, 0)
        b.BackgroundColor3 = C.Row
        b.AutoButtonColor = false
        b.Text = ""
        b.BorderSizePixel = 0
        b.Parent = parent
        corner(b, 6)
        local st = stroke(b, C.Line, 1)
        local bars = {}
        local function bar(rot, w)
            local f = Instance.new("Frame")
            f.AnchorPoint = Vector2.new(0.5, 0.5)
            f.Position = UDim2.new(0.5, 0, 0.5, 0)
            f.Size = UDim2.new(0, w, 0, 2)
            f.Rotation = rot
            f.BackgroundColor3 = C.Text
            f.BorderSizePixel = 0
            f.Parent = b
            corner(f, 1)
            bars[#bars + 1] = f
        end
        if kind == "min" then bar(0, 10) else bar(45, 12) bar(-45, 12) end
        local hoverBg = kind == "min" and C.RowHover or C.Danger
        b.MouseEnter:Connect(function()
            tw(b, 0.1, { BackgroundColor3 = hoverBg })
            tw(st, 0.1, { Color = kind == "min" and C.Sub or C.Danger })
            for _, f in ipairs(bars) do tw(f, 0.1, { BackgroundColor3 = kind == "min" and C.Text or Color3.fromRGB(255, 255, 255) }) end
        end)
        b.MouseLeave:Connect(function()
            tw(b, 0.1, { BackgroundColor3 = C.Row })
            tw(st, 0.1, { Color = C.Line })
            for _, f in ipairs(bars) do tw(f, 0.1, { BackgroundColor3 = C.Text }) end
        end)
        return b
    end

    -- Thanh đầu cửa sổ: logo ở góc trái, tên thương hiệu, huy hiệu PREMIUM, nút thu nhỏ / đóng
    function BO.header(Main, o)
        o = o or {}
        local h, r = o.height or 44, o.radius or 8
        local bar = Instance.new("Frame")
        bar.Name = "Header"
        bar.Size = UDim2.new(1, 0, 0, h)
        bar.BackgroundColor3 = C.Panel
        bar.BackgroundTransparency = 1
        bar.BorderSizePixel = 0
        bar.Active = true
        bar.Parent = Main
        corner(bar, r)
        local fill = Instance.new("Frame")
        fill.Size = UDim2.new(1, 0, 0, r)
        fill.Position = UDim2.new(0, 0, 1, -r)
        fill.BackgroundColor3 = C.Panel
        fill.BackgroundTransparency = 1
        fill.BorderSizePixel = 0
        fill.Parent = bar
        local rule = Instance.new("Frame")
        rule.Size = UDim2.new(1, 0, 0, 1)
        rule.Position = UDim2.new(0, 0, 1, -1)
        rule.BackgroundColor3 = C.Line
        rule.BorderSizePixel = 0
        rule.Parent = bar

        local plate = Instance.new("Frame")
        plate.Size = UDim2.new(0, 30, 0, 30)
        plate.Position = UDim2.new(0, 12, 0.5, -14)
        plate.BackgroundTransparency = 1
        plate.BorderSizePixel = 0
        plate.Parent = bar
        corner(plate, 8)
        local img = Instance.new("ImageLabel")
        img.AnchorPoint = Vector2.new(0.5, 0.5)
        img.Position = UDim2.new(0.5, 0, 0.5, 0)
        img.Size = UDim2.new(1, -4, 1, -4)
        img.BackgroundTransparency = 1
        img.ScaleType = Enum.ScaleType.Fit
        img.Parent = plate
        bindLogo(img)

        local row = Instance.new("Frame")
        row.BackgroundTransparency = 1
        row.Size = UDim2.new(1, -150, 0, 18)
        row.Position = UDim2.new(0, 52, 0, 7)
        row.Parent = bar
        local lay = Instance.new("UIListLayout")
        lay.FillDirection = Enum.FillDirection.Horizontal
        lay.VerticalAlignment = Enum.VerticalAlignment.Center
        lay.SortOrder = Enum.SortOrder.LayoutOrder
        lay.Padding = UDim.new(0, 7)
        lay.Parent = row
        local title = BO.label(row, o.title or "BANANA OTTER", 14, Enum.Font.GothamBold, C.Text)
        title.AutomaticSize = Enum.AutomaticSize.X
        title.Size = UDim2.new(0, 0, 1, 0)
        title.LayoutOrder = 1
        local badge = BO.label(row, o.badge or "PREMIUM", 9, Enum.Font.GothamBold, C.OnAccent, Enum.TextXAlignment.Center)
        badge.BackgroundTransparency = 0
        badge.BackgroundColor3 = C.Accent
        badge.AutomaticSize = Enum.AutomaticSize.X
        badge.Size = UDim2.new(0, 0, 0, 14)
        badge.LayoutOrder = 2
        corner(badge, 4)
        local bp = Instance.new("UIPadding")
        bp.PaddingLeft, bp.PaddingRight = UDim.new(0, 6), UDim.new(0, 6)
        bp.Parent = badge

        local sub = BO.label(bar, o.sub or "", 10, Enum.Font.Gotham, C.Sub)
        sub.Size = UDim2.new(1, -150, 0, 14)
        sub.Position = UDim2.new(0, 52, 0, 25)
        sub.TextTruncate = Enum.TextTruncate.AtEnd

        local minB = control(bar, "min", 42)
        local closeB = control(bar, "close", 10)
        return { bar = bar, title = title, sub = sub, min = minB, close = closeB }
    end

    -- Hộp xác nhận hiện ngay trong cửa sổ (không đóng ngay khi bấm X)
    function BO.confirm(host, o)
        if not host or host:FindFirstChild("BO_Confirm") then return end
        o = o or {}
        local danger = o.danger ~= false
        local tone = danger and C.Danger or C.Accent
        local shade = Instance.new("TextButton")
        shade.Name = "BO_Confirm"
        shade.Size = UDim2.new(1, 0, 1, 0)
        shade.BackgroundColor3 = Color3.new(0, 0, 0)
        shade.BackgroundTransparency = 1
        shade.BorderSizePixel = 0
        shade.AutoButtonColor = false
        shade.Text = ""
        shade.ZIndex = 500
        shade.Parent = host
        corner(shade, o.radius or 8)

        local card = Instance.new("TextButton") -- TextButton để bấm trong thẻ không làm đóng hộp
        card.Text = ""
        card.AutoButtonColor = false
        card.AnchorPoint = Vector2.new(0.5, 0.5)
        card.Position = UDim2.new(0.5, 0, 0.5, 10)
        card.Size = UDim2.new(0, 280, 0, 188)
        card.BackgroundColor3 = C.Bg
        card.BorderSizePixel = 0
        card.Parent = shade
        corner(card, 16)

        local logo = Instance.new("ImageLabel")
        logo.AnchorPoint = Vector2.new(0.5, 0)
        logo.Position = UDim2.new(0.5, 0, 0, 12)
        logo.Size = UDim2.new(0, 40, 0, 40)
        logo.BackgroundTransparency = 1
        logo.ScaleType = Enum.ScaleType.Fit
        logo.Parent = card
        pcall(bindLogo, logo)

        local ttl = BO.label(card, o.title or "", 15, Enum.Font.GothamBold, C.Text, Enum.TextXAlignment.Center)
        ttl.Size = UDim2.new(1, -28, 0, 20)
        ttl.Position = UDim2.new(0, 14, 0, 56)
        ttl.TextTruncate = Enum.TextTruncate.AtEnd
        local body = BO.label(card, o.body or "", 11, Enum.Font.Gotham, C.Sub, Enum.TextXAlignment.Center)
        body.Size = UDim2.new(1, -28, 0, 48)
        body.Position = UDim2.new(0, 14, 0, 80)
        body.TextWrapped = true
        body.TextYAlignment = Enum.TextYAlignment.Top

        local conn
        local closing = false
        local function close(after)
            if closing then return end
            closing = true
            if conn then conn:Disconnect() end
            tw(shade, 0.12, { BackgroundTransparency = 1 })
            tw(card, 0.12, { Position = UDim2.new(0.5, 0, 0.5, 10) })
            task.delay(0.14, function()
                pcall(function() shade:Destroy() end)
                if after then after() end
            end)
        end
        local noBtn = BO.button(card, o.no or "Cancel", "ghost", 34)
        noBtn.Size = UDim2.new(0, 120, 0, 34)
        noBtn.Position = UDim2.new(0, 14, 1, -48)
        local yesBtn = BO.button(card, o.yes or "OK", danger and "danger" or "accent", 34)
        yesBtn.Size = UDim2.new(0, 120, 0, 34)
        yesBtn.Position = UDim2.new(1, -134, 1, -48)
        for _, x in ipairs({ noBtn, yesBtn }) do
            local c = x:FindFirstChildOfClass("UICorner")
            if c then c.CornerRadius = UDim.new(0, 17) end
        end
        noBtn.MouseButton1Click:Connect(function() close() end)
        yesBtn.MouseButton1Click:Connect(function() close(o.onYes) end)
        shade.MouseButton1Click:Connect(function() close() end)
        pcall(function()
            conn = UIS.InputBegan:Connect(function(input)
                if input.KeyCode == Enum.KeyCode.Escape then close() end
            end)
        end)
        tw(shade, 0.16, { BackgroundTransparency = 0.45 })
        tw(card, 0.18, { Position = UDim2.new(0.5, 0, 0.5, 0) })
    end

    -- Thẻ thông báo: nền tối, vạch màu bên trái, logo, thanh thời gian
    function BO.toastCard(wrap, title, body, col, h)
        h = h or 46
        local card = Instance.new("Frame")
        card.Size = UDim2.new(1, 0, 0, h)
        card.Position = UDim2.new(0, 340, 0, 0)
        card.BackgroundColor3 = C.Panel
        card.BackgroundTransparency = 0.2
        card.BorderSizePixel = 0
        card.Active = true
        card.Parent = wrap
        corner(card, 8)
        local plate = Instance.new("Frame")
        plate.Size = UDim2.new(0, 24, 0, 24)
        plate.Position = UDim2.new(0, 8, 0.5, -12)
        plate.BackgroundTransparency = 1
        plate.BorderSizePixel = 0
        plate.Parent = card
        local img = Instance.new("ImageLabel")
        img.AnchorPoint = Vector2.new(0.5, 0.5)
        img.Position = UDim2.new(0.5, 0, 0.5, 0)
        img.Size = UDim2.new(1, 0, 1, 0)
        img.BackgroundTransparency = 1
        img.ScaleType = Enum.ScaleType.Fit
        img.Parent = plate
        pcall(bindLogo, img)

        local titleLbl = BO.label(card, title, 11, Enum.Font.GothamBold, C.Accent)
        titleLbl.Size = UDim2.new(1, -46, 0, 13)
        titleLbl.Position = UDim2.new(0, 38, 0, 6)
        titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
        local bodyLbl = BO.label(card, body, 10, Enum.Font.GothamMedium, C.Text)
        bodyLbl.Size = UDim2.new(1, -46, 0, h - 26)
        bodyLbl.Position = UDim2.new(0, 38, 0, 21)
        bodyLbl.TextWrapped = true
        bodyLbl.TextYAlignment = Enum.TextYAlignment.Top

        local progBg = Instance.new("Frame")
        progBg.Size = UDim2.new(1, -24, 0, 2)
        progBg.Position = UDim2.new(0, 12, 1, -5)
        progBg.BackgroundColor3 = C.Line
        progBg.BorderSizePixel = 0
        progBg.Visible = false -- bỏ vạch màu, chỉ dùng để đếm giờ
        progBg.Parent = card
        local progFill = Instance.new("Frame")
        progFill.Size = UDim2.new(1, 0, 1, 0)
        progFill.BackgroundColor3 = col
        progFill.BorderSizePixel = 0
        progFill.Parent = progBg
        return card, titleLbl, progFill
    end

    -- Thanh trạng thái: chấm vàng bên trái, logo nhỏ ở góc phải. Trả về nhãn chữ (gán .Text như thường).
    function BO.statusBar(Main, text)
        local bar = BO.label(Main, text or "", 11, Enum.Font.GothamMedium, C.Text)
        bar.Size = UDim2.new(1, -20, 0, 24)
        bar.Position = UDim2.new(0, 10, 1, -32)
        bar.BackgroundTransparency = 0.15
        bar.BackgroundColor3 = C.Panel
        bar.TextTruncate = Enum.TextTruncate.AtEnd
        corner(bar, 6)
        stroke(bar, C.Line, 1)
        local pad = Instance.new("UIPadding")
        pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 14), UDim.new(0, 28)
        pad.Parent = bar
        local dot = Instance.new("Frame")
        dot.Size = UDim2.new(0, 6, 0, 6)
        dot.Position = UDim2.new(0, -10, 0.5, -3)
        dot.BackgroundColor3 = C.Accent
        dot.BorderSizePixel = 0
        dot.Parent = bar
        corner(dot, 3)
        local logo = Instance.new("ImageLabel")
        logo.AnchorPoint = Vector2.new(1, 0.5)
        logo.Position = UDim2.new(1, 24, 0.5, 0)
        logo.Size = UDim2.new(0, 16, 0, 16)
        logo.BackgroundTransparency = 1
        logo.ScaleType = Enum.ScaleType.Fit
        logo.Parent = bar
        bindLogo(logo)
        return bar
    end
end


-- ═══════════ MULTI-GAME ROUTER (phần thêm mới) ═══════════
-- Blox Fruits  → chạy code gốc bên dưới (không thay đổi)
-- Steal An Egg → chạy module trứng rồi dừng tại đây
local __BloxPlaces = { [2753915549] = true, [4442272183] = true, [7449423635] = true }
if not (__BloxPlaces[game.PlaceId] or game.GameId == 994732206) then
    -- Mọi game KHÔNG phải Blox Fruits đều chạy module trứng (không phụ thuộc tên game / ngôn ngữ).
    -- Muốn tắt: getgenv().BananaOtterDisableEgg = true trước khi loadstring.
    if not getgenv().BananaOtterDisableEgg then
        local __okEgg, __errEgg = pcall(function()
        local Players = game:GetService("Players")
        local TweenService = game:GetService("TweenService")
        local RunService = game:GetService("RunService")
        local CoreGui = game:GetService("CoreGui")
        local HttpService = game:GetService("HttpService")
        local lp = Players.LocalPlayer
        local playerGui = lp:WaitForChild("PlayerGui")

        if getgenv().BananaEggCleanup then pcall(getgenv().BananaEggCleanup) end
        local alive = true

        local HUB_TITLE = "Banana Otter hub by Nghung: Steal An Egg [Premium]"
        local SAVE_FILE = "BananaOtter_Egg_v2.json"

        -- ═════════ Cấu hình ═════════
        local cfg = getgenv().BananaEggConfig
        if type(cfg) ~= "table" then
            cfg = {}
            getgenv().BananaEggConfig = cfg
        end
        local function default(k, v)
            if cfg[k] == nil then cfg[k] = v end
        end
        default("FlySpeed", 90)
        default("FlyHeight", 4)
        if cfg.FlyHeight > 12 then cfg.FlyHeight = 4 end
        cfg.HomeSkipRadius = 60
        default("Patrol", true)
        default("PickupTimeout", 5)
        default("StrictPrompt", true)
        default("AllowLoose", false)
        default("ESP", false)
        default("AutoDeposit", true)
        default("Keyword", "")
        default("LaneA", {})
        default("LaneB", {})
        default("LaneWidth", 50)
        default("WalkSpeed", 0)
        default("Language", "vi")
        if cfg.Language ~= "vi" and cfg.Language ~= "en" then cfg.Language = "vi" end
        if type(cfg.Wanted) ~= "table" then cfg.Wanted = {} end
        cfg.FakeSigs = {} -- chỉ giữ trong phiên, tránh lưu nhầm trứng thật thành "trứng giả"
        if type(cfg.LearnedPrompts) ~= "table" then cfg.LearnedPrompts = {} end
        if type(cfg.LearnedActions) ~= "table" then cfg.LearnedActions = {} end
        if type(cfg.LearnedObjSigs) ~= "table" then cfg.LearnedObjSigs = {} end
        local GENERIC_ACTIONS = { [""] = true, interact = true, use = true, press = true, open = true, e = true, ["press e"] = true }
        if type(cfg.RarityOrder) ~= "table" then
            cfg.RarityOrder = {
                "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic",
                "Exotic", "Secret", "Celestial", "Cosmic", "Divine", "Godly",
            }
        end
        cfg.AutoSteal = false

        local SAVE_KEYS = { "FlySpeed", "FlyHeight", "StrictPrompt", "AllowLoose", "ESP", "AutoDeposit", "Keyword", "Wanted", "LearnedPrompts", "LearnedActions", "LearnedObjSigs", "LaneA", "LaneB", "LaneWidth", "WalkSpeed", "Language" }
        pcall(function()
            if isfile and readfile and isfile(SAVE_FILE) then
                local data = HttpService:JSONDecode(readfile(SAVE_FILE))
                if type(data) == "table" then
                    for _, k in ipairs(SAVE_KEYS) do
                        if data[k] ~= nil and type(data[k]) == type(cfg[k]) then
                            cfg[k] = data[k]
                        end
                    end
                end
            end
        end)
        -- Nút đã học theo "ActionText|ObjectText" chỉ khớp đúng 1 quả; học thêm theo ActionText để khớp mọi quả.
        for k in pairs(cfg.LearnedPrompts) do
            local act = tostring(k):match("^(.-)|")
            if act and not GENERIC_ACTIONS[act:lower()] then cfg.LearnedActions[act] = true end
        end
        local lastSaved = nil
        local function saveCfg()
            if not writefile then return end
            pcall(function()
                local snap = {}
                for _, k in ipairs(SAVE_KEYS) do snap[k] = cfg[k] end
                local enc = HttpService:JSONEncode(snap)
                if enc ~= lastSaved then
                    writefile(SAVE_FILE, enc)
                    lastSaved = enc
                end
            end)
        end

        -- ═════════ Ngôn ngữ (Việt / Anh, không trộn) ═════════
        local function Lg(vi, en) return (cfg.Language == "en") and en or vi end
        local function LL(vi, en) return function() return Lg(vi, en) end end
        local function txt(t) if type(t) == "function" then return t() end return t end
        local langHooks = {}
        local function onLang(fn) langHooks[#langHooks + 1] = fn; fn() end
        local function LangRefresh() for _, f in ipairs(langHooks) do pcall(f) end end

        -- ═════════ Màu sắc (bộ UI Banana Otter) ═════════
        local GlassBg = BO.C.Bg
        local Accent = BO.C.Accent
        local AccentDim = BO.C.AccentDim
        local TextMain = BO.C.Text
        local TextSub = BO.C.Sub
        local SideBg = BO.C.Panel
        local RowBg = BO.C.Row
        local RowHover = BO.C.RowHover
        local BoxOff = BO.C.Field
        local LineCol = BO.C.Line
        local CheckCol = BO.C.OnAccent
        local RedCol = BO.C.Danger

        local RarityColors = {
            common = Color3.fromRGB(170, 172, 182), uncommon = Color3.fromRGB(110, 200, 120),
            rare = Color3.fromRGB(80, 160, 255), epic = Color3.fromRGB(180, 100, 255),
            legendary = Color3.fromRGB(255, 170, 40), mythic = Color3.fromRGB(255, 80, 120),
            exotic = Color3.fromRGB(255, 110, 200), secret = Color3.fromRGB(255, 255, 255),
            celestial = Color3.fromRGB(120, 230, 255), cosmic = Color3.fromRGB(150, 120, 255),
            divine = Color3.fromRGB(255, 235, 140), godly = Color3.fromRGB(255, 215, 0),
        }
        local function rarityColor(name)
            if name and RarityColors[name:lower()] then return RarityColors[name:lower()] end
            return Color3.fromRGB(235, 235, 235)
        end

        -- ═════════ Tiện ích chung ═════════
        local statusLabel
        local toast
        local function setStatus(t)
            if statusLabel and statusLabel.Parent then statusLabel.Text = tostring(t) end
        end

        local function getRoot()
            local c = lp.Character
            if not c then return nil, nil end
            return c:FindFirstChild("HumanoidRootPart"), c:FindFirstChildOfClass("Humanoid")
        end

        local function hasAny(text, list)
            for _, w in ipairs(list) do
                if text:find(w, 1, true) then return true end
            end
            return false
        end

        local function isEggName(n)
            n = tostring(n):lower()
            return n:find("egg", 1, true) ~= nil or n:find("trứng", 1, true) ~= nil
        end

        local function nameTokens(name)
            local spaced = tostring(name):gsub("(%l)(%u)", "%1 %2"):lower()
            local out = {}
            for w in spaced:gmatch("%a+") do out[#out + 1] = w end
            return out
        end

        -- ═════════ Quét trứng ═════════
        local PICK_WORDS = { "steal", "grab", "pick", "take", "carry", "lấy", "cướp", "nhặt", "trộm" }
        local STEAL_WORDS = { "steal", "grab", "cướp", "trộm" }
        local BAD_WORDS = {
            "hatch", "place", "open", "collect", "claim", "sell", "upgrade", "deposit", "put", "store",
            "buy", "purchase", "feed", "đặt", "cất", "bán", "mua", "nở",
        }
        local AREA_TOKENS = {
            plot = true, plots = true, base = true, bases = true, pen = true, pens = true,
            tycoon = true, tycoons = true, house = true, houses = true, slot = true, slots = true,
            incubator = true, hatchery = true, nursery = true, inventory = true,
        }
        local DISPLAY_TOKENS = {
            display = true, displays = true, showcase = true, decor = true, decoration = true, decorations = true,
            preview = true, statue = true, trophy = true, index = true, shop = true, store = true, gallery = true,
            exhibit = true, sample = true, demo = true, fake = true, viewport = true, icon = true, pedestal = true,
            lobby = true, cosmetic = true, cosmetics = true, prop = true, props = true,
        }
        local seenPos = setmetatable({}, { __mode = "k" })
        local realSigs, sigFail = {}, {}
        local otherRoots = {}

        local function isDisplayObj(obj)
            local a, depth = obj, 0
            while a and a ~= workspace and a ~= game and depth < 12 do
                for _, tok in ipairs(nameTokens(a.Name)) do
                    if DISPLAY_TOKENS[tok] then return true end
                end
                for _, key in ipairs({ "Display", "IsDisplay", "Decor", "Decoration", "Fake", "Preview" }) do
                    local v = a:GetAttribute(key)
                    if v == true then return true end
                end
                a = a.Parent
                depth = depth + 1
            end
            return false
        end

        local function sigOf(obj, prompt)
            local names, a, depth = {}, obj, 0
            while a and a ~= workspace and depth < 3 do
                names[#names + 1] = (a.Name:gsub("%d+", "#"))
                a = a.Parent
                depth = depth + 1
            end
            return table.concat(names, "/") .. "|" .. (prompt and prompt.ActionText or "")
        end

        local H = {}
        local OWNER_KEYS = { "Owner", "OwnerId", "OwnerName", "OwnerUserId", "Player", "PlayerName", "UserId" }

        local playerNames, playerIds = {}, {}
        local function refreshPlayerSets()
            playerNames, playerIds = {}, {}
            for _, p in ipairs(Players:GetPlayers()) do
                playerNames[p.Name:lower()] = true
                playerNames[p.DisplayName:lower()] = true
                playerIds[p.UserId] = true
            end
        end

        function H.ownerIsMe(v)
            if typeof(v) == "Instance" then return v == lp end
            if type(v) == "string" then
                local l = v:lower()
                if l == lp.Name:lower() or l == lp.DisplayName:lower() then return true end
                return tonumber(v) == lp.UserId
            elseif type(v) == "number" then
                return v == lp.UserId
            end
            return false
        end

        -- Chỉ loại: trứng thuộc base CỦA MÌNH, hoặc trứng đang nằm trên nhân vật.
        -- Trứng trong base NGƯỜI KHÁC là mục tiêu cướp nên KHÔNG loại (bản cũ loại nhầm hết).
        local function inPlayerArea(obj)
            local a, depth = obj, 0
            local myName, myDisp, myId = lp.Name:lower(), lp.DisplayName:lower(), tostring(lp.UserId)
            while a and a ~= workspace and a ~= game and depth < 14 do
                if a:IsA("Model") and Players:GetPlayerFromCharacter(a) then return true end
                if a ~= obj then
                    local nm = a.Name:lower()
                    if nm == myName or nm == myDisp or nm == myId then return true end
                end
                for _, key in ipairs(OWNER_KEYS) do
                    local v = a:GetAttribute(key)
                    if v ~= nil and H.ownerIsMe(v) then return true end
                end
                local ov = a:FindFirstChild("Owner")
                if ov and ov:IsA("ValueBase") and H.ownerIsMe(ov.Value) then return true end
                a = a.Parent
                depth = depth + 1
            end
            return false
        end

        local function firstPart(obj)
            if obj:IsA("BasePart") then return obj end
            if obj:IsA("Model") and obj.PrimaryPart then return obj.PrimaryPart end
            return obj:FindFirstChildWhichIsA("BasePart", true)
        end

        local function posOf(obj)
            if obj:IsA("Model") then
                local ok, cf = pcall(function() return obj:GetPivot() end)
                if ok then return cf.Position end
            end
            local p = firstPart(obj)
            return p and p.Position or nil
        end

        local function cleanText(s)
            s = tostring(s or ""):gsub("<[^>]+>", ""):gsub("%s+", " ")
            return (s:match("^%s*(.-)%s*$"))
        end

        local function collectInfo(obj)
            local parts, seen = {}, {}
            local function add(s)
                s = cleanText(s)
                if s ~= "" and #s <= 80 and not seen[s] then
                    seen[s] = true
                    parts[#parts + 1] = s
                end
            end
            pcall(function()
                local n = 0
                for k, v in pairs(obj:GetAttributes()) do
                    local tv = type(v)
                    if tv == "string" or tv == "number" or tv == "boolean" then
                        n = n + 1
                        if n <= 8 then add(k .. "=" .. tostring(v)) end
                    end
                end
            end)
            local n = 0
            for _, d in ipairs(obj:GetDescendants()) do
                n = n + 1
                if n > 90 then break end
                if d:IsA("TextLabel") or d:IsA("TextButton") then
                    add(d.Text)
                elseif d:IsA("StringValue") or d:IsA("NumberValue") or d:IsA("IntValue") then
                    add(d.Name .. "=" .. tostring(d.Value))
                end
            end
            return table.concat(parts, " · ")
        end

        local function rankFromText(text)
            text = text:lower()
            for i = #cfg.RarityOrder, 1, -1 do
                if text:find(cfg.RarityOrder[i]:lower(), 1, true) then
                    return i, cfg.RarityOrder[i]
                end
            end
            return 0, nil
        end

        local blacklist = {}
        local lastScan, lastScanAt, scanning = {}, 0, false
        local scanStats = { total = 0, prompts = 0, excludedArea = 0, excludedDisplay = 0 }

        local function topEggObject(start)
            local obj = start
            while obj.Parent and (obj.Parent:IsA("Model") or obj.Parent:IsA("BasePart") or obj.Parent:IsA("Tool")) and isEggName(obj.Parent.Name) do
                obj = obj.Parent
            end
            return obj
        end

        function H.structSig(obj)
            local p = obj.Parent
            return obj.ClassName .. "<" .. (p and (p.Name:gsub("%d+", "#")) or "")
        end

        function H.actionLearned(a)
            if not a or a == "" then return false end
            return cfg.LearnedActions[a] == true
        end

        function H.resolvePromptObj(d)
            local eggAnc, a, depth = nil, d.Parent, 0
            while a and a ~= workspace and depth < 6 do
                if (a:IsA("Model") or a:IsA("BasePart") or a:IsA("Tool")) and isEggName(a.Name) then
                    eggAnc = a
                    break
                end
                a = a.Parent
                depth = depth + 1
            end
            if eggAnc then return topEggObject(eggAnc), eggAnc end
            local obj = d.Parent
            while obj and not (obj:IsA("Model") or obj:IsA("BasePart") or obj:IsA("Tool")) do
                obj = obj.Parent
            end
            if obj and obj:IsA("BasePart") and obj.Parent and obj.Parent:IsA("Model") and obj.Parent ~= workspace then
                obj = obj.Parent
            end
            return obj, nil
        end

        local function scanEggs(force)
            if scanning then
                repeat task.wait(0.05) until not scanning or not alive
                return lastScan
            end
            if not force and tick() - lastScanAt < 1.5 then return lastScan end
            scanning = true
            local ok, result = pcall(function()
                refreshPlayerSets()
                otherRoots = {}
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= lp and p.Character then
                        local r = p.Character:FindFirstChild("HumanoidRootPart")
                        if r then otherRoots[#otherRoots + 1] = r.Position end
                    end
                end
                local byObj, list = {}, {}
                local stats = { total = 0, prompts = 0, excludedArea = 0, excludedDisplay = 0 }
                local now = tick()
                local all = workspace:GetDescendants()
                stats.total = #all

                local function register(obj, prompt, kind)
                    if not obj or not obj.Parent then return end
                    local existing = byObj[obj]
                    if existing then
                        if prompt and not existing.prompt then
                            existing.prompt = prompt
                            existing.kind = kind
                        end
                        return
                    end
                    if inPlayerArea(obj) then
                        stats.excludedArea = stats.excludedArea + 1
                        return
                    end
                    if isDisplayObj(obj) then
                        stats.excludedDisplay = stats.excludedDisplay + 1
                        return
                    end
                    local part0 = firstPart(obj)
                    if part0 and part0.Transparency >= 0.95 and not obj:IsA("Model") then return end
                    local pos = posOf(obj)
                    if not pos then return end
                    local sig = sigOf(obj, prompt)
                    if cfg.FakeSigs[sig] then
                        stats.excludedDisplay = stats.excludedDisplay + 1
                        return
                    end
                    local prev = seenPos[obj]
                    local movedAt = prev and prev.movedAt or nil
                    if prev and (pos - prev.pos).Magnitude > 2 then movedAt = now end
                    seenPos[obj] = { pos = pos, movedAt = movedAt }
                    local moving = movedAt ~= nil and (now - movedAt) < 8
                    local nearPlayer = false
                    for _, rp in ipairs(otherRoots) do
                        if (rp - pos).Magnitude < 10 then nearPlayer = true break end
                    end
                    local info = collectInfo(obj)
                    local text = (obj.Name .. " " .. info)
                    local rank, rname = rankFromText(text)
                    local e = {
                        obj = obj, name = obj.Name, pos = pos, rank = rank, rarity = rname,
                        info = info, text = text:lower(), prompt = prompt, kind = kind,
                        sig = sig, moving = moving, nearPlayer = nearPlayer,
                    }
                    byObj[obj] = e
                    list[#list + 1] = e
                end

                for i = 1, #all do
                    local d = all[i]
                    if d:IsA("ProximityPrompt") then
                        stats.prompts = stats.prompts + 1
                        pcall(function()
                            local act, objt = d.ActionText, d.ObjectText
                            local ptxt = (act .. " " .. objt):lower()
                            local obj, eggAnc = H.resolvePromptObj(d)
                            if not obj or obj:FindFirstAncestor("SmartPromptPart") then return end
                            local exact = cfg.LearnedPrompts[act .. "|" .. objt] == true
                            local learned = exact or H.actionLearned(act) or cfg.LearnedObjSigs[H.structSig(obj)] == true
                            if exact or not hasAny(ptxt, BAD_WORDS) then
                                local pick = hasAny(ptxt, PICK_WORDS)
                                local steal = hasAny(ptxt, STEAL_WORDS)
                                local eggish = eggAnc ~= nil or isEggName(ptxt)
                                if learned or (pick and eggish) or steal or eggish then
                                    local kind = (learned or (eggish and (pick or steal))) and "steal" or "loose"
                                    register(obj, d, kind)
                                end
                            end
                        end)
                    elseif d:IsA("Model") and H.slotEgg(d) then
                        -- Trứng thật của game: model có UG_REPLAY_BAKED_ID=EggModels/... (nút Steal chỉ hiện khi tới gần)
                        pcall(register, d, nil, "steal")
                    elseif (d:IsA("Model") or d:IsA("BasePart") or d:IsA("Tool")) and isEggName(d.Name) then
                        pcall(function()
                            register(topEggObject(d), nil, "loose")
                        end)
                    end
                    if i % 4000 == 0 then task.wait() end
                end

                local out = {}
                for _, e in ipairs(list) do
                    local carried = e.nearPlayer and e.moving
                    local weld = e.obj:FindFirstChildWhichIsA("WeldConstraint", true)
                    local other = weld and weld.Part0 and weld.Part0:FindFirstAncestorOfClass("Model")
                    if other and Players:GetPlayerFromCharacter(other) then carried = true end
                    local ok3 = true
                    if H.lanePoint(e.pos) then
                        -- có đường rồi: chỉ lấy trứng thật (model trứng của game / nút Steal) trong dải đường
                        local _, off = H.lanePoint(e.pos)
                        ok3 = off <= cfg.LaneWidth and not carried
                            and (e.prompt ~= nil or (e.obj:IsA("Model") and H.slotEgg(e.obj)))
                    end
                    if ok3 and e.obj.Parent and not (blacklist[e.obj] and blacklist[e.obj] > now) then
                        out[#out + 1] = e
                    end
                end
                scanStats = stats
                return out
            end)
            scanning = false
            lastScanAt = tick()
            if ok then lastScan = result end
            return lastScan
        end

        local function wantedKeywords()
            local kws = {}
            for w in tostring(cfg.Keyword or ""):lower():gmatch("[^,;]+") do
                w = w:match("^%s*(.-)%s*$")
                if w ~= "" then kws[#kws + 1] = w end
            end
            return kws
        end

        local function hasWanted()
            for _, v in pairs(cfg.Wanted) do if v then return true end end
            return false
        end

        local function eggMatchesFilter(e)
            if hasWanted() then
                if not e.rarity or cfg.Wanted[e.rarity:lower()] ~= true then return false end
            end
            local kws = wantedKeywords()
            if #kws > 0 then
                local hit = false
                for _, w in ipairs(kws) do
                    if e.text:find(w, 1, true) then hit = true break end
                end
                if not hit then return false end
            end
            return true
        end

        local home = nil
        local state = { busy = false, stop = false, current = nil, phase = nil }

        -- level 1: chặt (trứng đứng yên, không có ai sát bên, nút đang bật)
        -- level 2: chấp nhận trứng đang di chuyển / có người đứng gần / nút đang tắt
        -- level 3: chấp nhận cả trứng "không rõ" nếu có nút bấm
        local function pickBest(list, level)
            level = level or 1
            local root = getRoot()
            local best
            for _, e in ipairs(list) do
                local allowed = (e.kind == "steal") or cfg.AllowLoose or (level >= 3 and e.prompt ~= nil)
                if allowed and home and (e.pos - home).Magnitude < cfg.HomeSkipRadius then allowed = false end
                if allowed and level == 1 then
                    if e.prompt and e.prompt.Parent and not e.prompt.Enabled then allowed = false end
                    if e.moving or e.nearPlayer then allowed = false end
                end
                if allowed and eggMatchesFilter(e) then
                    e.dist = root and (root.Position - e.pos).Magnitude or 0
                    e.score = e.rank + (realSigs[e.sig] and 0.5 or 0)
                    if not best or e.score > best.score or (e.score == best.score and e.dist < best.dist) then
                        best = e
                    end
                end
            end
            return best
        end

        -- ═════════ Bay (an toàn) ═════════
        -- Chế độ bay: tắt CanTouch/CanCollide (tránh bãi kill, quái chạm), PlatformStand, di chuyển từng khung hình.
        local flight = { on = false, conn = nil, saved = {}, hum = nil }

        local function startFlight()
            if flight.on then return end
            local c = lp.Character
            local root, hum = getRoot()
            if not c or not root or not hum then return end
            flight.on = true
            flight.hum = hum
            flight.saved = {}
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then
                    flight.saved[p] = { p.CanCollide, p.CanTouch }
                    p.CanCollide = false
                    p.CanTouch = false
                end
            end
            pcall(function() hum.PlatformStand = true end)
            flight.conn = RunService.Heartbeat:Connect(function()
                local ch = lp.Character
                if not ch then return end
                local r = ch:FindFirstChild("HumanoidRootPart")
                if r then
                    r.AssemblyLinearVelocity = Vector3.zero
                    r.AssemblyAngularVelocity = Vector3.zero
                end
                for _, p in ipairs(ch:GetChildren()) do
                    if p:IsA("BasePart") and (p.CanCollide or p.CanTouch) then
                        flight.saved[p] = flight.saved[p] or { p.CanCollide, p.CanTouch }
                        p.CanCollide = false
                        p.CanTouch = false
                    end
                end
            end)
        end

        local function stopFlight()
            if not flight.on then return end
            flight.on = false
            if flight.conn then flight.conn:Disconnect() flight.conn = nil end
            for p, v in pairs(flight.saved) do
                pcall(function()
                    if p.Parent then
                        p.CanCollide = v[1]
                        p.CanTouch = v[2]
                    end
                end)
            end
            flight.saved = {}
            pcall(function()
                if flight.hum and flight.hum.Parent then
                    flight.hum.PlatformStand = false
                    flight.hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
            end)
        end

        -- Bay SÁT MẶT ĐẤT theo đường thẳng tới đích (không vọt lên cao, không bay ra ngoài map)
        local groundParams = RaycastParams.new()
        groundParams.FilterType = Enum.RaycastFilterType.Exclude
        pcall(function() groundParams.RespectCanCollide = true end)

        local function groundYAt(x, y, z)
            local ch = lp.Character
            groundParams.FilterDescendantsInstances = ch and { ch } or {}
            local res = workspace:Raycast(Vector3.new(x, y + 30, z), Vector3.new(0, -300, 0), groundParams)
            return res and res.Position.Y or nil
        end

        function H.lanePoint(pos)
            local a, b = cfg.LaneA, cfg.LaneB
            if not (a and a[1] and b and b[1]) then return nil end
            local A, B = Vector3.new(a[1], a[2], a[3]), Vector3.new(b[1], b[2], b[3])
            local d = Vector3.new(B.X - A.X, 0, B.Z - A.Z)
            if d.Magnitude < 10 then return nil end
            local t = math.clamp(((pos.X - A.X) * d.X + (pos.Z - A.Z) * d.Z) / d:Dot(d), 0, 1)
            local point = A:Lerp(B, t)
            return point, Vector3.new(pos.X - point.X, 0, pos.Z - point.Z).Magnitude
        end

        local function flyDirect(target)
            startFlight()
            local _, hum = getRoot()
            if not hum then return false end
            local hover = math.clamp(cfg.FlyHeight or 4, 2, 12)
            local t0 = tick()
            while alive and not state.stop do
                local r, h = getRoot()
                if not r or not h or h.Health <= 0 then break end
                local pos = r.Position
                local flat = Vector3.new(target.X - pos.X, 0, target.Z - pos.Z)
                local hd = flat.Magnitude
                local rot = r.CFrame - r.CFrame.Position
                if hd < 1.5 and math.abs(target.Y - pos.Y) < 3 then
                    r.CFrame = CFrame.new(target) * rot
                    break
                end
                local speed = math.clamp(cfg.FlySpeed, 20, 400)
                if tick() - t0 > (pos - target).Magnitude / speed + 10 then break end
                local dt = RunService.Heartbeat:Wait()
                local step = math.min(hd, speed * dt)
                local nxz = hd > 0.01 and (pos + flat.Unit * step) or pos
                local desiredY
                if hd < 8 then
                    desiredY = target.Y
                else
                    local gy = groundYAt(nxz.X, pos.Y, nxz.Z)
                    desiredY = gy and (gy + hover) or pos.Y
                end
                local maxV = speed * dt * 1.5
                local ny = pos.Y + math.clamp(desiredY - pos.Y, -maxV, maxV)
                r.CFrame = CFrame.new(nxz.X, ny, nxz.Z) * rot
                r.AssemblyLinearVelocity = Vector3.zero
            end
            local _, h2 = getRoot()
            return (not state.stop) and h2 ~= nil and h2.Health > 0
        end

        -- ra đường → đi dọc đường → rẽ vào đích
        local function flyTo(target)
            local root = getRoot()
            local from = root and H.lanePoint(root.Position)
            local to = H.lanePoint(target)
            if from and to and (from - to).Magnitude > 8 then
                local up = Vector3.new(0, 3, 0)
                if not flyDirect(from + up) then return false end
                if not flyDirect(to + up) then return false end
            end
            return flyDirect(target)
        end

        -- ═════════ Ghi lại nguyên nhân chết ═════════
        local lastDeath = Lg("chưa chết lần nào", "no deaths yet")
        local function describeThreats(pos)
            local items = {}
            pcall(function()
                for _, h in ipairs(workspace:GetDescendants()) do
                    if h:IsA("Humanoid") and h.Parent ~= lp.Character then
                        local m = h.Parent
                        local r = m and (m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart)
                        if r then
                            local d = (r.Position - pos).Magnitude
                            if d < 120 then
                                items[#items + 1] = { name = m.Name, d = d, isPlayer = Players:GetPlayerFromCharacter(m) ~= nil }
                            end
                        end
                    end
                end
            end)
            table.sort(items, function(a, b) return a.d < b.d end)
            local out = {}
            for i = 1, math.min(3, #items) do
                out[#out + 1] = ("%s %s %dst"):format(items[i].isPlayer and Lg("người", "player") or Lg("quái", "mob"), items[i].name, math.floor(items[i].d))
            end
            return table.concat(out, ", ")
        end

        -- ═════════ Lấy trứng ═════════
        local function holdingEgg()
            local c = lp.Character
            if c then
                for _, d in ipairs(c:GetDescendants()) do
                    if isEggName(d.Name) then return true end
                end
                for _, key in ipairs({ "Carrying", "HoldingEgg", "Egg", "HasEgg", "CarryingEgg" }) do
                    local v = c:GetAttribute(key) or lp:GetAttribute(key)
                    if v ~= nil and v ~= false and v ~= "" and v ~= 0 then return true end
                end
            end
            local bp = lp:FindFirstChildOfClass("Backpack")
            if bp then
                for _, t in ipairs(bp:GetChildren()) do
                    if t:IsA("Tool") and isEggName(t.Name) then return true end
                end
            end
            return false
        end

        function H.slotEgg(m)
            local v = m:GetAttribute("UG_REPLAY_BAKED_ID")
            if type(v) == "string" and v:find("EggModels", 1, true) then return true end
            local p = m.Parent
            if p and p ~= workspace and p:IsA("Folder") or (p and p:IsA("Model") and not p:IsA("Workspace")) then
                local pn = p.Name:lower()
                if pn:find("eggslot", 1, true) or pn:find("eggarea", 1, true) then return true end
            end
            return false
        end

        function H.promptPos(p)
            local par = p and p.Parent
            if par and par:IsA("BasePart") then return par.Position end
            if par and par:IsA("Attachment") then return par.WorldPosition end
            return nil
        end

        function H.aimPos(egg)
            return H.promptPos(egg.prompt) or (egg.obj.Parent and posOf(egg.obj)) or egg.pos
        end

        H.CARRY_WORDS = { "egg", "carry", "hold", "steal", "item", "grab" }
        function H.attrSig(inst)
            local keys = {}
            for k, v in pairs(inst:GetAttributes()) do
                if hasAny(tostring(k):lower(), H.CARRY_WORDS) then keys[#keys + 1] = k .. "=" .. tostring(v) end
            end
            table.sort(keys)
            return table.concat(keys, ";")
        end

        function H.carrySnapshot()
            local s = { kids = {}, attrs = "", pattrs = H.attrSig(lp) }
            local c = lp.Character
            if c then
                for _, ch in ipairs(c:GetChildren()) do s.kids[ch] = true end
                s.attrs = H.attrSig(c)
            end
            local bp = lp:FindFirstChildOfClass("Backpack")
            if bp then for _, ch in ipairs(bp:GetChildren()) do s.kids[ch] = true end end
            return s
        end

        function H.carryChanged(before)
            local function newItem(container)
                if not container then return false end
                for _, ch in ipairs(container:GetChildren()) do
                    if not before.kids[ch] and (ch:IsA("Tool") or ch:IsA("Accessory") or ch:IsA("Model") or isEggName(ch.Name)) then
                        return true
                    end
                end
                return false
            end
            local c = lp.Character
            if newItem(c) or newItem(lp:FindFirstChildOfClass("Backpack")) then return true end
            if c and H.attrSig(c) ~= before.attrs then return true end
            return H.attrSig(lp) ~= before.pattrs
        end

        -- Nút Steal|Egg là 1 nút dùng chung (Workspace.SmartPromptPart) chạy theo quả trứng gần nhất → tìm nút gần mình
        function H.nearPrompt(pos)
            local best, bd
            local holder = workspace:FindFirstChild("SmartPromptPart")
            local list = holder and holder:GetDescendants() or workspace:GetDescendants()
            for _, d in ipairs(list) do
                if d:IsA("ProximityPrompt") then
                    local pp = H.promptPos(d)
                    if pp then
                        local act, objt = d.ActionText, d.ObjectText
                        local ok = cfg.LearnedPrompts[act .. "|" .. objt] == true or H.actionLearned(act)
                            or hasAny((act .. " " .. objt):lower(), STEAL_WORDS)
                        local dd = (pp - pos).Magnitude
                        if ok and dd < 45 and (not bd or dd < bd) then best, bd = d, dd end
                    end
                end
            end
            return best
        end

        local function pressPrompt(prompt)
            if not prompt or not prompt.Parent then return end
            local origHold = prompt.HoldDuration
            pcall(function() prompt.RequiresLineOfSight = false end)
            pcall(function() prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance, 20) end)
            pcall(function() prompt.Enabled = true end)
            if fireproximityprompt then
                pcall(function() prompt.HoldDuration = 0 end)
                pcall(fireproximityprompt, prompt)
                pcall(function() prompt.HoldDuration = origHold end)
                task.wait(0.25)
            end
            -- luôn thử thêm cách giữ nút thật (executor không có fireproximityprompt vẫn chạy)
            if prompt.Parent then
                pcall(function() prompt:InputHoldBegin() end)
                task.wait(math.max(origHold or 0, 0.1) + 0.15)
                pcall(function() prompt:InputHoldEnd() end)
            end
        end

        local function pickup(egg)
            local click
            for _, d in ipairs(egg.obj:GetDescendants()) do
                if d:IsA("ClickDetector") then click = d break end
            end
            local part = firstPart(egg.obj)
            local deadline = tick() + cfg.PickupTimeout
            local char = lp.Character
            local before = H.carrySnapshot()
            while tick() < deadline and not state.stop and alive do
                if not egg.obj.Parent or holdingEgg() or (char and egg.obj:IsDescendantOf(char)) or H.carryChanged(before) then
                    return true
                end
                local root = getRoot()
                local aim = H.aimPos(egg)
                -- trứng trôi đi (băng chuyền...) → dính theo trứng
                if root and aim and (root.Position - aim).Magnitude > 8 then
                    root.CFrame = CFrame.new(aim + Vector3.new(0, 2.5, 0))
                    root.AssemblyLinearVelocity = Vector3.zero
                end
                if root and not (egg.prompt and egg.prompt.Parent and (H.promptPos(egg.prompt) - root.Position).Magnitude < 45) then
                    egg.prompt = H.nearPrompt(root.Position) or egg.prompt
                end
                if egg.prompt and egg.prompt.Parent then
                    pressPrompt(egg.prompt)
                elseif click and fireclickdetector then
                    pcall(fireclickdetector, click)
                elseif part and root and firetouchinterest then
                    pcall(firetouchinterest, root, part, 0)
                    pcall(firetouchinterest, root, part, 1)
                end
                task.wait(0.15)
            end
            return (not egg.obj.Parent) or holdingEgg() or H.carryChanged(before)
        end

        local DEPOSIT_WORDS = { "place", "deposit", "put", "claim", "store", "đặt", "cất", "hatch" }
        local function tryDeposit()
            local root = getRoot()
            if not root or not fireproximityprompt then return end
            local all = workspace:GetDescendants()
            for i = 1, #all do
                local d = all[i]
                if d:IsA("ProximityPrompt") then
                    local par = d.Parent
                    local ppos
                    if par and par:IsA("BasePart") then
                        ppos = par.Position
                    elseif par and par:IsA("Attachment") then
                        ppos = par.WorldPosition
                    end
                    if ppos and (ppos - root.Position).Magnitude < 25 then
                        local label = (d.ActionText .. " " .. d.ObjectText):lower()
                        if hasAny(label, DEPOSIT_WORDS) then
                            pcall(function() d.HoldDuration = 0 end)
                            pcall(fireproximityprompt, d)
                        end
                    end
                end
                if i % 4000 == 0 then task.wait() end
            end
        end

        local homeLabel
        local function refreshHomeLabel()
            if homeLabel then
                homeLabel.Text = home and string.format("%d, %d, %d", math.floor(home.X), math.floor(home.Y), math.floor(home.Z)) or Lg("chưa đặt", "not set")
            end
        end

        local function goHome()
            if not home then return false end
            state.phase = Lg("bay về base", "returning to base")
            setStatus(Lg("Đã lấy trứng, bay về base ngay...", "Egg taken, returning to base..."))
            local ok = flyTo(home + Vector3.new(0, 3, 0))
            if ok and cfg.AutoDeposit then
                task.wait(0.2)
                tryDeposit()
            end
            return ok
        end

        local function stealRun(egg)
            local root, hum = getRoot()
            if not root or not hum or hum.Health <= 0 then
                setStatus(Lg("Đang chờ nhân vật...", "Waiting for character..."))
                task.wait(1)
                return
            end
            if not home then
                home = root.Position
                refreshHomeLabel()
            end
            state.current = egg
            state.phase = Lg("bay tới trứng", "flying to egg")
            setStatus((Lg("Bay tới: %s [%s]", "Flying to: %s [%s]")):format(egg.name, egg.rarity or "?"))
            if not flyTo(H.aimPos(egg) + Vector3.new(0, 2.5, 0)) then return end
            for _ = 1, 3 do
                if state.stop or not egg.obj.Parent then break end
                local np, r = H.aimPos(egg), getRoot()
                if np and r and (r.Position - np).Magnitude > 7 then
                    flyTo(np + Vector3.new(0, 2.5, 0))
                else
                    break
                end
            end
            if not egg.obj.Parent then
                setStatus(Lg("Đang tìm trứng khác...", "Looking for another egg..."))
                state.current = nil
                state.phase = nil
                return
            end
            state.phase = Lg("bấm lấy trứng", "grabbing egg")
            setStatus(Lg("Đang bấm lấy trứng...", "Grabbing the egg..."))
            if pickup(egg) then
                realSigs[egg.sig] = true
                sigFail[egg.sig] = nil
                cfg.FakeSigs[egg.sig] = nil
                toast(Lg("Đã cướp được trứng", "Egg stolen"), (egg.rarity or egg.name) .. Lg(" · đang bay về base", " · returning to base"))
                goHome()
                setStatus(Lg("Xong 1 trứng, tìm trứng tiếp...", "Egg done, finding the next one..."))
            elseif not state.stop then
                blacklist[egg.obj] = tick() + 60
                sigFail[egg.sig] = (sigFail[egg.sig] or 0) + 1
                if sigFail[egg.sig] >= 3 and not realSigs[egg.sig] then
                    cfg.FakeSigs[egg.sig] = true
                end
                setStatus(Lg("Đang tìm trứng khác...", "Looking for another egg..."))
            end
            state.current = nil
            state.phase = nil
        end

        local patrolIdx, streamIdx = 0, 0
        function H.findEgg(list)
            return pickBest(list, 1) or pickBest(list, 2) or pickBest(list, 3)
        end

        local function autoCycle()
            local root, hum = getRoot()
            if not root or not hum or hum.Health <= 0 then
                setStatus(Lg("Đang chờ nhân vật...", "Waiting for character..."))
                task.wait(1)
                return
            end
            if not home then
                home = root.Position
                refreshHomeLabel()
            end
            if holdingEgg() then
                goHome()
                return
            end
            local list = scanEggs(true)
            local egg = H.findEgg(list)
            -- trứng do client tạo ra theo từng đợt → quét lại nhiều lần trước khi kết luận
            local rescans = 0
            while not egg and rescans < 4 and not state.stop do
                rescans = rescans + 1
                setStatus(Lg("Đang quét toàn server tìm trứng...", "Scanning the whole server for eggs..."))
                task.wait(0.5)
                list = scanEggs(true)
                egg = H.findEgg(list)
            end
            if not egg then
                local others = {}
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= lp and p.Character then
                        local r = p.Character:FindFirstChild("HumanoidRootPart")
                        if r then others[#others + 1] = r.Position end
                    end
                end
                -- Map chỉ tải gần mình → ép tải khu vực quanh người chơi khác rồi quét lại
                if workspace.StreamingEnabled and #others > 0 then
                    setStatus(Lg("Chưa thấy trứng, đang tải map quanh người chơi khác...", "No eggs yet, loading the map around other players..."))
                    for _ = 1, math.min(3, #others) do
                        streamIdx = streamIdx % #others + 1
                        pcall(function() lp:RequestStreamAsync(others[streamIdx], 2) end)
                    end
                    task.wait(0.4)
                    list = scanEggs(true)
                    egg = H.findEgg(list)
                end
                -- Vẫn không có → bay tuần tra sang chỗ người chơi khác rồi quét lại
                if not egg and cfg.Patrol and #others > 0 and not state.stop then
                    patrolIdx = patrolIdx % #others + 1
                    setStatus((Lg("Không thấy trứng, bay tuần tra tới người chơi #%d...", "No eggs found, patrolling to player #%d...")):format(patrolIdx))
                    local spot = others[patrolIdx] + Vector3.new(0, 25, 0)
                    if H.lanePoint(spot) then
                        local e = patrolIdx % 2 == 0 and cfg.LaneA or cfg.LaneB
                        spot = Vector3.new(e[1], e[2] + 3, e[3])
                    end
                    flyTo(spot)
                    task.wait(0.6)
                    list = scanEggs(true)
                    egg = H.findEgg(list)
                end
            end
            if not egg then
                setStatus(Lg("Đang tìm trứng...", "Looking for eggs..."))
                task.wait(1)
                return
            end
            stealRun(egg)
        end

        task.spawn(function()
            while alive do
                task.wait(0.4)
                if cfg.AutoSteal and not state.busy then
                    state.busy = true
                    state.stop = false
                    local ok, err = pcall(autoCycle)
                    pcall(stopFlight)
                    state.phase = nil
                    state.busy = false
                    if not ok then
                        setStatus(Lg("Lỗi: ", "Error: ") .. tostring(err))
                        task.wait(1.5)
                    end
                end
            end
        end)

        local function manualSteal(egg)
            if state.busy then
                setStatus(Lg("Đang bận, bấm 'Dừng ngay' trước.", "Busy, press 'Stop now' first."))
                return
            end
            task.spawn(function()
                state.busy = true
                state.stop = false
                local ok, err = pcall(stealRun, egg)
                pcall(stopFlight)
                state.phase = nil
                state.busy = false
                if not ok then setStatus(Lg("Lỗi: ", "Error: ") .. tostring(err)) end
            end)
        end

        -- ═════════ Báo cáo chẩn đoán ═════════
        local function dumpReport()
            local list = scanEggs(true)
            local lines = {}
            local function add(s) lines[#lines + 1] = s end
            add(("[Steal An Egg] PlaceId=%s GameId=%s Streaming=%s Players=%d"):format(
                tostring(game.PlaceId), tostring(game.GameId), tostring(workspace.StreamingEnabled), #Players:GetPlayers()))
            add(("Instances=%d Prompts=%d BịLoạiVìBase=%d BịLoạiTrưngBày=%d TrứngTìmThấy=%d"):format(
                scanStats.total, scanStats.prompts, scanStats.excludedArea, scanStats.excludedDisplay or 0, #list))
            add("Lần chết gần nhất: " .. lastDeath)
            add("--- TRỨNG ---")
            for i, e in ipairs(list) do
                if i > 40 then break end
                add(("%d) %s | %s | kind=%s | rarity=%s | prompt=%s | info=%s"):format(
                    i, e.name, e.obj:GetFullName(), e.kind, tostring(e.rarity),
                    e.prompt and ((e.prompt.ActionText or "") .. "/" .. (e.prompt.ObjectText or "")) or "none", e.info:sub(1, 100)))
            end
            add("--- PROXIMITYPROMPT (30 đầu) ---")
            local pc = 0
            for _, d in ipairs(workspace:GetDescendants()) do
                if d:IsA("ProximityPrompt") then
                    pc = pc + 1
                    if pc <= 30 then
                        add(("%s | %s / %s | hold=%s"):format(d:GetFullName(), d.ActionText, d.ObjectText, tostring(d.HoldDuration)))
                    end
                end
            end
            add("--- OBJECT TÊN CÓ 'EGG' (25 đầu) ---")
            local ec = 0
            for _, d in ipairs(workspace:GetDescendants()) do
                if isEggName(d.Name) then
                    ec = ec + 1
                    if ec <= 25 then add(("%s | %s"):format(d.ClassName, d:GetFullName())) end
                end
            end
            add("--- WORKSPACE CON ---")
            for i, c in ipairs(workspace:GetChildren()) do
                if i > 60 then break end
                add(("%s (%s) con=%d"):format(c.Name, c.ClassName, #c:GetChildren()))
            end
            add("--- REMOTE LIÊN QUAN ---")
            local rc = 0
            pcall(function()
                for _, d in ipairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                    if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and hasAny(d.Name:lower(), { "egg", "steal", "pick", "hatch", "carry", "grab" }) then
                        rc = rc + 1
                        if rc <= 40 then add(d.ClassName .. " | " .. d:GetFullName()) end
                    end
                end
            end)
            local out = table.concat(lines, "\n")
            print(out)
            if setclipboard then pcall(setclipboard, out) end
            if writefile then pcall(writefile, "BananaOtter_EggReport.txt", out) end
            return list, out
        end

        -- ═════════ Giao diện ═════════
        local function resolveGuiParent()
            local candidates = {
                function() return gethui and gethui() end,
                function() return CoreGui end,
                function() return playerGui end,
            }
            for _, getter in ipairs(candidates) do
                local ok, parent = pcall(getter)
                if ok and parent then
                    local probe = Instance.new("Folder")
                    local okParent = pcall(function() probe.Parent = parent end)
                    local good = okParent and probe.Parent == parent
                    pcall(function() probe:Destroy() end)
                    if good then return parent end
                end
            end
            return playerGui
        end
        local guiParent = resolveGuiParent()
        for _, nm in ipairs({ "BananaOtterEgg", "BananaOtterEggHub" }) do
            local old = guiParent:FindFirstChild(nm)
            if old then old:Destroy() end
            local old2 = playerGui:FindFirstChild(nm)
            if old2 then old2:Destroy() end
        end

        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "BananaOtterEggHub"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.DisplayOrder = 999
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(ScreenGui) end end)
        ScreenGui.Parent = guiParent

        local espFolder = Instance.new("Folder")
        espFolder.Name = "Esp"
        espFolder.Parent = ScreenGui

        -- Thông báo kiểu Blox Fruits: thẻ sáng, logo, trượt vào từ phải, thanh thời gian, vuốt để tắt
        local ToastHolder = Instance.new("Frame")
        ToastHolder.Size = UDim2.new(0, 236, 1, -20)
        ToastHolder.Position = UDim2.new(1, -246, 0, 10)
        ToastHolder.BackgroundTransparency = 1
        ToastHolder.BorderSizePixel = 0
        ToastHolder.Parent = ScreenGui
        local toastLayout = Instance.new("UIListLayout", ToastHolder)
        toastLayout.Padding = UDim.new(0, 8)
        toastLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
        toastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom

        local ActiveToasts = {}
        toast = function(title, body, kind, duration)
            title, body = tostring(title or Lg("Thông báo", "Notice")), tostring(body or "")
            local dur = duration or 4
            local key = title .. "|" .. body
            for _, rec in ipairs(ActiveToasts) do
                if rec.key == key and rec.alive then
                    rec.count = rec.count + 1
                    rec.titleLbl.Text = title .. "  ×" .. rec.count
                    rec.restart(dur)
                    return
                end
            end
            while #ActiveToasts >= 4 do
                table.remove(ActiveToasts, 1).dismiss()
            end

            local col = Color3.fromRGB(255, 205, 40)
            if kind == "bad" or title:lower():find("chết") or title:lower():find("lỗi") or title:lower():find("died") or title:lower():find("error") then
                col = Color3.fromRGB(232, 78, 92)
            elseif kind == "mute" then
                col = Color3.fromRGB(140, 146, 160)
            end

            local wrap = Instance.new("Frame")
            wrap.Size = UDim2.new(0, 230, 0, 0)
            wrap.BackgroundTransparency = 1
            wrap.BorderSizePixel = 0
            wrap.Parent = ToastHolder

            local card, titleLbl, progFill = BO.toastCard(wrap, title, body, col)

            local rec = { key = key, count = 1, alive = true, titleLbl = titleLbl }
            local closed, token = false, 0

            local function dismiss()
                if closed then return end
                closed = true
                rec.alive = false
                for k, r in ipairs(ActiveToasts) do
                    if r == rec then table.remove(ActiveToasts, k) break end
                end
                TweenService:Create(card, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                    Position = UDim2.new(0, 340, 0, 0),
                }):Play()
                task.delay(0.2, function()
                    if wrap and wrap.Parent then
                        local c = TweenService:Create(wrap, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = UDim2.new(0, 230, 0, 0),
                        })
                        c:Play()
                        c.Completed:Wait()
                        wrap:Destroy()
                    end
                end)
            end

            local function startTimer(d)
                token = token + 1
                local my = token
                progFill.Size = UDim2.new(1, 0, 1, 0)
                TweenService:Create(progFill, TweenInfo.new(d, Enum.EasingStyle.Linear), {
                    Size = UDim2.new(0, 0, 1, 0),
                }):Play()
                task.delay(d, function()
                    if my == token then dismiss() end
                end)
            end

            rec.dismiss, rec.restart = dismiss, startTimer
            table.insert(ActiveToasts, rec)

            local dragging, startX, dragX = false, 0, 0
            local function isPointer(input)
                return input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1
            end
            card.InputBegan:Connect(function(input)
                if isPointer(input) then dragging, startX, dragX = true, input.Position.X, 0 end
            end)
            card.InputChanged:Connect(function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
                    dragX = math.max(0, input.Position.X - startX)
                    card.Position = UDim2.new(0, dragX, 0, 0)
                end
            end)
            card.InputEnded:Connect(function(input)
                if dragging and isPointer(input) then
                    dragging = false
                    if dragX > 50 or dragX < 6 then
                        dismiss()
                    else
                        TweenService:Create(card, TweenInfo.new(0.2, Enum.EasingStyle.Quad), { Position = UDim2.new(0, 0, 0, 0) }):Play()
                    end
                end
            end)

            TweenService:Create(wrap, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 304, 0, 74),
            }):Play()
            TweenService:Create(card, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = UDim2.new(0, 0, 0, 0),
            }):Play()
            startTimer(dur)
        end

        -- Nút tròn bật/tắt (luôn hiện trên màn hình)
        local BUBBLE_BASE, BUBBLE_BIG = 40, 46
        local ToggleBubble = Instance.new("TextButton")
        ToggleBubble.AnchorPoint = Vector2.new(0.5, 0.5)
        ToggleBubble.Size = UDim2.new(0, BUBBLE_BIG, 0, BUBBLE_BIG)
        ToggleBubble.Position = UDim2.new(0, 14 + BUBBLE_BASE / 2, 0.24, BUBBLE_BASE / 2)
        ToggleBubble.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ToggleBubble.BackgroundTransparency = 0.12
        ToggleBubble.Text = ""
        ToggleBubble.AutoButtonColor = false
        ToggleBubble.Active = true
        ToggleBubble.Draggable = true
        ToggleBubble.ZIndex = 50
        ToggleBubble.Parent = ScreenGui
        BO.corner(ToggleBubble, 40)

        local bubbleLogo = Instance.new("ImageLabel")
        bubbleLogo.AnchorPoint = Vector2.new(0.5, 0.5)
        bubbleLogo.Size = UDim2.new(1, -4, 1, -4)
        bubbleLogo.Position = UDim2.new(0.5, 0, 0.5, 0)
        bubbleLogo.BackgroundTransparency = 1
        bubbleLogo.ScaleType = Enum.ScaleType.Fit
        bubbleLogo.ZIndex = 51
        bubbleLogo.Parent = ToggleBubble
        bindLogo(bubbleLogo)

        local function setBubbleOpen(isOpen)
            local info = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            TweenService:Create(ToggleBubble, info, {
                BackgroundColor3 = isOpen and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(215, 218, 224),
        BackgroundTransparency = isOpen and 0.12 or 0.5
            }):Play()
            TweenService:Create(bubbleLogo, info, {
                Size = isOpen and UDim2.new(1, -4, 1, -4) or UDim2.new(1, -14, 1, -14),
            }):Play()
        end

        -- Cửa sổ chính
        local WIN_W, WIN_H = 560, 340
        local Main = Instance.new("Frame")
        Main.Name = "Window"
        Main.Size = UDim2.new(0, WIN_W, 0, WIN_H)
        Main.AnchorPoint = Vector2.new(0.5, 0.5)
        Main.Position = UDim2.new(0.5, 0, 0.5, 0)
        Main.BackgroundColor3 = GlassBg
        Main.BackgroundTransparency = 0.18
        Main.BorderSizePixel = 0
        Main.Active = true
        Main.Parent = ScreenGui
        BO.corner(Main, 8)
        BO.stroke(Main, BO.C.Line, 1)

        local hdr = BO.header(Main, { sub = "Steal An Egg  ·  v2.0  ·  Nghung Dev" })
        local TopBar, MinBtn, CloseBtn = hdr.bar, hdr.min, hdr.close
        TopBar.Active = true
        do
            local UIS = game:GetService("UserInputService")
            local dragging, startMouse, startPos = false, nil, nil
            local function isPointer(i)
                return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
            end
            TopBar.InputBegan:Connect(function(input)
                if isPointer(input) then
                    dragging, startMouse, startPos = true, input.Position, Main.Position
                    input.Changed:Connect(function()
                        if input.UserInputState == Enum.UserInputState.End then dragging = false end
                    end)
                end
            end)
            UIS.InputChanged:Connect(function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
                    or input.UserInputType == Enum.UserInputType.Touch) then
                    local d = input.Position - startMouse
                    local size = ScreenGui.AbsoluteSize
                    if size.X > 0 and size.Y > 0 then
                        Main.Position = UDim2.new(
                            math.clamp(startPos.X.Scale + d.X / size.X, 0.04, 0.96), 0,
                            math.clamp(startPos.Y.Scale + d.Y / size.Y, 0.04, 0.96), 0)
                    end
                end
            end)
        end

        local mainOpen = true
        local function openMain()
            mainOpen = true
            Main.Visible = true
            setBubbleOpen(true)
            TweenService:Create(Main, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0.18 }):Play()
        end
        local function minimizeMain()
            mainOpen = false
            setBubbleOpen(false)
            TweenService:Create(Main, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = 1 }):Play()
            task.wait(0.12)
            if not mainOpen then Main.Visible = false end
        end
        MinBtn.MouseButton1Click:Connect(minimizeMain)
        ToggleBubble.MouseButton1Click:Connect(function()
            if mainOpen then minimizeMain() else openMain() end
        end)

        local espMap = {}
        local function clearEsp()
            for obj, g in pairs(espMap) do
                pcall(function() g:Destroy() end)
                espMap[obj] = nil
            end
        end

        local function unloadScript()
            alive = false
            cfg.AutoSteal = false
            state.stop = true
            pcall(stopFlight)
            saveCfg()
            clearEsp()
            pcall(function() ScreenGui:Destroy() end)
            getgenv().BananaEggCleanup = nil
        end
        getgenv().BananaEggCleanup = unloadScript

        -- Bấm X hoặc "Tắt script" đều phải qua hộp xác nhận, không đóng thẳng
        local function askClose()
            BO.confirm(Main, {
                title = Lg("Tắt Banana Otter?", "Close Banana Otter?"),
                body = Lg("Script sẽ dừng hoàn toàn và giao diện được gỡ khỏi màn hình. Cấu hình hiện tại đã được lưu.",
                    "The script will stop completely and the interface will be removed. Your current settings have been saved."),
                yes = Lg("Tắt script", "Close script"),
                no = Lg("Huỷ", "Cancel"),
                danger = true,
                radius = 8,
                onYes = unloadScript,
            })
        end
        CloseBtn.MouseButton1Click:Connect(askClose)

        -- Cột trái: ô tìm kiếm + danh sách tab
        local SearchBox = Instance.new("TextBox")
        SearchBox.Size = UDim2.new(0, 150, 0, 28)
        SearchBox.Position = UDim2.new(0, 10, 0, 52)
        SearchBox.BackgroundColor3 = BO.C.Field
        SearchBox.BorderSizePixel = 0
        SearchBox.ClearTextOnFocus = false
        SearchBox.Text = ""
        SearchBox.TextColor3 = TextMain
        SearchBox.PlaceholderColor3 = TextSub
        SearchBox.Font = Enum.Font.Gotham
        SearchBox.TextSize = 11
        SearchBox.TextXAlignment = Enum.TextXAlignment.Left
        SearchBox.Parent = Main
        BO.corner(SearchBox, 6)
        do
            local searchPad = Instance.new("UIPadding", SearchBox)
            searchPad.PaddingLeft = UDim.new(0, 10)
            searchPad.PaddingRight = UDim.new(0, 8)
        end
        local searchStroke = BO.stroke(SearchBox, LineCol, 1)
        SearchBox.Focused:Connect(function() BO.tween(searchStroke, 0.12, { Color = Accent }) end)
        SearchBox.FocusLost:Connect(function() BO.tween(searchStroke, 0.12, { Color = LineCol }) end)
        onLang(function() SearchBox.PlaceholderText = Lg("Tìm mục hoặc tính năng...", "Search sections or features...") end)

        local Sidebar = Instance.new("ScrollingFrame")
        Sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
        Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
        Sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
        Sidebar.ScrollBarThickness = 0
        Sidebar.ClipsDescendants = true
        Sidebar.Size = UDim2.new(0, 150, 1, -128)
        Sidebar.Position = UDim2.new(0, 10, 0, 86)
        Sidebar.BackgroundColor3 = SideBg
        Sidebar.BackgroundTransparency = 0.35
        Sidebar.BorderSizePixel = 0
        Sidebar.Parent = Main
        BO.corner(Sidebar, 8)
        BO.stroke(Sidebar, LineCol, 1)
        local TabList = Sidebar
        do
            local lay = Instance.new("UIListLayout", Sidebar)
            lay.Padding = UDim.new(0, 2)
            lay.SortOrder = Enum.SortOrder.LayoutOrder
            local pad = Instance.new("UIPadding", Sidebar)
            pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 6), UDim.new(0, 6)
            pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 6), UDim.new(0, 6)
        end

        local PageArea = Instance.new("Frame")
        PageArea.Size = UDim2.new(1, -180, 1, -92)
        PageArea.Position = UDim2.new(0, 170, 0, 52)
        PageArea.BackgroundTransparency = 1
        PageArea.Parent = Main

        local StatusBar = BO.statusBar(Main, Lg("Sẵn sàng", "Ready"))
        statusLabel = StatusBar

        -- Tabs / trang / đăng ký tìm kiếm
        local tabs, tabOrder, pageInfo = {}, {}, {}
        local currentTab = nil

        local function selectTab(name)
            currentTab = name
            for n, info in pairs(tabs) do
                local on = (n == name)
                info.page.Visible = on
                info.mark.Visible = on
                BO.tween(info.btn, 0.14, { BackgroundTransparency = on and 0 or 1, TextColor3 = on and TextMain or TextSub })
            end
        end

        local function makeTab(name, label)
            local page = Instance.new("ScrollingFrame")
            page.Size = UDim2.new(1, 0, 1, 0)
            page.BackgroundTransparency = 1
            page.BorderSizePixel = 0
            page.ScrollBarThickness = 3
            page.ScrollBarImageColor3 = Accent
            page.ScrollBarImageTransparency = 0.3
            page.CanvasSize = UDim2.new(0, 0, 0, 0)
            page.AutomaticCanvasSize = Enum.AutomaticSize.Y
            page.Visible = false
            page.Parent = PageArea
            local pageLayout = Instance.new("UIListLayout", page)
            pageLayout.Padding = UDim.new(0, 6)
            pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
            Instance.new("UIPadding", page).PaddingBottom = UDim.new(0, 10)

            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 30)
            btn.BackgroundColor3 = RowBg
            btn.BackgroundTransparency = 1
            btn.BorderSizePixel = 0
            btn.AutoButtonColor = false
            btn.TextColor3 = TextSub
            btn.Font = Enum.Font.GothamMedium
            btn.TextSize = 12
            btn.TextXAlignment = Enum.TextXAlignment.Left
            btn.TextTruncate = Enum.TextTruncate.AtEnd
            btn.LayoutOrder = #tabOrder + 1
            btn.Parent = TabList
            BO.corner(btn, 10)
            Instance.new("UIPadding", btn).PaddingLeft = UDim.new(0, 28)
            BO.drawIcon(btn, name)
            onLang(function() btn.Text = txt(label) end)

            local mark = Instance.new("Frame")
            mark.Size = UDim2.new(0, 12, 1, 0) -- chỉ hiện phần cong bên trái của viền
            mark.Position = UDim2.new(0, -28, 0, 0)
            mark.BackgroundTransparency = 1
            mark.ClipsDescendants = true
            mark.Visible = false
            mark.Parent = btn
            do
                local ring = Instance.new("Frame")
                ring.Position = UDim2.new(0, 2, 0, 2)
                ring.Size = UDim2.new(0, 100, 1, -4)
                ring.BackgroundTransparency = 1
                ring.Parent = mark
                BO.corner(ring, 10)
                BO.stroke(ring, Color3.fromRGB(255, 205, 40), 2)
            end
            btn.MouseEnter:Connect(function()
                if not mark.Visible then BO.tween(btn, 0.1, { BackgroundTransparency = 0.55 }) end
            end)
            btn.MouseLeave:Connect(function()
                if not mark.Visible then BO.tween(btn, 0.1, { BackgroundTransparency = 1 }) end
            end)

            local info = { page = page, btn = btn, mark = mark, label = label, rows = {}, n = 0 }
            tabs[name] = info
            pageInfo[page] = info
            table.insert(tabOrder, name)
            btn.MouseButton1Click:Connect(function() selectTab(name) end)
            return page
        end

        local function register(parent, frame, key, isSection)
            local info = pageInfo[parent]
            if not info then return end
            info.n = info.n + 1
            frame.LayoutOrder = info.n
            table.insert(info.rows, { frame = frame, key = key, isSection = isSection })
        end

        local function applySearch()
            local q = string.lower(SearchBox.Text or "")
            q = (q:gsub("^%s+", ""):gsub("%s+$", ""))
            local firstVisible = nil
            for _, name in ipairs(tabOrder) do
                local info = tabs[name]
                local tabHit = (q == "") or (string.find(string.lower(txt(info.label)), q, 1, true) ~= nil)
                local any = false
                for _, e in ipairs(info.rows) do
                    local show
                    if q == "" then
                        show = true
                    elseif e.isSection then
                        show = false
                    else
                        show = tabHit or (string.find(string.lower(txt(e.key)), q, 1, true) ~= nil)
                    end
                    e.frame.Visible = show
                    if show and not e.isSection then any = true end
                end
                info.btn.Visible = (q == "") or any
                if info.btn.Visible and not firstVisible then firstVisible = name end
            end
            if firstVisible and (not currentTab or not tabs[currentTab].btn.Visible) then
                selectTab(firstVisible)
            end
        end
        SearchBox:GetPropertyChangedSignal("Text"):Connect(applySearch)

        -- Thành phần giao diện
        local function styleRow(row)
            row.BackgroundColor3 = RowBg
            row.BorderSizePixel = 0
            BO.corner(row, 6)
            return BO.stroke(row, LineCol, 1)
        end

        local function makeSection(parent, text)
            local f, lbl = BO.section(parent, "")
            onLang(function() lbl.Text = txt(text) end)
            register(parent, f, text, true)
            return lbl
        end

        local function rowLabel(row, text, w)
            local lbl = BO.label(row, "", 12, Enum.Font.Gotham, TextMain)
            lbl.Size = UDim2.new(1, w, 1, 0)
            lbl.Position = UDim2.new(0, 12, 0, 0)
            lbl.TextTruncate = Enum.TextTruncate.AtEnd
            onLang(function() lbl.Text = txt(text) end)
            return lbl
        end

        local function makeToggle(parent, text, defaultVal, cb)
            local state_ = defaultVal and true or false
            local row = BO.row(parent, 36, true)
            rowLabel(row, text, -62)
            local paint = BO.switch(row, state_)
            local function setState(v, silent)
                state_ = v and true or false
                paint(state_)
                if not silent then cb(state_) end
            end
            row.MouseButton1Click:Connect(function() setState(not state_) end)
            register(parent, row, text, false)
            return row, setState
        end

        local function makeCycleBtn(parent, prefix, options, currentIdx, cb, fmt)
    fmt = fmt or tostring
    local idx = currentIdx
    local row = BO.row(parent, 36, true)
    local leftLbl = BO.label(row, "", 12, Enum.Font.GothamBold, TextMain)
    leftLbl.Size = UDim2.new(1, -128, 1, 0)
    leftLbl.Position = UDim2.new(0, 12, 0, 0)
    leftLbl.TextTruncate = Enum.TextTruncate.AtEnd
    onLang(function() leftLbl.Text = T(prefix) end)
    local chip = BO.chip(row)
    local open = false
    local function paint() chip.Text = fmt(options[idx]) .. (open and "  v" or "  ›") end
    onLang(paint)
    row.MouseButton1Click:Connect(function()
        questState.Popup(row, T(prefix), function()
            local out = {}
            for i, v in ipairs(options) do
                out[#out + 1] = { fmt(v), function()
                    idx = i
                    paint()
                    cb(v)
                end, chosen = i == idx }
            end
            return out
        end, function(v) open = v paint() end)
    end)
end

local function makeActionBtn(parent, text, col, cb)
            local btn = BO.button(parent, "", col == RedCol and "danger" or "accent", 36)
            onLang(function() btn.Text = txt(text) end)
            btn.MouseButton1Click:Connect(function() cb(btn) end)
            register(parent, btn, text, false)
            return btn
        end

        local function makeInfoRow(parent, text, value)
            local row = BO.row(parent, 32, false)
            local left = BO.label(row, "", 12, Enum.Font.Gotham, TextSub)
            left.Size = UDim2.new(0.5, 0, 1, 0)
            left.Position = UDim2.new(0, 12, 0, 0)
            onLang(function() left.Text = txt(text) end)
            local right = BO.label(row, txt(value), 12, Enum.Font.GothamSemibold, Accent, Enum.TextXAlignment.Right)
            right.Size = UDim2.new(0.5, -12, 1, 0)
            right.Position = UDim2.new(0.5, 0, 0, 0)
            right.TextTruncate = Enum.TextTruncate.AtEnd
            register(parent, row, text, false)
            return right
        end

        local function makeInput(parent, text, placeholder, value, cb)
            local row = BO.row(parent, 36, false)
            rowLabel(row, text, -168)
            local box = Instance.new("TextBox")
            box.Size = UDim2.new(0, 146, 0, 24)
            box.AnchorPoint = Vector2.new(1, 0.5)
            box.Position = UDim2.new(1, -8, 0.5, 0)
            box.BackgroundColor3 = BO.C.Field
            box.BorderSizePixel = 0
            box.ClearTextOnFocus = false
            box.Text = value or ""
            box.TextColor3 = Accent
            box.PlaceholderColor3 = TextSub
            box.Font = Enum.Font.GothamSemibold
            box.TextSize = 11
            box.Parent = row
            BO.corner(box, 5)
            Instance.new("UIPadding", box).PaddingLeft = UDim.new(0, 8)
            onLang(function() box.PlaceholderText = txt(placeholder) end)
            box.FocusLost:Connect(function() cb(box.Text) end)
            register(parent, row, text, false)
            return box
        end

        local function indexOf(list, value, default)
            for i, v in ipairs(list) do
                if v == value then return i end
            end
            return default or 1
        end

        -- ═════════ Các tab ═════════
        local doNearReport, toggleLearn, showReport, reportBox, learnBtn
        local autoTab = makeTab("Auto", LL("Tự động", "Auto Steal"))
        local eggTab = makeTab("Eggs", LL("Trứng trong server", "Server eggs"))
        local filterTab = makeTab("Filter", LL("Bộ lọc", "Filters"))
        local setTab = makeTab("Settings", LL("Cài đặt", "Settings"))

        -- Tab Auto Steal
        makeSection(autoTab, LL("TỰ ĐỘNG", "AUTOMATION"))
        local _, setAutoState
        _, setAutoState = makeToggle(autoTab, LL("Tự động cướp trứng (bay tới lấy rồi về base)", "Auto Steal (fly to egg, return to base)"), false, function(v)
            cfg.AutoSteal = v
            if v then
                state.stop = false
                local root = getRoot()
                if root and not home then
                    home = root.Position
                    refreshHomeLabel()
                end
                setStatus(Lg("Bắt đầu...", "Starting..."))
            else
                state.stop = true
                setStatus(Lg("Đã tắt.", "Turned off."))
            end
        end)
        makeToggle(autoTab, LL("Tự ấp / đặt trứng khi về base", "Auto place / hatch eggs at base"), cfg.AutoDeposit, function(v)
            cfg.AutoDeposit = v
            saveCfg()
        end)
        makeSection(autoTab, LL("DI CHUYỂN", "MOVEMENT"))
        local speedOpts = { 40, 60, 90, 120, 160, 220, 300 }
        local heightOpts = { 3, 4, 6, 10 }
        makeCycleBtn(autoTab, LL("Tốc độ bay", "Flight speed"), speedOpts, indexOf(speedOpts, cfg.FlySpeed, 3), function(v)
            cfg.FlySpeed = v
            saveCfg()
        end, function(v) return v .. " studs/s" end)
        makeCycleBtn(autoTab, LL("Độ cao khi bay", "Flight height"), heightOpts, indexOf(heightOpts, cfg.FlyHeight, 2), function(v)
            cfg.FlyHeight = v
            saveCfg()
        end, function(v) return v .. " studs" end)
        makeSection(autoTab, LL("ĐƯỜNG TRỨNG (ĐỨNG Ở 2 ĐẦU ĐƯỜNG RỒI BẤM)", "EGG LANE (STAND AT EACH END AND PRESS)"))
        for _, v in ipairs({ { "LaneA", LL("Đặt ĐẦU đường tại đây", "Set lane START here") }, { "LaneB", LL("Đặt CUỐI đường tại đây", "Set lane END here") } }) do
            makeActionBtn(autoTab, v[2], Accent, function()
                local root = getRoot()
                if root then
                    local q = root.Position
                    cfg[v[1]] = { q.X, q.Y, q.Z }
                    saveCfg()
                    setStatus(Lg("Đã lưu: ", "Saved: ") .. txt(v[2]))
                end
            end)
        end
        local widthOpts = { 20, 35, 50, 80, 120 }
        makeCycleBtn(autoTab, LL("Bề rộng tính từ giữa đường", "Lane width from center"), widthOpts, indexOf(widthOpts, cfg.LaneWidth, 3), function(v)
            cfg.LaneWidth = v
            saveCfg()
        end, function(v) return v .. " studs" end)
        local walkOpts = { 0, 24, 40, 60, 90, 120 }
        makeCycleBtn(autoTab, LL("Tốc độ chạy", "Walk speed"), walkOpts, indexOf(walkOpts, cfg.WalkSpeed, 1), function(v)
            cfg.WalkSpeed = v
            saveCfg()
        end, function(v) return v == 0 and Lg("Mặc định", "Default") or tostring(v) end)
        do
            local original, hooked
            local conn
            conn = RunService.Heartbeat:Connect(function()
                if not alive then conn:Disconnect() end
                local c = lp.Character
                local hum = c and c:FindFirstChildOfClass("Humanoid")
                if not hum then return end
                if alive and cfg.WalkSpeed > 0 then
                    if hooked ~= hum then hooked, original = hum, hum.WalkSpeed end
                    hum.WalkSpeed = cfg.WalkSpeed
                elseif hooked == hum then
                    hum.WalkSpeed, hooked = original, nil
                end
            end)
        end
        makeSection(autoTab, LL("HỌC TRỨNG THẬT (NÊN LÀM 1 LẦN)", "LEARN REAL EGGS (DO ONCE)"))
        learnBtn = makeActionBtn(autoTab, LL("Bắt đầu học: tự tay lấy 1 quả trứng thật", "Start learning: grab one real egg by hand"), Accent, function()
            toggleLearn()
        end)
        makeSection(autoTab, LL("BASE", "BASE"))
        homeLabel = makeInfoRow(autoTab, LL("Vị trí base", "Base position"), Lg("chưa đặt", "not set"))
        makeActionBtn(autoTab, LL("Đặt base ở vị trí hiện tại", "Set base at current position"), Accent, function()
            local root = getRoot()
            if root then
                home = root.Position
                refreshHomeLabel()
                setStatus(Lg("Đã đặt base tại vị trí hiện tại.", "Base set at the current position."))
                toast(Lg("Đã đặt base", "Base set"), Lg("Sau khi lấy trứng, script sẽ bay về đây.", "After grabbing an egg, the script will fly back here."))
            end
        end)
        makeActionBtn(autoTab, LL("Dừng ngay", "Stop now"), RedCol, function()
            state.stop = true
            cfg.AutoSteal = false
            if setAutoState then setAutoState(false, true) end
            setStatus(Lg("Đã dừng.", "Stopped."))
        end)

        -- Tab Trứng trong server
        local headerLbl = makeSection(eggTab, LL("TRỨNG TRONG SERVER", "EGGS IN SERVER"))
        local eggESPToggle
        eggESPToggle = makeToggle(eggTab, LL("Hiện ESP trứng trên màn hình", "Show egg ESP on screen"), cfg.ESP, function(v)
            cfg.ESP = v
            saveCfg()
            if not v then clearEsp() end
        end)
        makeActionBtn(eggTab, LL("Quét lại ngay", "Rescan now"), Accent, function(btn)
            setStatus(Lg("Đang quét trứng...", "Scanning eggs..."))
            task.spawn(function() scanEggs(true) end)
        end)

        local listBox = Instance.new("Frame")
        listBox.Size = UDim2.new(1, -8, 0, 0)
        listBox.AutomaticSize = Enum.AutomaticSize.Y
        listBox.BackgroundTransparency = 1
        listBox.Parent = eggTab
        local listLayout = Instance.new("UIListLayout", listBox)
        listLayout.Padding = UDim.new(0, 5)
        listLayout.SortOrder = Enum.SortOrder.LayoutOrder
        register(eggTab, listBox, "trứng egg danh sách", false)

        local refreshList
        local function buildCard(e, order)
            local card = Instance.new("Frame")
            card.Size = UDim2.new(1, 0, 0, 60)
            card.LayoutOrder = order
            card.Parent = listBox
            styleRow(card)

            local nameLbl = Instance.new("TextLabel")
            nameLbl.Size = UDim2.new(1, -84, 0, 16)
            nameLbl.Position = UDim2.new(0, 10, 0, 5)
            nameLbl.BackgroundTransparency = 1
            nameLbl.Text = e.name .. (e.rarity and ("  [" .. e.rarity .. "]") or "")
            nameLbl.TextColor3 = rarityColor(e.rarity):Lerp(Color3.new(0, 0, 0), 0.35)
            nameLbl.Font = Enum.Font.GothamBold
            nameLbl.TextSize = 12
            nameLbl.TextXAlignment = Enum.TextXAlignment.Left
            nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
            nameLbl.Parent = card

            local infoLbl = Instance.new("TextLabel")
            infoLbl.Size = UDim2.new(1, -84, 0, 14)
            infoLbl.Position = UDim2.new(0, 10, 0, 23)
            infoLbl.BackgroundTransparency = 1
            infoLbl.Text = (e.info ~= "" and e.info) or Lg("(không có thông tin pet/size trên trứng)", "(no pet/size info on this egg)")
            infoLbl.TextColor3 = TextSub
            infoLbl.Font = Enum.Font.Gotham
            infoLbl.TextSize = 10
            infoLbl.TextXAlignment = Enum.TextXAlignment.Left
            infoLbl.TextTruncate = Enum.TextTruncate.AtEnd
            infoLbl.Parent = card

            local root = getRoot()
            local dist = root and math.floor((root.Position - e.pos).Magnitude) or 0
            local tag = (e.kind == "steal") and Lg("có nút lấy", "has take button") or Lg("không rõ (chưa chắc lấy được)", "unclear (may not be takeable)")
            if e.moving then tag = Lg("đang di chuyển (có người cầm)", "moving (someone is carrying it)")
            elseif e.nearPlayer then tag = Lg("gần người chơi (bỏ qua)", "near a player (skipped)")
            elseif realSigs[e.sig] then tag = Lg("trứng thật (đã lấy được)", "real egg (grabbed before)") end
            local metaLbl = Instance.new("TextLabel")
            metaLbl.Size = UDim2.new(1, -84, 0, 14)
            metaLbl.Position = UDim2.new(0, 10, 0, 40)
            metaLbl.BackgroundTransparency = 1
            metaLbl.Text = ("%d studs · %s"):format(dist, tag)
            metaLbl.TextColor3 = (e.kind == "steal") and Accent or Color3.fromRGB(200, 140, 90)
            metaLbl.Font = Enum.Font.GothamMedium
            metaLbl.TextSize = 10
            metaLbl.TextXAlignment = Enum.TextXAlignment.Left
            metaLbl.TextTruncate = Enum.TextTruncate.AtEnd
            metaLbl.Parent = card

            local go = BO.button(card, Lg("Lấy", "Take"), "accent", 24)
            go.Size = UDim2.new(0, 66, 0, 24)
            go.Position = UDim2.new(1, -74, 0, 6)
            go.TextSize = 11
            go.MouseButton1Click:Connect(function()
                manualSteal(e)
            end)

            local fake = BO.button(card, Lg("Trứng giả", "Fake egg"), "danger", 22)
            fake.Size = UDim2.new(0, 66, 0, 22)
            fake.Position = UDim2.new(1, -74, 0, 33)
            fake.TextSize = 10
            fake.MouseButton1Click:Connect(function()
                cfg.FakeSigs[e.sig] = true
                saveCfg()
                toast(Lg("Đã loại", "Excluded"), Lg("Các trứng cùng loại này sẽ bị bỏ qua.", "Eggs of this kind will be ignored."))
                task.spawn(function() pcall(refreshList) end)
            end)
        end

        local function updateEsp(list)
            local current = {}
            for _, e in ipairs(list) do current[e.obj] = e end
            for obj, g in pairs(espMap) do
                if not current[obj] or not obj.Parent then
                    pcall(function() g:Destroy() end)
                    espMap[obj] = nil
                end
            end
            local root = getRoot()
            for obj, e in pairs(current) do
                local g = espMap[obj]
                local part = firstPart(obj)
                if part then
                    if not g then
                        g = Instance.new("BillboardGui")
                        g.Size = UDim2.fromOffset(190, 38)
                        g.StudsOffset = Vector3.new(0, 3, 0)
                        g.AlwaysOnTop = true
                        g.Adornee = part
                        g.Parent = espFolder
                        local t = Instance.new("TextLabel")
                        t.Name = "T"
                        t.Size = UDim2.new(1, 0, 1, 0)
                        t.BackgroundTransparency = 1
                        t.Font = Enum.Font.GothamBold
                        t.TextSize = 12
                        t.TextStrokeTransparency = 0.3
                        t.TextWrapped = true
                        t.Parent = g
                        espMap[obj] = g
                    end
                    local t = g:FindFirstChild("T")
                    if t then
                        local d = root and math.floor((root.Position - e.pos).Magnitude) or 0
                        t.Text = ("%s%s\n%d studs"):format(e.name, e.rarity and (" [" .. e.rarity .. "]") or "", d)
                        t.TextColor3 = rarityColor(e.rarity)
                    end
                end
            end
        end

        refreshList = function()
            local list = scanEggs(true)
            local shown = {}
            for _, e in ipairs(list) do
                if eggMatchesFilter(e) then shown[#shown + 1] = e end
            end
            local root = getRoot()
            for _, e in ipairs(shown) do
                e.dist = root and (root.Position - e.pos).Magnitude or 0
            end
            table.sort(shown, function(a, b)
                if a.rank ~= b.rank then return a.rank > b.rank end
                return a.dist < b.dist
            end)

            for _, c in ipairs(listBox:GetChildren()) do
                if not c:IsA("UIListLayout") then c:Destroy() end
            end

            local steal, loose = 0, 0
            for _, e in ipairs(list) do
                if e.kind == "steal" then steal = steal + 1 else loose = loose + 1 end
            end
            headerLbl.Text = (Lg("TRỨNG TRONG SERVER: %d  (LẤY ĐƯỢC: %d, KHÔNG RÕ: %d)", "EGGS IN SERVER: %d  (TAKEABLE: %d, UNCLEAR: %d)")):format(#list, steal, loose)

            if #shown == 0 then
                local msg = Instance.new("TextLabel")
                msg.Size = UDim2.new(1, 0, 0, 90)
                msg.BackgroundTransparency = 1
                msg.TextColor3 = TextSub
                msg.Font = Enum.Font.Gotham
                msg.TextSize = 11
                msg.TextWrapped = true
                msg.TextXAlignment = Enum.TextXAlignment.Left
                msg.TextYAlignment = Enum.TextYAlignment.Top
                if #list == 0 then
                    msg.Text = Lg("Không thấy trứng nào ngoài base người chơi.\n", "No eggs found outside player bases.\n")
                        .. (workspace.StreamingEnabled and Lg("Game bật StreamingEnabled nên trứng ở xa chưa tải, hãy bay lại gần các biome rồi bấm 'Quét lại'.\n", "StreamingEnabled is on, so distant eggs are not loaded yet. Fly closer to the biomes, then press 'Rescan'.\n") or "")
                        .. Lg("Vào tab Cài đặt bấm 'Xuất báo cáo quét' rồi gửi nội dung đã copy để chỉnh đúng tên trứng của game.", "Open the Settings tab, press 'Export scan report', then send the copied text so the egg names can be tuned for this game.")
                else
                    msg.Text = Lg("Có trứng nhưng bị bộ lọc độ hiếm / từ khóa loại hết. Vào tab Bộ lọc để bỏ chọn.", "Eggs exist, but the rarity / keyword filter excluded them all. Open the Filters tab to adjust.")
                end
                msg.LayoutOrder = 1
                msg.Parent = listBox
            else
                for i, e in ipairs(shown) do
                    if i > 40 then break end
                    buildCard(e, i)
                end
            end
            if cfg.ESP then updateEsp(shown) end
        end

        task.spawn(function()
            while alive do
                task.wait(2.5)
                local onEggTab = currentTab == "Eggs" and mainOpen
                if onEggTab or cfg.ESP then
                    local ok, err = pcall(refreshList)
                    if not ok then setStatus(Lg("Lỗi quét: ", "Scan error: ") .. tostring(err)) end
                end
            end
        end)
        tabs["Eggs"].btn.MouseButton1Click:Connect(function()
            task.spawn(function() pcall(refreshList) end)
        end)

        -- Tab Bộ lọc
        makeSection(filterTab, LL("ĐỘ HIẾM MUỐN LẤY (KHÔNG CHỌN = XỊN NHẤT)", "RARITIES TO TAKE (NONE SELECTED = BEST FIRST)"))
        for i = #cfg.RarityOrder, 1, -1 do
            local rname = cfg.RarityOrder[i]
            local key = rname:lower()
            makeToggle(filterTab, rname, cfg.Wanted[key] == true, function(v)
                cfg.Wanted[key] = v or nil
                saveCfg()
            end)
        end
        makeSection(filterTab, LL("TỪ KHÓA TRỨNG / PET", "EGG / PET KEYWORDS"))
        makeInput(filterTab, LL("Từ khóa (cách nhau bằng dấu phẩy)", "Keywords (comma separated)"), LL("vd: dragon, gold", "e.g. dragon, gold"), cfg.Keyword, function(txt)
            cfg.Keyword = txt
            saveCfg()
        end)
        makeSection(filterTab, LL("AN TOÀN (MẶC ĐỊNH CHỈ LẤY TRỨNG CÓ NÚT STEAL/PICK)", "SAFETY (BY DEFAULT ONLY EGGS WITH A STEAL/PICK BUTTON)"))
        makeToggle(filterTab, LL("Cho phép lấy trứng 'không rõ' (liều)", "Allow 'unclear' eggs (risky)"), cfg.AllowLoose, function(v)
            cfg.AllowLoose = v
            saveCfg()
        end)

        -- Tab Cài đặt
        makeSection(setTab, LL("NGÔN NGỮ", "LANGUAGE"))
        do
            local langOpts = { "vi", "en" }
            makeCycleBtn(setTab, LL("Ngôn ngữ giao diện", "Interface language"), langOpts, indexOf(langOpts, cfg.Language, 1), function(v)
                cfg.Language = v
                saveCfg()
                LangRefresh()
            end, function(v) return v == "en" and "English" or "Tiếng Việt" end)
        end
        makeSection(setTab, LL("CHẨN ĐOÁN", "DIAGNOSTICS"))
        makeActionBtn(setTab, LL("Xuất báo cáo quét (copy)", "Export scan report (copy)"), Accent, function()
            setStatus(Lg("Đang quét...", "Scanning..."))
            task.spawn(function()
                local ok, list, outText = pcall(dumpReport)
                if ok then
                    if showReport then showReport(outText, true) end
                    setStatus((Lg("Đã quét %d trứng%s", "Scanned %d eggs%s")):format(#list, setclipboard and Lg(", đã copy báo cáo vào clipboard.", ", report copied to clipboard.") or Lg(", xem F9 để lấy báo cáo.", ", see F9 for the report.")))
                    toast(Lg("Đã xuất báo cáo", "Report exported"), setclipboard and Lg("Dán báo cáo gửi lại để chỉnh đúng game.", "Paste the report and send it back to tune the script for this game.") or Lg("Mở F9 / file BananaOtter_EggReport.txt", "Open F9 / the file BananaOtter_EggReport.txt"))
                else
                    setStatus(Lg("Lỗi báo cáo: ", "Report error: ") .. tostring(list))
                end
            end)
        end)
        makeActionBtn(setTab, LL("Quét quanh tôi (đứng cạnh trứng thật)", "Scan around me (stand next to a real egg)"), Accent, function()
            task.spawn(function() pcall(doNearReport) end)
        end)
        reportBox = Instance.new("TextBox")
        reportBox.Size = UDim2.new(1, -8, 0, 130)
        reportBox.BackgroundColor3 = RowBg
        reportBox.BorderSizePixel = 0
        reportBox.ClearTextOnFocus = false
        reportBox.MultiLine = true
        reportBox.TextWrapped = true
        reportBox.Text = Lg("(Báo cáo sẽ hiện ở đây, nhấn giữ để chọn và copy nếu clipboard không chạy)", "(The report will appear here. Press and hold to select and copy if the clipboard does not work)")
        onLang(function()
            if reportBox.Text == "(Báo cáo sẽ hiện ở đây, nhấn giữ để chọn và copy nếu clipboard không chạy)" or reportBox.Text == "(The report will appear here. Press and hold to select and copy if the clipboard does not work)" then reportBox.Text = Lg("(Báo cáo sẽ hiện ở đây, nhấn giữ để chọn và copy nếu clipboard không chạy)", "(The report will appear here. Press and hold to select and copy if the clipboard does not work)") end
        end)
        reportBox.TextColor3 = TextSub
        reportBox.Font = Enum.Font.Code
        reportBox.TextSize = 10
        reportBox.TextXAlignment = Enum.TextXAlignment.Left
        reportBox.TextYAlignment = Enum.TextYAlignment.Top
        reportBox.Parent = setTab
        Instance.new("UICorner", reportBox).CornerRadius = UDim.new(0, 6)
        local rbPad = Instance.new("UIPadding", reportBox)
        rbPad.PaddingLeft = UDim.new(0, 6)
        rbPad.PaddingTop = UDim.new(0, 4)
        register(setTab, reportBox, "báo cáo report", false)
        makeActionBtn(setTab, LL("Xóa danh sách trứng giả đã học", "Clear learned fake eggs"), Accent, function()
            cfg.FakeSigs = {}
            realSigs, sigFail = {}, {}
            saveCfg()
            toast(Lg("Đã xóa", "Cleared"), Lg("Script sẽ quét lại từ đầu.", "The script will rescan from scratch."))
        end)
        makeInfoRow(setTab, "PlaceId", tostring(game.PlaceId))
        makeInfoRow(setTab, "GameId", tostring(game.GameId))
        makeInfoRow(setTab, LL("Phiên bản", "Version"), "v2.0")
        makeInfoRow(setTab, LL("Tác giả", "Author"), "Nghung")
        makeSection(setTab, LL("NGUY HIỂM", "DANGER ZONE"))
        makeActionBtn(setTab, LL("Tắt script", "Close script"), RedCol, function()
            askClose()
        end)

        langHooks[#langHooks + 1] = function()
            if refreshList then task.spawn(pcall, refreshList) end
            refreshHomeLabel()
        end
        selectTab("Auto")
        refreshHomeLabel()
        setStatus((Lg("Sẵn sàng. Đứng ở base rồi bật Tự động cướp trứng. (PlaceId %s)", "Ready. Stand at your base, then turn on Auto Steal. (PlaceId %s)")):format(tostring(game.PlaceId)))
        toast(Lg("Đã tải xong", "Loaded"), Lg("Bấm nút tròn để ẩn / hiện bảng điều khiển.", "Press the round button to hide / show the panel."))

        local function hookCharacter(char)
            local hum = char:WaitForChild("Humanoid", 10)
            if not hum then return end
            hum.Died:Connect(function()
                local r = char:FindFirstChild("HumanoidRootPart")
                local pos = r and r.Position or Vector3.zero
                local threats = describeThreats(pos)
                local egg = state.current
                lastDeath = (Lg("[%s] Y=%d%s, gần: %s", "[%s] Y=%d%s, near: %s")):format(
                    state.phase or Lg("không trong lúc bay", "not in flight"), math.floor(pos.Y),
                    egg and (Lg(", trứng ", ", egg ") .. egg.name) or "", threats ~= "" and threats or Lg("không thấy quái/người", "no mobs/players seen"))
                if egg then blacklist[egg.obj] = tick() + 180 end
                pcall(stopFlight)
                setStatus(Lg("Đã chết ", "Died ") .. lastDeath)
                toast(Lg("Nhân vật đã chết", "Character died"), lastDeath)
                print("[BananaOtter][Egg] chết: " .. lastDeath)
            end)
        end
        if lp.Character then task.spawn(hookCharacter, lp.Character) end
        lp.CharacterAdded:Connect(hookCharacter)

        -- ═════════ Quét quanh người chơi + chế độ học ═════════
        showReport = function(text, alreadyCopied)
            if reportBox then
                reportBox.Text = text
                reportBox.TextColor3 = TextMain
            end
            if not alreadyCopied then
                if setclipboard then pcall(setclipboard, text) end
                if writefile then pcall(writefile, "BananaOtter_EggReport.txt", text) end
            end
        end

        local function describeObj(o, rootPos)
            local line = ("%s | %s"):format(o.ClassName, o:GetFullName())
            local ok, extra = pcall(function()
                local bits = {}
                if o:IsA("ProximityPrompt") then
                    bits[#bits + 1] = ("prompt[%s/%s hold=%s on=%s dist=%s]"):format(o.ActionText, o.ObjectText, tostring(o.HoldDuration), tostring(o.Enabled), tostring(o.MaxActivationDistance))
                end
                for k, v in pairs(o:GetAttributes()) do
                    local tv = type(v)
                    if tv == "string" or tv == "number" or tv == "boolean" then bits[#bits + 1] = k .. "=" .. tostring(v) end
                    if #bits > 8 then break end
                end
                if o:IsA("TextLabel") and o.Text ~= "" then bits[#bits + 1] = "text=" .. cleanText(o.Text):sub(1, 50) end
                if o:IsA("BasePart") and rootPos then bits[#bits + 1] = ("d=%d"):format(math.floor((o.Position - rootPos).Magnitude)) end
                return table.concat(bits, "; ")
            end)
            if ok and extra ~= "" then line = line .. " | " .. extra end
            return line
        end

        doNearReport = function()
            local root = getRoot()
            if not root then setStatus(Lg("Chưa có nhân vật.", "No character yet.")) return end
            local lines = { ("[QUÉT QUANH TÔI] PlaceId=%s Streaming=%s pos=%d,%d,%d"):format(
                tostring(game.PlaceId), tostring(workspace.StreamingEnabled), math.floor(root.Position.X), math.floor(root.Position.Y), math.floor(root.Position.Z)) }
            local params = OverlapParams.new()
            local parts = workspace:GetPartBoundsInRadius(root.Position, 30, params)
            local seen, items = {}, {}
            for _, pt in ipairs(parts) do
                if not (lp.Character and pt:IsDescendantOf(lp.Character)) then
                    local top = pt
                    for _ = 1, 2 do
                        if top.Parent and top.Parent ~= workspace and top.Parent:IsA("Model") then top = top.Parent end
                    end
                    if not seen[top] then
                        seen[top] = true
                        items[#items + 1] = { o = top, d = (pt.Position - root.Position).Magnitude }
                    end
                end
            end
            table.sort(items, function(a, b) return a.d < b.d end)
            lines[#lines + 1] = "--- OBJECT GẦN NHẤT (30 studs) ---"
            for i, it in ipairs(items) do
                if i > 30 then break end
                lines[#lines + 1] = ("%d) d=%d %s"):format(i, math.floor(it.d), describeObj(it.o, root.Position))
                local c = 0
                for _, d in ipairs(it.o:GetDescendants()) do
                    if d:IsA("ProximityPrompt") or d:IsA("ClickDetector") or d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("TextLabel") then
                        c = c + 1
                        if c <= 6 then lines[#lines + 1] = "      - " .. describeObj(d, root.Position) end
                    end
                end
            end
            lines[#lines + 1] = "--- PROXIMITYPROMPT TRONG 60 STUDS ---"
            local n = 0
            local all = workspace:GetDescendants()
            for i = 1, #all do
                local d = all[i]
                if d:IsA("ProximityPrompt") then
                    local par = d.Parent
                    local pos = par and ((par:IsA("BasePart") and par.Position) or (par:IsA("Attachment") and par.WorldPosition))
                    if pos and (pos - root.Position).Magnitude < 60 then
                        n = n + 1
                        if n <= 25 then lines[#lines + 1] = describeObj(d, root.Position) end
                    end
                end
                if i % 4000 == 0 then task.wait() end
            end
            lines[#lines + 1] = "Lần chết gần nhất: " .. lastDeath
            local out = table.concat(lines, "\n")
            print(out)
            showReport(out)
            setStatus(Lg("Đã quét quanh bạn", "Scanned around you") .. (setclipboard and Lg(", đã copy vào clipboard.", ", copied to clipboard.") or Lg(", xem trong tab Cài đặt.", ", see the Settings tab.")))
            toast(Lg("Đã quét quanh bạn", "Scanned around you"), setclipboard and Lg("Đã copy, dán gửi lại cho mình.", "Copied, paste it and send it back.") or Lg("Mở tab Cài đặt để copy.", "Open the Settings tab to copy."))
        end

        local learn = { on = false, untilT = 0, snap = {}, hadEgg = false, got = false, log = {} }

        langHooks[#langHooks + 1] = function()
            if learnBtn then
                learnBtn.Text = learn.on and Lg("Đang học... bấm để dừng", "Learning... press to stop")
                    or Lg("Bắt đầu học: tự tay lấy 1 quả trứng thật", "Start learning: grab one real egg by hand")
            end
        end

        local function takeSnapshot()
            local root = getRoot()
            local snap = {}
            if not root then return snap end
            local parts = workspace:GetPartBoundsInRadius(root.Position, 45, OverlapParams.new())
            for _, pt in ipairs(parts) do
                if not (lp.Character and pt:IsDescendantOf(lp.Character)) then
                    local top = pt
                    for _ = 1, 2 do
                        if top.Parent and top.Parent ~= workspace and top.Parent:IsA("Model") then top = top.Parent end
                    end
                    if not snap[top] then
                        local keys, sigs = {}, {}
                        for _, d in ipairs(top:GetDescendants()) do
                            if d:IsA("ProximityPrompt") and #keys < 4 then
                                keys[#keys + 1] = d.ActionText .. "|" .. d.ObjectText
                                local o = H.resolvePromptObj(d)
                                if o then sigs[#sigs + 1] = H.structSig(o) end
                            end
                        end
                        snap[top] = { path = top:GetFullName(), cls = top.ClassName, keys = keys, sigs = sigs }
                    end
                end
            end
            return snap
        end

        local function finishLearn(reason)
            learn.on = false
            if learnBtn then learnBtn.Text = Lg("Bắt đầu học: tự tay lấy 1 quả trứng thật", "Start learning: grab one real egg by hand") end
            local out = "[HỌC TRỨNG] " .. reason .. "\n" .. table.concat(learn.log, "\n") .. "\nLần chết gần nhất: " .. lastDeath
            showReport(out)
            saveCfg()
            toast(Lg("Kết thúc học", "Learning finished"), reason)
        end

        toggleLearn = function()
            if learn.on then
                finishLearn(Lg("Đã dừng thủ công.", "Stopped manually."))
                return
            end
            learn.on = true
            learn.got = false
            learn.log = {}
            learn.hadEgg = holdingEgg()
            learn.untilT = tick() + 180
            learn.snap = takeSnapshot()
            if learnBtn then learnBtn.Text = Lg("Đang học... bấm để dừng", "Learning... press to stop") end
            setStatus(Lg("Đang học: hãy bay tới 1 quả trứng thật và TỰ BẤM lấy nó.", "Learning: fly to a real egg and grab it YOURSELF."))
            toast(Lg("Chế độ học", "Learning mode"), Lg("Tự tay lấy 1 quả trứng thật trong vòng 3 phút.", "Grab one real egg by hand within 3 minutes."))
        end

        pcall(function()
            game:GetService("ProximityPromptService").PromptTriggered:Connect(function(prompt, who)
                if not learn.on or who ~= lp then return end
                local key = prompt.ActionText .. "|" .. prompt.ObjectText
                cfg.LearnedPrompts[key] = true
                if not GENERIC_ACTIONS[prompt.ActionText:lower()] then cfg.LearnedActions[prompt.ActionText] = true end
                pcall(function()
                    local o = H.resolvePromptObj(prompt)
                    if o then cfg.LearnedObjSigs[H.structSig(o)] = true end
                end)
                saveCfg()
                learn.log[#learn.log + 1] = "Đã học nút: " .. key .. " | " .. prompt:GetFullName()
                toast(Lg("Đã học nút lấy", "Take button learned"), key)
            end)
        end)

        task.spawn(function()
            while alive do
                task.wait(0.5)
                if learn.on then
                    if tick() > learn.untilT then
                        finishLearn(Lg("Hết 3 phút, chưa thấy lấy được trứng.", "3 minutes are up, no egg was grabbed."))
                    else
                        local h = holdingEgg()
                        if h and not learn.hadEgg then
                            -- Vừa cầm trứng: ghi lại các object biến mất khỏi vùng quanh bạn
                            for obj, info in pairs(learn.snap) do
                                local gone = (not obj.Parent) or (lp.Character and obj:IsDescendantOf(lp.Character))
                                if gone then
                                    learn.log[#learn.log + 1] = ("Trứng đã lấy: %s | %s | nút: %s"):format(info.cls, info.path, table.concat(info.keys, " ; "))
                                    for _, k in ipairs(info.keys) do
                                        cfg.LearnedPrompts[k] = true
                                        local act = k:match("^(.-)|")
                                        if act and not GENERIC_ACTIONS[act:lower()] then cfg.LearnedActions[act] = true end
                                    end
                                    for _, sg in ipairs(info.sigs or {}) do cfg.LearnedObjSigs[sg] = true end
                                end
                            end
                            learn.got = true
                            finishLearn(Lg("Đã lấy được trứng, script đã học nút lấy. Giờ bật Tự động cướp trứng.", "Egg grabbed, the take button was learned. Now turn on Auto Steal."))
                        end
                        learn.hadEgg = h
                        if learn.on then
                            local ok, snap = pcall(takeSnapshot)
                            if ok and next(snap) then learn.snap = snap end
                        end
                    end
                end
            end
        end)
        end)
        if not __okEgg then warn("[BananaOtter][StealAnEgg] " .. tostring(__errEgg)) end
    end
    return
end
-- ═══════════ HẾT ROUTER · code Blox Fruits gốc ═══════════


local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local stopTween, holdPosition, moveTo

-- Chống AFK: ưu tiên tắt tín hiệu Idled, không giả lập bấm (bấm giả làm điện thoại mất nút)
do
    local enabled, muted, fallback = false, {}, nil
    function BO.setAntiAFK(on)
        on = on and true or false
        if on == enabled then return end
        enabled = on
        if on then
            pcall(function()
                for _, c in ipairs(getconnections(player.Idled)) do
                    c:Disable()
                    muted[#muted + 1] = c
                end
            end)
            if #muted == 0 then
                fallback = player.Idled:Connect(function()
                    pcall(function()
                        VirtualUser:CaptureController()
                        VirtualUser:ClickButton2(Vector2.new())
                    end)
                end)
            end
        else
            if fallback then fallback:Disconnect() fallback = nil end
            for _, c in ipairs(muted) do pcall(function() c:Enable() end) end
            muted = {}
        end
    end
    BO.setAntiAFK(true)
end

if getgenv().BO_Unload then pcall(getgenv().BO_Unload) end
getgenv().NghungConfig = {
    AutoV3 = false,
    AutoV4 = false,
    CyborgFist = false,
    AntiAFK = true,
    AutoFarm = false,
    AutoAcceptQuest = true,
    AutoStats = false,
    StatPriority = "Melee",
    StatAmount = 3,
    FastAttack = true,
    AutoClick = false,
    BringMob = true,
    FindFruit = false,
    AutoRandomFruit = false,
    RandomMode = "beli",
    AttackCooldown = 0.15,
    ReachRadius = 70,
    FarmHeight = 25,
    HeightV2 = false,
    AutoChest = false,
    TweenSpeed = 240,
    WeaponType = "Melee",
    BringDistance = 350,
    Language = "vi",
    Notifications = true,
    FruitESP = false,
    AutoStoreFruit = false,
    AttackSpeed = 2,
    UiSize = 2,
    PlayerESP = false,
    IslandESP = false,
    ChestESP = false,
    FlowerESP = false,
    BerryESP = false,
    EspRange = 3000,      -- 0 = không giới hạn khoảng cách
    EspInterval = 0.5,    -- giây giữa 2 lần cập nhật ESP (càng lớn càng nhẹ)
    FixLag = false,
    FixLagHard = false,
    WalkSpeed = 16,
    JumpBoost = 0,
    StatList = {}, Team = "", StopBtn = false, Noclip = false,
    FruitSkills = false, FruitExtra = true, NoAnim = true, AuraVolcano = false, AttackDelay = 5,
    AutoBuso = true, AutoKen = false, AutoDodge = false, LowHpFly = false, LowHpPct = 40, TpHeightY = 800,
    SafeItem = false, UsePortal = false, CastleGates = true, BringCount = 2, FastFly = false, FastFlySpeed = 350,
    HopRegion = "Any", HopDelay = 10, RandomHop = false,
}

local SaveFile = "BananaOtter_Config_v1.json"
local SAVE_KEYS = {
    "AutoV3", "AutoV4", "CyborgFist", "AntiAFK",
    "AutoFarm", "AutoAcceptQuest", "AutoStats", "StatPriority", "FastAttack", "BringMob", "AutoClick", 
    "FindFruit", "AutoRandomFruit", "RandomMode", "ReachRadius", "FarmHeight", "HeightV3", "WeaponType",
    "Language", "Notifications", "FruitESP", "AutoStoreFruit",
    "AttackSpeed", "AutoChest", "HeightV2", "HeightV3", "UiSize", "TweenSpeed",
    "PlayerESP", "IslandESP", "ChestESP", "FlowerESP", "BerryESP", "EspRange", "EspInterval", "FixLag", "FixLagHard", "WalkSpeed", "JumpBoost",
    "StatList", "Team", "StopBtn", "Noclip", "FruitSkills", "FruitExtra", "NoAnim", "AuraVolcano", "AttackDelay",
    "AutoBuso", "AutoKen", "AutoDodge", "LowHpFly", "LowHpPct", "TpHeightY", "SafeItem", "UsePortal", "CastleGates",
    "BringCount", "FastFly", "FastFlySpeed", "HopRegion", "HopDelay", "RandomHop"
}

local function loadSavedConfig()
    local ok, raw = pcall(function()
        if isfile and readfile and isfile(SaveFile) then
            return readfile(SaveFile)
        end
        return nil
    end)
    if not ok or type(raw) ~= "string" then return end
    local dok, data = pcall(function()
        return game:GetService("HttpService"):JSONDecode(raw)
    end)
    if not dok or type(data) ~= "table" then return end
    local cfg = getgenv().NghungConfig
    for _, key in ipairs(SAVE_KEYS) do
        local v = data[key]
        if v ~= nil and type(v) == type(cfg[key]) then
            cfg[key] = v
        end
    end
    if cfg.Language ~= "vi" and cfg.Language ~= "en" then
        cfg.Language = "vi"
    end
end
loadSavedConfig()
do
    local cfg = getgenv().NghungConfig
    cfg.AutoAcceptQuest = true -- đã gộp vào Auto Farm
    if not cfg.HeightV3 then cfg.FarmHeight, cfg.HeightV3 = 25, true end
end

local lastSavedJson = nil
local function saveConfigNow()
    if not writefile then return end
    local snap = {}
    for _, key in ipairs(SAVE_KEYS) do
        snap[key] = getgenv().NghungConfig[key]
    end
    local ok, encoded = pcall(function()
        return game:GetService("HttpService"):JSONEncode(snap)
    end)
    if ok and encoded ~= lastSavedJson then
        if pcall(writefile, SaveFile, encoded) then
            lastSavedJson = encoded
        end
    end
end

local questState = {
    Name = nil,
    Status = "NO",
    Completed = false,
    Cur = nil,
    Req = nil,
    AcceptRequestedAt = 0,
    LastConfirmedActiveAt = 0,
    LastVisibleProgressAt = 0,
    LastCompletedAt = 0,
    AwaitingAcceptConfirm = false,
    LastRawText = nil
}

local I18N = {
    vi = {
        tab_farm = "Farm", tab_fruit = "Trái cây", tab_combat = "Chiến đấu", tab_stats = "Chỉ số", tab_session = "Phiên", tab_settings = "Cài đặt",
        combat_weapon = "Vũ khí", weapon_Melee = "Cận chiến", weapon_Sword = "Kiếm", weapon_Gun = "Súng", weapon_Fruit = "Trái ác quỷ",
        fruit_esp = "Hiện trái trên màn hình", fruit_store = "Tự cất trái vào kho",
        fruit_stored_title = "Đã cất trái", fruit_stored_body = "%s đã vào kho.",
        sess_time = "Thời gian chạy", sess_exp = "EXP nhận được", sess_levels = "Cấp đã tăng", sess_fruits = "Trái đã nhặt",
        farm_auto = "Tự động farm cấp", farm_quest = "Tự nhận nhiệm vụ", farm_bring = "Gom quái",
        farm_chest = "Tự nhặt rương", tab_tp = "Bay / Dịch chuyển", tab_event = "Event", tab_hunt = "Săn Boss/NL", tab_item = "Auto Võ & Sea", tab_shop = "Shop", tp_pick = "Chọn đảo", tp_stop = "Dừng bay", tp_going = "  Đang bay tới ", pick_weapon = "Đánh bằng: ",
        combat_speed = "Tốc độ đánh: ", speed_1 = "Thường", speed_2 = "Nhanh", speed_3 = "Siêu nhanh",
        fruit_find = "Tìm và nhặt trái", fruit_random = "Tự quay trái", fruit_now = "Quay trái ngay",
        combat_fast = "Đánh nhanh", combat_reach = "Tầm đánh", combat_height = "Độ cao khi farm",
        stats_auto = "Tự cộng điểm", stats_priority = "Ưu tiên cộng",
        stat_Melee = "Cận chiến", stat_Defense = "Phòng thủ", stat_Sword = "Kiếm", stat_Gun = "Súng", ["stat_Demon Fruit"] = "Trái ác quỷ",
        set_lang = "Ngôn ngữ", set_flyspeed = "Tốc độ bay", set_runspeed = "Tốc độ chạy", set_jump = "Nhảy cao", hdr_run = "— TỐC ĐỘ CHẠY —", hdr_farm = "— FARM CẤP —", hdr_stats = "— TỰ CỘNG ĐIỂM —", hdr_weapon = "— VŨ KHÍ & ĐÁNH —", hdr_fly = "— TỐC ĐỘ BAY —", hdr_tp = "— DỊCH CHUYỂN —", hdr_fruit_find = "— TÌM & NHẶT TRÁI —", hdr_fruit_roll = "— QUAY TRÁI NGẪU NHIÊN —", set_uisize = "Cỡ bảng menu", ui_size_1 = "Nhỏ", ui_size_2 = "Vừa", ui_size_3 = "Lớn", set_notify = "Thông báo", set_version = "Phiên bản", set_author = "Tác giả", set_unload = "Tắt script",
        lang_changed = "Đã chuyển sang Tiếng Việt.", notify_on = "Đã bật thông báo.", notify_off = "Đã tắt thông báo.",
        status_ready = "  Sẵn sàng",
        farm_on = "Đã bật farm cấp.", farm_off = "Đã tắt farm cấp.",
        fruit_on = "Đang quét trái trong server.", fruit_off = "Đã tắt tìm trái.",
        rand_on = "Đã bật, cứ 12 giây quay một lần.", rand_off = "Đã tắt tự quay trái.",
        rf_ok_title = "Quay trái thành công", rf_fail_title = "Quay trái thất bại",
        codes_all = "Nhập toàn bộ code", hdr_codes = "— CODE GAME —", codes_title = "Nhập code", codes_run = "Đang nhập code %d/%d: %s", codes_done = "Đã gửi %d code: %d được chấp nhận, %d bị từ chối", codes_noremote = "Không tìm thấy remote Redeem.", codes_busy = "Đang nhập code, đợi chút.",
        rf_noremote = "Không tìm thấy CommF_.", rf_error = "Không gọi được server, thử lại sau.",
        rf_nores = "Không đủ Beli hoặc đang hồi chiêu.", rf_wait = "Chưa tới lượt quay tiếp theo.",
        rf_beli = "Không đủ Beli.", rf_level = "Chưa đủ cấp để quay.", rf_got = "Nhận được: %s",
        status_rf = "  Quay trái: %s", status_autorf = "  Tự quay trái: %s",
        fruit_seen_title = "Có trái ác quỷ", fruit_seen_body = "Trong server có: %s",
        fruit_list = " • Trái: %s",
        fruit_collecting = "  %s • Đang nhặt: %s%s", fruit_waiting = "  %s • Chờ trái xuất hiện%s",
        fruit_got_title = "Đã nhặt trái", fruit_got_body = "Nhặt được %s.",
        fruit_gone_title = "Trái biến mất", fruit_gone_body = "%s không còn trên map, tìm trái khác.",
        fruit_skip_title = "Bỏ qua trái", fruit_skip_body = "Không tới được %s, tạm bỏ 2 phút.",
        status_idle = "  %s • Lv.%d • Điểm: %d%s", status_nosupport = "  %s • Lv.%d • Chưa hỗ trợ cấp này%s",
        status_quest = "  Lv.%d • Nhận nhiệm vụ: %s%s",
        status_goto = "  Tới bãi %s%s%s", status_wait = "  Chờ quái%s...%s",
        atk_switch_title = "Quái không mất máu", atk_switch_body = "Đổi cách đánh sang kiểu %d/4.",
        loaded_title = "Đã tải xong", loaded_body = "Chào %s, script đã sẵn sàng."
    },
    en = {
        tab_farm = "Farm", tab_fruit = "Fruit", tab_combat = "Combat", tab_stats = "Stats", tab_session = "Session", tab_settings = "Settings",
        combat_weapon = "Weapon", weapon_Melee = "Melee", weapon_Sword = "Sword", weapon_Gun = "Gun", weapon_Fruit = "Fruit",
        fruit_esp = "Fruit ESP", fruit_store = "Auto Store Fruit",
        fruit_stored_title = "Fruit stored", fruit_stored_body = "%s is now in your inventory.",
        sess_time = "Uptime", sess_exp = "EXP gained", sess_levels = "Levels gained", sess_fruits = "Fruits collected",
        farm_auto = "Auto Farm Level", farm_quest = "Auto Accept Quest", farm_bring = "Bring Mob",
        farm_chest = "Auto Farm Chest", tab_tp = "Fly / Teleport", tab_event = "Event", tab_hunt = "Boss / Mats", tab_item = "Auto Style/Sea", tab_shop = "Shop", tp_pick = "Choose island", tp_stop = "Stop", tp_going = "  Flying to ", pick_weapon = "Fight with: ",
        combat_speed = "Attack speed: ", speed_1 = "Normal", speed_2 = "Fast", speed_3 = "Super fast",
        fruit_find = "Find Fruit", fruit_random = "Auto Random Fruit", fruit_now = "Random Fruit Now",
        combat_fast = "Fast Attack", combat_reach = "Reach Radius", combat_height = "Farm Height",
        stats_auto = "Auto Stats", stats_priority = "Stat Priority",
        stat_Melee = "Melee", stat_Defense = "Defense", stat_Sword = "Sword", stat_Gun = "Gun", ["stat_Demon Fruit"] = "Demon Fruit",
        set_lang = "Language", set_flyspeed = "Fly speed", set_runspeed = "Run speed", set_jump = "Jump power", hdr_run = "— RUN SPEED —", hdr_farm = "— LEVEL FARM —", hdr_stats = "— AUTO STATS —", hdr_weapon = "— WEAPON & ATTACK —", hdr_fly = "— FLY SPEED —", hdr_tp = "— TELEPORT —", hdr_fruit_find = "— FIND & COLLECT —", hdr_fruit_roll = "— RANDOM FRUIT —", set_uisize = "Menu size", ui_size_1 = "Small", ui_size_2 = "Medium", ui_size_3 = "Large", set_notify = "Notifications", set_version = "Version", set_author = "Author", set_unload = "Unload Script",
        lang_changed = "Switched to English.", notify_on = "Notifications on.", notify_off = "Notifications off.",
        status_ready = "  Ready",
        farm_on = "Level farming is on.", farm_off = "Level farming is off.",
        fruit_on = "Scanning the server for fruits.", fruit_off = "Fruit search is off.",
        rand_on = "On, one roll every 12 seconds.", rand_off = "Auto random fruit is off.",
        rf_ok_title = "Random fruit success", rf_fail_title = "Random fruit failed",
        codes_all = "Redeem all codes", hdr_codes = "— GAME CODES —", codes_title = "Redeem codes", codes_run = "Redeeming code %d/%d: %s", codes_done = "Sent %d codes: %d accepted, %d rejected", codes_noremote = "Redeem remote not found.", codes_busy = "Already redeeming, please wait.",
        rf_noremote = "CommF_ remote not found.", rf_error = "Server call failed, try again later.",
        rf_nores = "Not enough Beli, or still on cooldown.", rf_wait = "Next roll isn't ready yet.",
        rf_beli = "Not enough Beli.", rf_level = "Level too low to roll.", rf_got = "You got: %s",
        status_rf = "  Random Fruit: %s", status_autorf = "  Auto Random Fruit: %s",
        fruit_seen_title = "Fruit spotted", fruit_seen_body = "In this server: %s",
        fruit_list = " • Fruits: %s",
        fruit_collecting = "  %s • Collecting: %s%s", fruit_waiting = "  %s • Waiting for a fruit%s",
        fruit_got_title = "Fruit collected", fruit_got_body = "Picked up %s.",
        fruit_gone_title = "Fruit gone", fruit_gone_body = "%s is no longer on the map, looking for another.",
        fruit_skip_title = "Fruit skipped", fruit_skip_body = "Couldn't reach %s, skipping it for 2 minutes.",
        status_idle = "  %s • Lv.%d • Points: %d%s", status_nosupport = "  %s • Lv.%d • Level not supported yet%s",
        status_quest = "  Lv.%d • Picking up quest: %s%s",
        status_goto = "  Heading to %s%s%s", status_wait = "  Waiting for mobs%s...%s",
        atk_switch_title = "Mob not taking damage", atk_switch_body = "Switched attack method to %d/4.",
        loaded_title = "Loaded", loaded_body = "Welcome, %s. Ready to go."
    }
}

-- ═══ Nhiệm vụ ẩn (Hidden Quest) · chuỗi ngôn ngữ ═══
for k, v in pairs({
    hdr_hidden = "Nhiệm vụ ẩn",
    hid_chain = "Auto Nhiệm vụ ẩn (full + fix)",
    hid_master = "Auto hỏi Secret Master",
    hid_boss = "Auto săn boss thức tỉnh",
    hid_scan = "Auto quét vật thể ẩn (500 stud)",
    hid_ask = "Hỏi Secret Master ngay",
    hid_fix = "Fix thiếu level ẩn (tương tác x5)",
    hid_status = "Nhiệm vụ ẩn",
    hid_st_idle = "Đang chờ", hid_st_go = "Bay tới %s", hid_st_boss = "Đánh %s",
    hid_st_fix = "Fix %d/5 · %s", hid_st_ask = "Hỏi Secret Master", hid_st_sea = "Chỉ hỗ trợ Sea 1",
    hid_found_title = "Nhiệm vụ ẩn", hid_boss_title = "Boss thức tỉnh",
    hid_boss_body = "Đang đánh %s", hid_boss_done = "Đã hạ %s",
    hid_hint_title = "Gợi ý Secret Master", hid_fix_title = "Fix level ẩn",
    hid_fix_none = "Không thấy NPC nào để tương tác (thử bay lại gần đảo)",
    hid_fix_done = "Đã tương tác 5 lần với %s",
}) do I18N.vi[k] = v end
for k, v in pairs({
    hdr_hidden = "Hidden quest",
    hid_chain = "Auto Hidden Quest (full + fix)",
    hid_master = "Auto ask Secret Master",
    hid_boss = "Auto awakened bosses",
    hid_scan = "Auto scan hidden objects (500 studs)",
    hid_ask = "Ask Secret Master now",
    hid_fix = "Fix missing hidden levels (x5 talk)",
    hid_status = "Hidden quest",
    hid_st_idle = "Idle", hid_st_go = "Flying to %s", hid_st_boss = "Fighting %s",
    hid_st_fix = "Fix %d/5 · %s", hid_st_ask = "Asking Secret Master", hid_st_sea = "Sea 1 only",
    hid_found_title = "Hidden quest", hid_boss_title = "Awakened boss",
    hid_boss_body = "Fighting %s", hid_boss_done = "Defeated %s",
    hid_hint_title = "Secret Master hint", hid_fix_title = "Fix hidden levels",
    hid_fix_none = "No NPC found to talk to (fly closer to an island)",
    hid_fix_done = "Talked 5 times to %s",
}) do I18N.en[k] = v end

for k, v in pairs({
    hid_dump = "Dò & lưu vật thể quanh đây (gửi cho dev)",
    hid_dump_done = "Đã lưu %d mục vào BananaOtter_HQ_dump.txt (và clipboard)",
    hid_lap = "Đã đi hết 1 vòng các đảo, tự dừng",
    tool_water = "Đi trên mặt nước", tool_lava = "Xoá lava (không mất máu)",
    geo_dump = "Xuất toạ độ game (gửi cho dev)", geo_dump_done = "Đã lưu %d dòng vào BananaOtter_Geo_dump.txt (và clipboard)",
}) do I18N.vi[k] = v end
for k, v in pairs({
    hid_dump = "Scan & save nearby objects (send to dev)",
    hid_dump_done = "Saved %d entries to BananaOtter_HQ_dump.txt (and clipboard)",
    hid_lap = "Finished one lap of the islands, stopped",
    tool_water = "Walk on water", tool_lava = "Remove lava (no damage)",
    geo_dump = "Export game coordinates (send to dev)", geo_dump_done = "Saved %d lines to BananaOtter_Geo_dump.txt (and clipboard)",
}) do I18N.en[k] = v end

for k, v in pairs({
    tab_esp = "ESP", hdr_esp = "— ESP —", hdr_lag = "— FIX LAG —",
    esp_player = "ESP người chơi", esp_island = "ESP đảo", esp_chest = "ESP rương", esp_flower = "ESP 3 hoa (tộc V2)",
    esp_range = "Tầm ESP (người chơi, rương)", esp_speed = "Tốc độ cập nhật ESP",
    lag_fix = "Fix lag (giảm đồ hoạ, tắt hiệu ứng)", lag_hard = "Fix lag mạnh (bỏ texture)",
    farm_fb_tag = " • dò theo NPC",
}) do I18N.vi[k] = v end
for k, v in pairs({
    tab_esp = "ESP", hdr_esp = "— ESP —", hdr_lag = "— FIX LAG —",
    esp_player = "Player ESP", esp_island = "Island ESP", esp_chest = "Chest ESP", esp_flower = "Flower ESP (Race V2)",
    esp_range = "ESP range (players, chests)", esp_speed = "ESP update speed",
    lag_fix = "Fix lag (lower graphics, no effects)", lag_hard = "Hard fix lag (remove textures)",
    farm_fb_tag = " • searching via NPC",
}) do I18N.en[k] = v end

for k, v in pairs({
    tab_farm = "Cày cấp", tab_combat = "Chiến đấu", tab_event = "Event", tab_hunt = "Săn boss", tab_tp = "Di chuyển",
    tab_fruit = "Trái ác quỷ", tab_esp = "ESP", tab_shop = "Cửa hàng", tab_item = "Võ & Sea", tab_race = "Tộc", tab_raid = "Raid", tab_sea = "Sea Event", tab_event = "Sự kiện", tab_settings = "Cài đặt",
    farm_auto = "Tự động cày cấp", farm_on = "Đã bật cày cấp.", farm_off = "Đã tắt cày cấp.",
    combat_height = "Độ cao khi cày", combat_autoclick = "Tự động đánh",
    hdr_farm = "CÀY CẤP", hdr_stats = "TỰ CỘNG ĐIỂM", hdr_weapon = "VŨ KHÍ & ĐÁNH", hdr_fly = "TỐC ĐỘ BAY",
    hdr_run = "TỐC ĐỘ CHẠY", hdr_tp = "DỊCH CHUYỂN", hdr_fruit_find = "TÌM & NHẶT TRÁI",
    hdr_fruit_roll = "QUAY TRÁI NGẪU NHIÊN", hdr_codes = "CODE GAME", hdr_hidden = "NHIỆM VỤ ẨN",
    hdr_esp = "ESP", hdr_lag = "GIẢM LAG",
    hid_chain = "Auto Nhiệm vụ ẩn (full + fix)", hid_master = "Tự động hỏi Secret Master",
    hid_boss = "Tự động săn boss thức tỉnh", hid_scan = "Tự động quét vật thể ẩn (500 stud)",
    hid_fix = "Sửa thiếu cấp ẩn (tương tác x5)", hid_st_fix = "Sửa %d/5 · %s", hid_fix_title = "Sửa cấp ẩn",
    lag_fix = "Giảm lag (hạ đồ hoạ, tắt hiệu ứng)", lag_hard = "Giảm lag mạnh (bỏ texture)",
    set_unload = "Tắt script",
    confirm_title = "Tắt Banana Otter?",
    confirm_body = "Script sẽ dừng hoàn toàn và giao diện được gỡ khỏi màn hình. Cấu hình hiện tại đã được lưu.",
    confirm_yes = "Tắt script", confirm_no = "Huỷ",
    state_on = "BẬT", state_off = "TẮT",
    hunt_auto = "Tự săn boss", hunt_nearest = "Cày quái gần nhất", hunt_server = "Boss trong server",
    hunt_mats = "Nguyên liệu", hunt_stop = "Dừng săn",
}) do I18N.vi[k] = v end
for k, v in pairs({
    tab_farm = "Farm", tab_combat = "Combat", tab_event = "Event", tab_hunt = "Hunt", tab_tp = "Travel",
    tab_fruit = "Fruit", tab_esp = "ESP", tab_shop = "Shop", tab_item = "Styles & Seas", tab_race = "Race", tab_raid = "Raid", tab_sea = "Sea Event", tab_event = "Event", tab_settings = "Settings",
    combat_autoclick = "Auto Attack",
    hdr_farm = "LEVEL FARM", hdr_stats = "AUTO STATS", hdr_weapon = "WEAPON & ATTACK", hdr_fly = "FLY SPEED",
    hdr_run = "RUN SPEED", hdr_tp = "TELEPORT", hdr_fruit_find = "FIND & COLLECT",
    hdr_fruit_roll = "RANDOM FRUIT", hdr_codes = "GAME CODES", hdr_hidden = "HIDDEN QUEST",
    hdr_esp = "ESP", hdr_lag = "FIX LAG",
    set_unload = "Close script",
    confirm_title = "Close Banana Otter?",
    confirm_body = "The script will stop completely and the interface will be removed. Your current settings have been saved.",
    confirm_yes = "Close script", confirm_no = "Cancel",
    state_on = "ON", state_off = "OFF",
    hunt_auto = "Auto Farm Boss", hunt_nearest = "Farm Nearest", hunt_server = "Bosses in this server",
    hunt_mats = "Materials", hunt_stop = "Stop hunting",
}) do I18N.en[k] = v end

local function T(key, ...)
    local lang = I18N[getgenv().NghungConfig.Language] or I18N.vi
    local str = lang[key] or I18N.en[key] or key
    if select("#", ...) > 0 then
        local ok, res = pcall(string.format, str, ...)
        if ok then return res end
    end
    return str
end

-- chọn chữ theo ngôn ngữ đang dùng: L("tiếng Việt", "English")
local function L(vi, en)
    return (getgenv().NghungConfig.Language == "en") and en or vi
end

local LangRefresh = {}

local function onLang(fn)
    fn()
    table.insert(LangRefresh, fn)
end

local function applyLanguage()
    for _, fn in ipairs(LangRefresh) do
        pcall(fn)
    end
end

local function getCurrentSea()
    local map = tostring(workspace:GetAttribute("MAP") or "")
    local n = tonumber(string.match(map, "^Sea(%d)$"))
    if not n then
        n = ({ [2753915549] = 1, [85211729168715] = 1, [4442272183] = 2, [79091703265657] = 2,
               [7449423635] = 3, [100117331123089] = 3 })[game.PlaceId] or 1
    end
    return n, "Sea " .. n
end

local function getLevel()
    local data = player:FindFirstChild("Data")
    local level = data and data:FindFirstChild("Level")
    return level and tonumber(level.Value) or 1
end

local function getStatPoints()
    local data = player:FindFirstChild("Data")
    local points = data and data:FindFirstChild("Points")
    return points and tonumber(points.Value) or 0
end

local function getCommF()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    return remotes and remotes:FindFirstChild("CommF_") or nil
end

local function resolveGuiParent()
    local candidates = {
        function() return gethui and gethui() end,
        function() return CoreGui end,
        function() return playerGui end,
    }
    for _, getter in ipairs(candidates) do
        local ok, parent = pcall(getter)
        if ok and parent then
            local probe = Instance.new("Folder")
            local okParent = pcall(function() probe.Parent = parent end)
            local good = okParent and probe.Parent == parent
            pcall(function() probe:Destroy() end)
            if good then return parent end
        end
    end
    return playerGui
end
local guiParent = resolveGuiParent()
for _, name in ipairs({
    "NghungHubUI", "NghungHubV2", "NghungHubV3", "NghungHubV4",
    "NghungHubPremium", "NghungBananaHub", "NghungBananaHubV6",
    "NghungBananaHubV7", "NghungGlassHubV8", "NghungGlassHubV9", "NghungGlassHubV10"
}) do
    local old = guiParent:FindFirstChild(name)
    if old then old:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NghungHubPremium"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() if syn and syn.protect_gui then syn.protect_gui(ScreenGui) end end)
ScreenGui.Parent = guiParent

local GlassBg = BO.C.Bg
local GlassPanel = BO.C.Row
local Accent = BO.C.Accent
local AccentPurple = BO.C.Accent
local AccentSoft = BO.C.AccentDim
local TextMain = BO.C.Text
local TextSub = BO.C.Sub
local StrokeCol = BO.C.Line

local ToastHolder = Instance.new("Frame")
ToastHolder.Size = UDim2.new(0, 236, 1, -20)
ToastHolder.Position = UDim2.new(1, -246, 0, 10)
ToastHolder.BackgroundTransparency = 1
ToastHolder.BorderSizePixel = 0
ToastHolder.Parent = ScreenGui

local toastLayout = Instance.new("UIListLayout", ToastHolder)
toastLayout.Padding = UDim.new(0, 8)
toastLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
toastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom

local function getPlayerAvatarUrl()
    local ok, url = pcall(function()
        return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
    end)
    return (ok and url) or "rbxasset://textures/ui/GuiImagePlaceholder.png"
end

local cachedAvatarUrl = getPlayerAvatarUrl()

local NotifyYellow = BO.C.Accent
local NotifyMuted = BO.C.Sub
local NotifyRed = BO.C.Danger
local ActiveToasts = {}

local function notifyBanner(titleText, bodyText, accentColor, duration, force)
    if not force and getgenv().NghungConfig.Notifications == false then return end
    -- chỉ hiện khi có LỖI (màu đỏ); thông báo thành công / thông tin thì im lặng
    if not (accentColor and accentColor.R > 0.85 and accentColor.G < 0.6) then return end
    local dur = duration or 4.0
    local title = tostring(titleText or "Notification")
    local body = tostring(bodyText or "")
    local key = title .. "|" .. body

    for _, rec in ipairs(ActiveToasts) do
        if rec.key == key and rec.alive then
            rec.count = rec.count + 1
            rec.titleLbl.Text = title .. "  ×" .. rec.count
            rec.restart(dur)
            return
        end
    end

    while #ActiveToasts >= 4 do
        local oldest = table.remove(ActiveToasts, 1)
        oldest.dismiss()
    end

    local col = NotifyYellow
    if accentColor == TextSub then
        col = NotifyMuted
    elseif accentColor and accentColor.R > 0.9 and accentColor.G < 0.6 then
        col = NotifyRed
    end

    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(0, 230, 0, 0)
    wrap.BackgroundTransparency = 1
    wrap.BorderSizePixel = 0
    wrap.Parent = ToastHolder

    local height = 46
    pcall(function()
        local size = game:GetService("TextService"):GetTextSize(body, 10, Enum.Font.Gotham, Vector2.new(184, 1000))
        height = math.max(46, size.Y + 28)
    end)
    local card, titleLbl, progFill = BO.toastCard(wrap, title, body, col, height)

    local rec = { key = key, count = 1, alive = true, titleLbl = titleLbl }
    local closed = false
    local token = 0

    local function dismiss()
        if closed then return end
        closed = true
        rec.alive = false
        for i, r in ipairs(ActiveToasts) do
            if r == rec then
                table.remove(ActiveToasts, i)
                break
            end
        end
        TweenService:Create(card, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Position = UDim2.new(0, 340, 0, 0)
        }):Play()
        task.delay(0.2, function()
            if wrap and wrap.Parent then
                local collapse = TweenService:Create(wrap, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = UDim2.new(0, 230, 0, 0)
                })
                collapse:Play()
                collapse.Completed:Wait()
                wrap:Destroy()
            end
        end)
    end

    local function startTimer(d)
        token = token + 1
        local my = token
        progFill.Size = UDim2.new(1, 0, 1, 0)
        TweenService:Create(progFill, TweenInfo.new(d, Enum.EasingStyle.Linear), {
            Size = UDim2.new(0, 0, 1, 0)
        }):Play()
        task.delay(d, function()
            if my == token then
                dismiss()
            end
        end)
    end

    rec.dismiss = dismiss
    rec.restart = startTimer
    table.insert(ActiveToasts, rec)

    local dragging, startX, dragX = false, 0, 0
    local function isPointer(input)
        return input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1
    end
    card.InputBegan:Connect(function(input)
        if isPointer(input) then
            dragging = true
            startX = input.Position.X
            dragX = 0
        end
    end)
    card.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            dragX = math.max(0, input.Position.X - startX)
            card.Position = UDim2.new(0, dragX, 0, 0)
        end
    end)
    card.InputEnded:Connect(function(input)
        if dragging and isPointer(input) then
            dragging = false
            if dragX > 50 or dragX < 6 then
                dismiss()
            else
                TweenService:Create(card, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                    Position = UDim2.new(0, 0, 0, 0)
                }):Play()
            end
        end
    end)

    TweenService:Create(wrap, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 304, 0, height)
    }):Play()
    TweenService:Create(card, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 0, 0, 0)
    }):Play()
    startTimer(dur)
end

local function extractQuestProgress(container)
    if not container or not container:IsA("GuiObject") then
        return nil, nil, nil
    end

    local bestCur, bestReq, bestText = nil, nil, nil
    local bestScore = -1

    for _, obj in ipairs(container:GetDescendants()) do
        if obj:IsA("TextLabel") and obj.Visible and typeof(obj.Text) == "string" then
            local txt = obj.Text
            local cur, req = string.match(txt, "%((%d+)%s*/%s*(%d+)%)")
            if not cur then
                cur, req = string.match(txt, "(%d+)%s*/%s*(%d+)")
            end
            if cur and req then
                local cNum = tonumber(cur)
                local rNum = tonumber(req)
                if cNum and rNum and rNum > 0 and rNum <= 100 and cNum <= rNum then
                    local lower = string.lower(txt)
                    local parentName = obj.Parent and string.lower(obj.Parent.Name) or ""
                    local score = 1

                    if string.find(lower, "quest", 1, true)
                        or string.find(lower, "nhiệm vụ", 1, true)
                        or string.find(lower, "defeat", 1, true)
                        or string.find(lower, "đánh bại", 1, true)
                        or string.find(lower, "kill", 1, true)
                        or string.find(parentName, "quest", 1, true) then
                        score = 10
                    end

                    if not string.find(lower, "máu", 1, true)
                        and not string.find(lower, "năng lượng", 1, true)
                        and not string.find(lower, "exp", 1, true)
                        and score > bestScore then
                        bestScore = score
                        bestCur = cNum
                        bestReq = rNum
                        bestText = txt
                    end
                end
            end
        end
    end

    return bestCur, bestReq, bestText
end

local function scanQuestGui()
    local rootsToCheck = {}

    local questContainer = playerGui:FindFirstChild("QuestContainer")
    if questContainer then
        table.insert(rootsToCheck, questContainer)
    end

    local mainGui = playerGui:FindFirstChild("Main")
    if mainGui then
        local questFrame = mainGui:FindFirstChild("Quest")
        if questFrame then
            table.insert(rootsToCheck, questFrame)
        end
        for _, child in ipairs(mainGui:GetChildren()) do
            if child ~= questFrame and child:IsA("GuiObject") and string.find(string.lower(child.Name), "quest", 1, true) then
                table.insert(rootsToCheck, child)
            end
        end
    end

    for _, guiChild in ipairs(playerGui:GetChildren()) do
        if guiChild ~= questContainer and guiChild ~= mainGui and guiChild:IsA("GuiObject") then
            local nLower = string.lower(guiChild.Name)
            if string.find(nLower, "quest", 1, true) or string.find(nLower, "nhiem", 1, true) then
                table.insert(rootsToCheck, guiChild)
            end
        end
    end

    local anyVisibleFrame = false
    for _, rootObj in ipairs(rootsToCheck) do
        if rootObj:IsA("GuiObject") and rootObj.Visible then
            anyVisibleFrame = true
            local cur, req, rawTxt = extractQuestProgress(rootObj)
            if cur and req then
                return "PROGRESS", cur, req, rawTxt
            end
        end
    end

    if not anyVisibleFrame then
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Visible and typeof(obj.Text) == "string" then
                local txt = obj.Text
                local cur, req = string.match(txt, "%((%d+)%s*/%s*(%d+)%)")
                if not cur then
                    cur, req = string.match(txt, "(%d+)%s*/%s*(%d+)")
                end
                if cur and req then
                    local cNum, rNum = tonumber(cur), tonumber(req)
                    local lower = string.lower(txt)
                    if cNum and rNum and rNum > 0 and rNum <= 100 and cNum <= rNum
                        and (string.find(lower, "đánh bại", 1, true) or string.find(lower, "defeat", 1, true) or string.find(lower, "nhiệm vụ", 1, true) or string.find(lower, "quest", 1, true)) then
                        return "PROGRESS", cNum, rNum, txt
                    end
                end
            end
        end
    end

    if anyVisibleFrame then
        return "VISIBLE_NO_PROGRESS", nil, nil, nil
    end

    return "HIDDEN", nil, nil, nil
end

local function resetQuestState(newName)
    questState.Name = newName
    questState.Status = "NO"
    questState.Completed = false
    questState.Cur = nil
    questState.Req = nil
    questState.AcceptRequestedAt = 0
    questState.LastConfirmedActiveAt = 0
    questState.LastVisibleProgressAt = 0
    questState.LastCompletedAt = 0
    questState.AwaitingAcceptConfirm = false
    questState.LastRawText = nil
    questState.HiddenSince = nil
end

local function markQuestAcceptRequested(questName)
    if questState.Name ~= questName then
        resetQuestState(questName)
    end
    questState.AcceptRequestedAt = os.clock()
    questState.AwaitingAcceptConfirm = true
    questState.Cur, questState.Req = nil, nil
    questState.HiddenSince = nil
    questState.Status = "UNKNOWN"
end

local questLabel = nil
local function readQuestText(obj)
    if not obj or not obj.Parent or not obj:IsA("TextLabel") then return nil end
    local txt = obj.ContentText
    -- string.lower không hạ được chữ "Đ" nên so phần phía sau
    local inQuest, up = false, obj.Parent
    while up and up ~= playerGui do
        if string.find(string.lower(up.Name), "quest", 1, true) then inQuest = true break end
        up = up.Parent
    end
    if not (inQuest or string.find(txt, "ánh bại", 1, true) or string.find(txt, "efeat", 1, true)
        or string.find(txt, "iêu diệt", 1, true)) then return nil end
    local cur, req = string.match(txt, "(%d+)%s*/%s*(%d+)")
    if not cur then return nil end
    local node = obj
    while node and node ~= playerGui do
        if node:IsA("GuiObject") and not node.Visible then return nil end
        if node:IsA("LayerCollector") and not node.Enabled then return nil end
        node = node.Parent
    end
    return tonumber(cur), tonumber(req)
end

local function findQuestProgress()
    local cur, req = readQuestText(questLabel)
    if cur then return cur, req end
    for _, obj in ipairs(playerGui:GetDescendants()) do
        cur, req = readQuestText(obj)
        if cur then
            questLabel = obj
            return cur, req
        end
    end
    return nil
end

local function evaluateQuestComplete(expectedQuestName)
    local now = os.clock()

    if questState.Name ~= expectedQuestName then
        local keepHidden = questState.HiddenSince
        resetQuestState(expectedQuestName)
        questState.HiddenSince = keepHidden
    end

    local seenCur, seenReq = findQuestProgress()
    local mainGui = playerGui:FindFirstChild("Main")
    local frame = mainGui and mainGui:FindFirstChild("Quest")
    local shown = seenCur ~= nil or (frame ~= nil and frame.Visible)

    if shown then
        questState.HiddenSince = nil
        questState.AwaitingAcceptConfirm = false

        local cur, req = seenCur, seenReq
        if not cur and frame then cur, req = extractQuestProgress(frame) end
        if cur then
            questState.Cur, questState.Req = cur, req
        end
        questState.Status = "YES"
        local done = questState.Cur ~= nil and questState.Req ~= nil and questState.Req > 0
            and questState.Cur >= questState.Req
            and (now - questState.AcceptRequestedAt) > 3
        return "YES", done, questState.Cur, questState.Req
    end

    if questState.AwaitingAcceptConfirm and (now - questState.AcceptRequestedAt) < 3 then
        questState.Status = "UNKNOWN"
        return "UNKNOWN", false, nil, nil
    end

    questState.HiddenSince = questState.HiddenSince or now
    if (now - questState.HiddenSince) < 2 then
        questState.Status = "UNKNOWN"
        return "UNKNOWN", false, questState.Cur, questState.Req
    end

    questState.AwaitingAcceptConfirm = false
    questState.Cur, questState.Req = nil, nil
    questState.Status = "NO"
    return "NO", false, nil, nil
end

local function equipWeapon(weaponType)
    local char = player.Character
    local backpack = player:FindFirstChild("Backpack")
    if not char or not backpack then return nil end

    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return nil end

    local kind = questState.Mastery
    if kind and kind ~= "Melee" and weaponType == "Melee" then
        local me = char:FindFirstChild("HumanoidRootPart")
        local enemies = workspace:FindFirstChild("Enemies")
        for _, m in ipairs(me and enemies and enemies:GetChildren() or {}) do
            local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
            if h and r and h.Health > 0 and h.Health <= h.MaxHealth * 0.25 and (r.Position - me.Position).Magnitude < 60 then
                weaponType = kind
                break
            end
        end
    end

    local wanted = (weaponType == "Fruit") and "Blox Fruit" or tostring(weaponType or "Melee")
    if getgenv().NghungConfig.FruitSkills and not questState.Mastery then
        for _, holder in ipairs({ char, backpack }) do
            for _, t in ipairs(holder:GetChildren()) do
                if t:IsA("Tool") and t.ToolTip == "Blox Fruit" then wanted = "Blox Fruit" end
            end
        end
    end
    if wanted == "Combat" then wanted = "Melee" end

    local function matches(item)
        if not item:IsA("Tool") then return false end
        if item.ToolTip == wanted then return true end
        if wanted == "Melee" then
            local n = string.lower(item.Name)
            for _, st in ipairs({ "combat", "fighting", "dark step", "black leg", "electro", "electric", "water kung",
                "dragon breath", "dragon claw", "dragon talon", "superhuman", "death step", "sharkman",
                "godhuman", "sanguine" }) do
                if string.find(n, st, 1, true) then return true end
            end
        end
        return false
    end

    local equipped = char:FindFirstChildOfClass("Tool")
    if equipped and equipped.Parent == char and matches(equipped) then
        return equipped
    end

    local tool = nil
    for _, item in ipairs(backpack:GetChildren()) do
        if matches(item) then
            tool = item
            break
        end
    end

    if not tool then
        if equipped and equipped.Parent == char then
            return equipped
        end
        tool = backpack:FindFirstChildOfClass("Tool")
    end

    if tool then
        pcall(function()
            hum:EquipTool(tool)
        end)
        return tool
    end
    return nil
end

local function cleanFruitName(rawName)
    local s = tostring(rawName or "Fruit")
    s = string.gsub(s, "%s*Fruit%s*$", "")
    s = string.gsub(s, "^%s+", "")
    s = string.gsub(s, "%s+$", "")
    return s ~= "" and s or tostring(rawName)
end

local FruitBlacklist = setmetatable({}, { __mode = "k" })
local FruitState = { Target = nil, StartedAt = 0, BestDist = math.huge, ProgressAt = 0, Touches = 0, LastDist = math.huge }

local function isFruitObject(obj)
    if not obj or obj.Parent ~= workspace then return false end
    if not (obj:IsA("Tool") or obj:IsA("Model")) then return false end
    -- trái thật: tên kết thúc bằng "Fruit" và có Handle (tượng trang trí "Fruit1" không tính)
    if not string.match(string.lower(obj.Name), "fruit%s*$") then return false end
    if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then return false end
    return obj:FindFirstChild("Handle") ~= nil
end

local function getFruitHandle(fruitObj)
    if not fruitObj then return nil end
    if fruitObj:IsA("BasePart") then return fruitObj end
    return fruitObj:FindFirstChild("Handle") or fruitObj:FindFirstChildWhichIsA("BasePart")
end

local function getFruitAnchorPos(fruitObj)
    local part = getFruitHandle(fruitObj)
    return part and part.Position or nil
end

local function isFruitUsable(obj)
    if not isFruitObject(obj) then return false end
    local pos = getFruitAnchorPos(obj)
    return pos ~= nil and pos.Y > -500
end

local function findSpawnedFruits()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local refPos = root and root.Position or Vector3.zero
    local now = os.clock()

    local bestFruit, bestPos = nil, nil
    local bestDist = math.huge
    local fruitNames = {}

    for _, obj in ipairs(workspace:GetChildren()) do
        if isFruitObject(obj) then
            local untilTime = FruitBlacklist[obj]
            if untilTime and untilTime <= now then
                FruitBlacklist[obj] = nil
                untilTime = nil
            end
            if not untilTime then
                local pos = getFruitAnchorPos(obj)
                if pos and pos.Y > -500 then
                    table.insert(fruitNames, cleanFruitName(obj.Name))
                    local d = (pos - refPos).Magnitude
                    if d < bestDist then
                        bestDist = d
                        bestFruit = obj
                        bestPos = pos
                    end
                end
            end
        end
    end

    return bestFruit, bestPos, fruitNames
end

local function collectFruit(fruitObj, seaNum)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return "ok" end

    if not isFruitUsable(fruitObj) then
        if FruitState.Target == fruitObj and FruitState.LastDist <= 18 then
            return "collected"
        end
        return "gone"
    end

    local now = os.clock()
    local pos = getFruitAnchorPos(fruitObj)

    if FruitState.Target ~= fruitObj then
        FruitState.Target = fruitObj
        FruitState.StartedAt = now
        FruitState.BestDist = math.huge
        FruitState.ProgressAt = now
        FruitState.LastPos = nil
        FruitState.Touches = 0
        FruitState.LastDist = math.huge
    end

    local dist = (root.Position - pos).Magnitude
    FruitState.LastDist = dist
    if not FruitState.LastPos or (root.Position - FruitState.LastPos).Magnitude > 10 then
        FruitState.LastPos = root.Position
        FruitState.ProgressAt = now
    end

    if (now - FruitState.ProgressAt) > 12 or (now - FruitState.StartedAt) > 240 then
        return "stuck"
    end

    if dist > 12 then
        moveTo(pos + Vector3.new(0, 2.5, 0), seaNum)
        return "ok"
    end

    holdPosition()
    pcall(function()
        root.CFrame = CFrame.new(pos + Vector3.new(0, 1, 0))
    end)

    local handle = getFruitHandle(fruitObj)
    if firetouchinterest and handle then
        pcall(function()
            firetouchinterest(root, handle, 0)
            firetouchinterest(root, handle, 1)
        end)
    end
    for _, desc in ipairs(fruitObj:GetDescendants()) do
        if desc:IsA("ClickDetector") then
            pcall(function()
                fireclickdetector(desc)
            end)
        elseif desc:IsA("ProximityPrompt") then
            pcall(function()
                fireproximityprompt(desc)
            end)
        end
    end

    FruitState.Touches = FruitState.Touches + 1
    if FruitState.Touches > 20 then
        return "stuck"
    end
    return "ok"
end

-- điểm đứng khi tới NPC: lấy ĐẦU làm tâm (NPC sát mép nước thì không bị thấp dưới mặt biển)
function questState.NpcPos(npc)
    local head = npc:FindFirstChild("Head")
    local part = (head and head:IsA("BasePart")) and head or npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart
    if not part then return nil end
    local pos = part.Position + Vector3.new(0, part == head and 3 or 5, 0)
    if pos.X < 50000 and pos.Y < 12 then pos = Vector3.new(pos.X, 12, pos.Z) end
    return pos
end

-- bay tới một điểm rồi chờ (dùng chung đường bay với Teleport); trả true nếu tới nơi
function questState.GoTo(pos, name)
    questState.Tp = { name = name, pos = pos }
    local t = os.clock()
    while questState.Tp and os.clock() - t < 120 do task.wait(0.2) end
    local c = player.Character
    local r = c and c:FindFirstChild("HumanoidRootPart")
    local arrived = r ~= nil and (r.Position - pos).Magnitude < 40
    if arrived then -- tắt bay, đứng im tại chỗ rồi mới thao tác
        stopTween()
        questState.Pin(pos, 2)
        task.wait(0.15)
    end
    return arrived
end

-- tìm NPC theo một phần tên (không phân biệt hoa thường); trả vị trí + tên thật
function questState.FindNpc(patterns)
    for _, place in ipairs({ workspace, ReplicatedStorage }) do
        local folder = place:FindFirstChild("NPCs")
        for _, npc in ipairs(folder and folder:GetChildren() or {}) do
            local lname = string.lower(npc.Name)
            for _, p in ipairs(patterns) do
                if string.find(lname, p, 1, true) then
                    local pos = questState.NpcPos(npc)
                    if pos then return pos, npc.Name end
                end
            end
        end
    end
    return nil
end

local function fruitToolSet()
    local set = {}
    for _, holder in ipairs({ player:FindFirstChild("Backpack"), player.Character }) do
        for _, t in ipairs(holder and holder:GetChildren() or {}) do
            if t:IsA("Tool") and string.find(t.Name, "Fruit", 1, true) then set[t.Name] = true end
        end
    end
    return set
end

-- tìm nút đang hiện trên màn hình game (bỏ qua menu hub) rồi bấm; match nhận chữ viết thường trên nút
function questState.PressGameButton(match, limit)
    local gui = player:FindFirstChild("PlayerGui")
    local t0 = os.clock()
    repeat
        for _, b in ipairs(gui and gui:GetDescendants() or {}) do
            if b:IsA("GuiButton") and b.AbsoluteSize.X > 0 and not b:IsDescendantOf(ScreenGui) then
                local shown, a = true, b
                while a and a ~= gui do
                    if (a:IsA("GuiObject") and not a.Visible) or (a:IsA("ScreenGui") and not a.Enabled) then shown = false break end
                    a = a.Parent
                end
                if shown then
                    local words = { b.Name }
                    if b:IsA("TextButton") then words[#words + 1] = b.Text end
                    for _, d in ipairs(b:GetDescendants()) do
                        if d:IsA("TextLabel") and d.Visible then words[#words + 1] = d.Text end
                    end
                    local text = string.lower((table.concat(words, " "):gsub("<[^>]+>", "")))
                    if match(text) then
                        local mid = b.AbsolutePosition + b.AbsoluteSize / 2
                        local y = mid.Y + game:GetService("GuiService"):GetGuiInset().Y
                        return pcall(function()
                            local vim = game:GetService("VirtualInputManager")
                            if game:GetService("UserInputService").TouchEnabled then
                                vim:SendTouchEvent(8, 0, mid.X, y)
                                task.wait(0.05)
                                vim:SendTouchEvent(8, 2, mid.X, y)
                            else
                                vim:SendMouseButtonEvent(mid.X, y, 0, true, game, 0)
                                task.wait(0.05)
                                vim:SendMouseButtonEvent(mid.X, y, 0, false, game, 0)
                            end
                        end)
                    end
                end
            end
        end
        task.wait(0.1)
    until os.clock() - t0 > limit
    return false
end

-- bay tới Zioles, mở hộp thoại, chọn đúng loại quay rồi bấm nút mua. Trả true nếu đã bấm được nút mua
function questState.GachaByDialog(mode)
    local function textHas(text, list)
        for _, w in ipairs(list) do
            if string.find(text, w, 1, true) then return true end
        end
        return false
    end
    local pos, npcName = questState.FindNpc({ "gacha", "zioles", "cousin" })
    if not pos then return false, L("Không tìm thấy Zioles ở khu này", "Zioles not found here") end
    local cfg = getgenv().NghungConfig
    local farming, started = cfg.AutoFarm, os.clock()
    cfg.AutoFarm = false -- không để cày cấp kéo đi giữa chừng
    local shown = ScreenGui.Enabled
    local ok, done, why = pcall(function()
        notifyBanner(L("Random trái", "Random fruit"), L("Đang bay tới Zioles", "Flying to Zioles"), Accent, 3)
        if not questState.GoTo(pos, npcName) then return false, L("Chưa bay tới được Zioles", "Could not reach Zioles") end
        questState.Pin(pos, 20)
        ScreenGui.Enabled = false -- ẩn menu để chạm trúng NPC
        local cam = workspace.CurrentCamera
        local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if not root then return false, "" end
        local npcFolder = workspace:FindFirstChild("NPCs")
        local npc = npcFolder and npcFolder:FindFirstChild(npcName)
        local look = npc and npc:GetPivot().Position or pos - Vector3.new(0, 3, 0)
        root.CFrame = CFrame.new(look + Vector3.new(0, 1, 6), look)
        questState.Pin(root.Position, 20)
        cam.CFrame = CFrame.lookAt(look + Vector3.new(0, 3, 12), look)
        task.wait(0.3)
        local click = npc and npc:FindFirstChildWhichIsA("ClickDetector", true)
        if click and fireclickdetector then
            pcall(fireclickdetector, click)
        else
            local pt = cam:WorldToViewportPoint(look)
            pcall(function()
                local vim = game:GetService("VirtualInputManager")
                if game:GetService("UserInputService").TouchEnabled then
                    vim:SendTouchEvent(7, 0, pt.X, pt.Y)
                    task.wait(0.05)
                    vim:SendTouchEvent(7, 2, pt.X, pt.Y)
                else
                    vim:SendMouseButtonEvent(pt.X, pt.Y, 0, true, game, 0)
                    task.wait(0.05)
                    vim:SendMouseButtonEvent(pt.X, pt.Y, 0, false, game, 0)
                end
            end)
        end
        -- tuyệt đối không bấm nút trả bằng Robux
        local function robux(t) return textHas(t, { "robux", "r$", utf8.char(0xE002) }) end
        local option = mode == "candy" and { "festive", "lễ hội", "giáng sinh" } or { "random fruit", "ngẫu nhiên" }
        if not questState.PressGameButton(function(t) return not robux(t) and textHas(t, option) end, 4) then
            return false, L("Không thấy lựa chọn trong hộp thoại, hãy tự bấm", "Dialog option not found, press it yourself")
        end
        task.wait(0.4)
        if mode == "candy" then -- thẻ trả bằng kẹo (nếu bảng quay có)
            questState.PressGameButton(function(t) return not robux(t) and (t:find("candy$") or t:find("kẹo$")) and not t:find("%d") end, 1)
            task.wait(0.2)
        end
        local bought = questState.PressGameButton(function(t)
            if robux(t) then return false end
            if mode == "candy" then return t:find("250", 1, true) ~= nil and textHas(t, { "candy", "candies", "kẹo" }) end
            return t:find("%$%s*%d") ~= nil
        end, 4)
        if not bought then return false, L("Không thấy nút mua, hãy tự bấm", "Buy button not found, press it yourself") end
        task.wait(1)
        return true
    end)
    ScreenGui.Enabled = shown
    questState.PinAt = nil
    cfg.AutoFarm = farming and (questState.FarmOffAt or -1) < started
    if not ok then return false, tostring(done) end
    return done, why
end

-- ───── gacha kiểu mới: RF/GachaNetworkRF ─────
function questState.GachaRF()
    local mods = ReplicatedStorage:FindFirstChild("Modules")
    local net = mods and mods:FindFirstChild("Net")
    return net and net:FindFirstChild("RF/GachaNetworkRF")
end

-- hộp kẹo đổi tên theo sự kiện: nghe lần quay bằng kẹo đầu tiên rồi nhớ đúng lệnh đó
local CANDY_FILE = "BananaOtter_candygacha.json"
function questState.CandyArgs()
    if not questState.CandySaved then
        pcall(function()
            questState.CandySaved = game:GetService("HttpService"):JSONDecode(readfile(CANDY_FILE))
        end)
    end
    return questState.CandySaved
end

function questState.LearnCandyGacha()
    if getgenv().BO_GachaHooked then
        getgenv().BO_GachaLearn = questState.SaveCandyArgs
        return true
    end
    if not (hookmetamethod and getnamecallmethod) then return false end
    getgenv().BO_GachaLearn = questState.SaveCandyArgs
    local old
    local hook = function(self, ...)
        if getnamecallmethod() == "InvokeServer" and typeof(self) == "Instance" and self.Name == "RF/GachaNetworkRF" then
            local data = ...
            if type(data) == "table" and data.Context == "Purchase" and data.BoxName ~= "ZiolesGacha" then
                local copy = {}
                for k, v in pairs(data) do copy[k] = v end
                task.defer(function() if getgenv().BO_GachaLearn then getgenv().BO_GachaLearn(copy) end end)
            end
        end
        return old(self, ...)
    end
    old = hookmetamethod(game, "__namecall", newcclosure and newcclosure(hook) or hook)
    getgenv().BO_GachaHooked = true
    return true
end

function questState.SaveCandyArgs(args)
    if questState.CandySaved and questState.CandySaved.BoxName == args.BoxName then return end
    questState.CandySaved = args
    pcall(function() writefile(CANDY_FILE, game:GetService("HttpService"):JSONEncode(args)) end)
    notifyBanner(L("Random trái", "Random fruit"),
        L("Đã nhớ hộp kẹo: ", "Saved candy box: ") .. tostring(args.BoxName), Accent, 5)
end

local function tryRandomFruit()
    local commF = getCommF()
    if not commF then
        return false, T("rf_noremote")
    end
    if questState.RfBusy then return false, T("rf_wait") end
    questState.RfBusy = true

    local function beli()
        local d = player:FindFirstChild("Data")
        local v = d and d:FindFirstChild("Beli")
        return v and tonumber(v.Value) or 0
    end
    local before, b0 = fruitToolSet(), beli()

    if getgenv().NghungConfig.RandomMode == "candy" then
        local saved, rf = questState.CandyArgs(), questState.GachaRF()
        if saved and rf then
            local sent, reply = pcall(function() return rf:InvokeServer(saved) end)
            questState.RfBusy = false
            questState.RfNextAt = os.clock() + (sent and 7200 or 1800)
            if not sent then return false, T("rf_error") end
            return true, L("Đã gửi lệnh quay kẹo. Máy chủ trả: ", "Candy roll sent. Server reply: ") .. tostring(reply)
        end
        local learning = questState.LearnCandyGacha()
        local done, why = questState.GachaByDialog("candy")
        questState.RfBusy = false
        questState.RfNextAt = os.clock() + (done and 7200 or 1800)
        if done then
            return true, L("Đã bấm quay bằng kẹo, xem cửa sổ trong game", "Pressed the candy roll, check the game window")
        end
        if learning then
            why = tostring(why) .. L("\nHãy tự quay bằng kẹo 1 lần, script sẽ nhớ cho lần sau",
                "\nRoll with candy once by hand and the script will remember it")
        end
        return false, why
    end

    -- lý do mà bay tới NPC cũng vô ích
    local function refused(res)
        if type(res) ~= "string" then return nil end
        local l = string.lower(res)
        for _, w in ipairs({ "wait", "cooldown", "time" }) do
            if string.find(l, w, 1, true) then return "rf_wait" end
        end
        for _, w in ipairs({ "beli", "money", "afford" }) do
            if string.find(l, w, 1, true) then return "rf_beli" end
        end
        if string.find(l, "level", 1, true) then return "rf_level" end
        return nil
    end

    -- gọi server rồi chờ tối đa khoảng 1,5 giây xem kho đồ / Beli có đổi không
    local function attempt()
        local ok, res = pcall(function()
            local rf = questState.GachaRF()
            if rf then
                local reply = rf:InvokeServer({ Context = "Purchase", BoxName = "ZiolesGacha" })
                local t = os.clock()
                while os.clock() - t < 0.6 do
                    if beli() < b0 then return reply end
                    task.wait(0.05)
                end
            end
            return commF:InvokeServer("Cousin", "Buy")
        end)
        local got, paid
        for _ = 1, 30 do
            for name in pairs(fruitToolSet()) do
                if not before[name] then got = name end
            end
            paid = beli() < b0
            if got or not ok or refused(res) then break end
            task.wait(0.05)
        end
        return (got ~= nil or paid), got, res, ok
    end
    -- 1) quay ngay tại chỗ (đứng xa); 2) server không nhận thì mới bay tới đầu NPC, đứng im rồi quay lại
    local success, got, res, ok = attempt()
    if not success and not refused(res) then
        local pos, npcName = questState.FindNpc({ "gacha", "cousin" })
        if pos then
            local farming = getgenv().NghungConfig.AutoFarm
            getgenv().NghungConfig.AutoFarm = false -- không để cày cấp kéo đi giữa chừng
            local started = os.clock()
            if questState.GoTo(pos, npcName) then
                for _ = 1, 3 do
                    questState.Pin(pos, 6)
                    success, got, res, ok = attempt()
                    if success or refused(res) then break end
                    task.wait(1)
                end
            end
            getgenv().NghungConfig.AutoFarm = farming and (questState.FarmOffAt or -1) < started
        end
    end
    if not success and ok and not refused(res) then
        if questState.GachaByDialog("beli") then
            local t = os.clock()
            repeat
                for name in pairs(fruitToolSet()) do
                    if not before[name] then got = name end
                end
                success = got ~= nil or beli() < b0
                if not success then task.wait(0.1) end
            until success or os.clock() - t > 3
        end
    end
    questState.RfBusy = false

    if success then
        return true, got and T("rf_got", cleanFruitName(got)) or T("rf_got", "?")
    end
    if not ok then
        return false, T("rf_error")
    end
    local why = refused(res)
    if why then return false, T(why) end
    if beli() < 25000 then return false, T("rf_beli") end
    return false, T("rf_nores") .. " (server: " .. tostring(res) .. ")"
end

local Session = { Start = os.clock(), StartLevel = nil, LastExp = nil, ExpGained = 0, Fruits = 0 }
local unloaded = false

local storing = false
local function storeFruits()
    if storing then return end
    storing = true
    local commF = getCommF()
    local backpack = player:FindFirstChild("Backpack")
    local char = player.Character
    local stored = {}
    if commF and backpack and getgenv().NghungConfig.WeaponType ~= "Fruit" then
        local list = {}
        for _, item in ipairs(backpack:GetChildren()) do table.insert(list, item) end
        if char then
            for _, item in ipairs(char:GetChildren()) do table.insert(list, item) end
        end
        for _, tool in ipairs(list) do
            if tool:IsA("Tool") and (tool.ToolTip == "Blox Fruit" or string.find(string.lower(tool.Name), "fruit", 1, true)) then
                local fname = tool:GetAttribute("OriginalName") or tool.Name
                local ok, res = pcall(function()
                    return commF:InvokeServer("StoreFruit", fname, tool)
                end)
                if ok and res then
                    table.insert(stored, cleanFruitName(tool.Name))
                end
            end
        end
    end
    storing = false
    if #stored > 0 then
        notifyBanner(T("fruit_stored_title"), T("fruit_stored_body", table.concat(stored, ", ")), Accent, 3.5)
    end
end

local EspBoards = {}

local function clearEsp(fruit)
    local board = EspBoards[fruit]
    if board then
        if board.gui then board.gui:Destroy() end
        EspBoards[fruit] = nil
    end
end

local function updateFruitEsp()
    if not getgenv().NghungConfig.FruitESP then
        for fruit in pairs(EspBoards) do clearEsp(fruit) end
        return
    end
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local seen = {}
    for _, obj in ipairs(workspace:GetChildren()) do
        if isFruitObject(obj) then
            local handle = getFruitHandle(obj)
            if handle then
                seen[obj] = true
                local board = EspBoards[obj]
                if not board or not board.gui or not board.gui.Parent then
                    local gui = Instance.new("BillboardGui")
                    gui.Name = "BO_FruitESP"
                    gui.Adornee = handle
                    gui.AlwaysOnTop = true
                    gui.Size = UDim2.new(0, 160, 0, 34)
                    gui.StudsOffset = Vector3.new(0, 3, 0)
                    gui.LightInfluence = 0
                    gui.ResetOnSpawn = false
                    gui.Parent = ScreenGui
                    local label = Instance.new("TextLabel")
                    label.Size = UDim2.new(1, 0, 1, 0)
                    label.BackgroundTransparency = 1
                    label.TextColor3 = Color3.fromRGB(255, 205, 40)
                    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                    label.TextStrokeTransparency = 0.4
                    label.Font = Enum.Font.GothamBold
                    label.TextSize = 13
                    label.Parent = gui
                    board = { gui = gui, label = label }
                    EspBoards[obj] = board
                end
                local dist = root and math.floor((handle.Position - root.Position).Magnitude) or 0
                board.label.Text = string.format("%s\n%d m", cleanFruitName(obj.Name), dist)
            end
        end
    end
    for fruit in pairs(EspBoards) do
        if not seen[fruit] then clearEsp(fruit) end
    end
end

local function getQuestData(level, seaNum)
    if seaNum == 1 then
        if level < 10 then
            return { QuestName = "BanditQuest1", QuestIndex = 1,
                     Enemies = { "Bandit", "Băng Cướp" },
                     NPCPos = Vector3.new(1059, 16, 1544), MobPos = Vector3.new(1145, 17, 1630) }
        elseif level < 15 then
            return { QuestName = "JungleQuest", QuestIndex = 1,
                     Enemies = { "Monkey", "Khỉ" },
                     NPCPos = Vector3.new(-1598, 37, 153), MobPos = Vector3.new(-1754, 30, 3) }
        elseif level < 30 then
            return { QuestName = "JungleQuest", QuestIndex = 2,
                     Enemies = { "Gorilla", "Khỉ Đột" },
                     NPCPos = Vector3.new(-1598, 37, 153), MobPos = Vector3.new(-1237, 6, -486) }
        elseif level < 40 then
            return { QuestName = "BuggyQuest1", QuestIndex = 1,
                     Enemies = { "Pirate", "Hải Tặc" },
                     NPCPos = Vector3.new(-1141, 4, 3831), MobPos = Vector3.new(-1202, 4, 3915) }
        elseif level < 60 then
            return { QuestName = "BuggyQuest1", QuestIndex = 2,
                     Enemies = { "Brute", "Tên Hung Bạo", "Kẻ Hung Bạo" },
                     NPCPos = Vector3.new(-1141, 4, 3831), MobPos = Vector3.new(-1145, 14, 4350) }
        elseif level < 75 then
            return { QuestName = "DesertQuest", QuestIndex = 1,
                     Enemies = { "Desert Bandit", "Cướp Sa Mạc" },
                     NPCPos = Vector3.new(894, 6, 4392), MobPos = Vector3.new(932, 7, 4484) }
        elseif level < 90 then
            return { QuestName = "DesertQuest", QuestIndex = 2,
                     Enemies = { "Desert Officer", "Sĩ Quan Sa Mạc" },
                     NPCPos = Vector3.new(894, 6, 4392), MobPos = Vector3.new(1573, 14, 4159) }
        elseif level < 100 then
            return { QuestName = "SnowQuest", QuestIndex = 1,
                     Enemies = { "Snow Bandit", "Cướp Tuyết" },
                     NPCPos = Vector3.new(1389, 87, -1298), MobPos = Vector3.new(1354, 87, -1447) }
        elseif level < 120 then
            return { QuestName = "SnowQuest", QuestIndex = 2,
                     Enemies = { "Snowman", "Người Tuyết" },
                     NPCPos = Vector3.new(1389, 87, -1298), MobPos = Vector3.new(1198, 98, -1603) }
        elseif level < 150 then
            return { QuestName = "MarineQuest2", QuestIndex = 1,
                     Enemies = { "Chief Petty Officer", "Hạ Sĩ Quan" },
                     NPCPos = Vector3.new(-5039, 29, 4324), MobPos = Vector3.new(-4782, 13, 4345) }
        elseif level < 175 then
            return { QuestName = "SkyQuest", QuestIndex = 1,
                     Enemies = { "Sky Bandit", "Cướp Bầu Trời" },
                     NPCPos = Vector3.new(-5024, 794, -640), NPCName = "Sky Adventurer", MobPos = Vector3.new(-5092, 281, -1019) }
        elseif level < 190 then
            return { QuestName = "SkyQuest", QuestIndex = 2,
                     Enemies = { "Dark Master", "Bậc Thầy Bóng Tối" },
                     NPCPos = Vector3.new(-5024, 794, -640), NPCName = "Sky Adventurer", MobPos = Vector3.new(-5293, 505, -351) }
        elseif level < 210 then
            return { QuestName = "PrisonerQuest", QuestIndex = 1,
                     Enemies = { "Prisoner", "Tù Nhân" },
                     NPCPos = Vector3.new(5308, 2, 475), MobPos = Vector3.new(5325, 7, 443) }
        elseif level < 250 then
            return { QuestName = "PrisonerQuest", QuestIndex = 2,
                     Enemies = { "Dangerous Prisoner", "Tù Nhân Nguy Hiểm" },
                     NPCPos = Vector3.new(5308, 2, 475), MobPos = Vector3.new(5224, 9, 998) }
        elseif level < 275 then
            return { QuestName = "ColosseumQuest", QuestIndex = 1,
                     Enemies = { "Toga Warrior", "Chiến Binh Toga" },
                     NPCPos = Vector3.new(-1580, 7, -2986), MobPos = Vector3.new(-1820, 51, -2740) }
        elseif level < 300 then
            return { QuestName = "ColosseumQuest", QuestIndex = 2,
                     Enemies = { "Gladiator", "Đấu Sĩ" },
                     NPCPos = Vector3.new(-1580, 7, -2986), MobPos = Vector3.new(-1175, 12, -3214) }
        elseif level < 325 then
            return { QuestName = "MagmaQuest", QuestIndex = 1,
                     Enemies = { "Military Soldier", "Binh Lính Quân Đội" },
                     NPCPos = Vector3.new(-5313, 12, 8515), MobPos = Vector3.new(-5579, 17, 8355) }
        elseif level < 375 then
            return { QuestName = "MagmaQuest", QuestIndex = 2,
                     Enemies = { "Military Spy", "Điệp Viên Quân Đội" },
                     NPCPos = Vector3.new(-5313, 12, 8515), MobPos = Vector3.new(-5802, 86, 8828) }
        elseif level < 400 then
            return { QuestName = "FishmanQuest", QuestIndex = 1,
                     Enemies = { "Fishman Warrior", "Chiến Binh Người Cá" },
                     NPCPos = Vector3.new(61122, 18, 1569), MobPos = Vector3.new(60821, 24, 1398) }
        elseif level < 450 then
            return { QuestName = "FishmanQuest", QuestIndex = 2,
                     Enemies = { "Fishman Commando", "Đặc Công Người Cá" },
                     NPCPos = Vector3.new(61122, 18, 1569), MobPos = Vector3.new(61928, 25, 1331) }
        elseif level < 475 then
            return { QuestName = "SkyExp1Quest", QuestIndex = 1,
                     Enemies = { "God's Guard", "Cận Vệ Của Chúa" },
                     NPCPos = Vector3.new(-4721, 843, -1949), MobPos = Vector3.new(-4241, 1089, -404) }
        elseif level < 525 then
            return { QuestName = "SkyExp1Quest", QuestIndex = 2,
                     Enemies = { "Shanda" },
                     NPCPos = Vector3.new(-7859, 5544, -381), MobPos = Vector3.new(-5959, 5469, 1831) }
        elseif level < 550 then
            return { QuestName = "SkyExp2Quest", QuestIndex = 1,
                     Enemies = { "Royal Squad", "Đội Hoàng Gia" },
                     NPCPos = Vector3.new(-7906, 5635, -1411), MobPos = Vector3.new(-6798, 5552, 1214) }
        elseif level < 625 then
            return { QuestName = "SkyExp2Quest", QuestIndex = 2,
                     Enemies = { "Royal Soldier", "Lính Hoàng Gia" },
                     NPCPos = Vector3.new(-7906, 5635, -1411), MobPos = Vector3.new(-7064, 5541, 939) }
        elseif level < 650 then
            return { QuestName = "FountainQuest", QuestIndex = 1,
                     Enemies = { "Galley Pirate", "Hải Tặc Galley" },
                     NPCPos = Vector3.new(5259, 37, 4050), MobPos = Vector3.new(5551, 78, 3930) }
        else
            return { QuestName = "FountainQuest", QuestIndex = 2,
                     Enemies = { "Galley Captain", "Thuyền Trưởng Galley" },
                     NPCPos = Vector3.new(5259, 37, 4050), MobPos = Vector3.new(5747, 78, 4775) }
        end
    elseif seaNum == 2 then
        if level < 725 then
            return { QuestName = "Area1Quest", QuestIndex = 1,
                     Enemies = { "Raider", "Kẻ Cướp Bóc" },
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-746, 39, 2390) }
        elseif level < 775 then
            return { QuestName = "Area1Quest", QuestIndex = 2,
                     Enemies = { "Mercenary", "Lính Đánh Thuê" },
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-972, 73, 1419) }
        elseif level < 800 then
            return { QuestName = "Area2Quest", QuestIndex = 1,
                     Enemies = { "Swan Pirate", "Hải Tặc Swan" },
                     NPCPos = Vector3.new(632, 73, 918), MobPos = Vector3.new(878, 122, 1235) }
        elseif level < 875 then
            return { QuestName = "Area2Quest", QuestIndex = 2,
                     Enemies = { "Factory Staff", "Nhân Viên Nhà Máy" },
                     NPCPos = Vector3.new(632, 73, 918), MobPos = Vector3.new(295, 73, -56) }
        elseif level < 900 then
            return { QuestName = "MarineQuest3", QuestIndex = 1,
                     Enemies = { "Marine Lieutenant", "Trung Úy Hải Quân" },
                     NPCPos = Vector3.new(-2442, 73, -3219), MobPos = Vector3.new(-2821, 73, -3039) }
        elseif level < 950 then
            return { QuestName = "MarineQuest3", QuestIndex = 2,
                     Enemies = { "Marine Captain", "Thuyền Trưởng Hải Quân" },
                     NPCPos = Vector3.new(-2442, 73, -3219), MobPos = Vector3.new(-1861, 73, -3254) }
        elseif level < 975 then
            return { QuestName = "ZombieQuest", QuestIndex = 1,
                     Enemies = { "Zombie" },
                     NPCPos = Vector3.new(-5497, 47, -795), MobPos = Vector3.new(-5657, 78, -928) }
        elseif level < 1000 then
            return { QuestName = "ZombieQuest", QuestIndex = 2,
                     Enemies = { "Vampire", "Ma Cà Rồng" },
                     NPCPos = Vector3.new(-5497, 47, -795), MobPos = Vector3.new(-6037, 32, -1340) }
        elseif level < 1050 then
            return { QuestName = "SnowMountainQuest", QuestIndex = 1,
                     Enemies = { "Snow Trooper", "Lính Tuyết" },
                     NPCPos = Vector3.new(609, 401, -5372), MobPos = Vector3.new(549, 427, -5563) }
        elseif level < 1100 then
            return { QuestName = "SnowMountainQuest", QuestIndex = 2,
                     Enemies = { "Winter Warrior", "Chiến Binh Mùa Đông" },
                     NPCPos = Vector3.new(609, 401, -5372), MobPos = Vector3.new(1142, 475, -5180) }
        elseif level < 1125 then
            return { QuestName = "IceSideQuest", QuestIndex = 1,
                     Enemies = { "Lab Subordinate", "Thuộc Hạ Phòng Thí Nghiệm" },
                     NPCPos = Vector3.new(-6064, 15, -4902), MobPos = Vector3.new(-5707, 15, -4513) }
        elseif level < 1175 then
            return { QuestName = "IceSideQuest", QuestIndex = 2,
                     Enemies = { "Horned Warrior", "Chiến Binh Có Sừng" },
                     NPCPos = Vector3.new(-6064, 15, -4902), MobPos = Vector3.new(-6341, 15, -5723) }
        elseif level < 1200 then
            return { QuestName = "FireSideQuest", QuestIndex = 1,
                     Enemies = { "Magma Ninja", "Ninja Dung Nham" },
                     NPCPos = Vector3.new(-5428, 15, -5299), MobPos = Vector3.new(-5449, 76, -5808) }
        elseif level < 1250 then
            return { QuestName = "FireSideQuest", QuestIndex = 2,
                     Enemies = { "Lava Pirate", "Hải Tặc Dung Nham" },
                     NPCPos = Vector3.new(-5428, 15, -5299), MobPos = Vector3.new(-5213, 49, -4701) }
        elseif level < 1275 then
            return { QuestName = "ShipQuest1", QuestIndex = 1,
                     Enemies = { "Ship Deckhand", "Thủy Thủ Tàu" },
                     NPCPos = Vector3.new(1037, 125, 32911), MobPos = Vector3.new(1212, 150, 33059) }
        elseif level < 1300 then
            return { QuestName = "ShipQuest1", QuestIndex = 2,
                     Enemies = { "Ship Engineer", "Kỹ Sư Tàu" },
                     NPCPos = Vector3.new(1037, 125, 32911), MobPos = Vector3.new(919, 43, 32777) }
        elseif level < 1325 then
            return { QuestName = "ShipQuest2", QuestIndex = 1,
                     Enemies = { "Ship Steward", "Quản Gia Tàu" },
                     NPCPos = Vector3.new(968, 125, 33244), MobPos = Vector3.new(919, 129, 33436) }
        elseif level < 1350 then
            return { QuestName = "ShipQuest2", QuestIndex = 2,
                     Enemies = { "Ship Officer", "Sĩ Quan Tàu" },
                     NPCPos = Vector3.new(968, 125, 33244), MobPos = Vector3.new(1036, 181, 33315) }
        elseif level < 1375 then
            return { QuestName = "FrostQuest", QuestIndex = 1,
                     Enemies = { "Arctic Warrior", "Chiến Binh Bắc Cực" },
                     NPCPos = Vector3.new(5667, 26, -6486), MobPos = Vector3.new(5935, 77, -6472) }
        elseif level < 1425 then
            return { QuestName = "FrostQuest", QuestIndex = 2,
                     Enemies = { "Snow Lurker", "Kẻ Rình Rập Tuyết" },
                     NPCPos = Vector3.new(5667, 26, -6486), MobPos = Vector3.new(5628, 58, -6618) }
        elseif level < 1450 then
            return { QuestName = "ForgottenQuest", QuestIndex = 1,
                     Enemies = { "Sea Soldier", "Lính Biển" },
                     NPCPos = Vector3.new(-3054, 235, -10142), MobPos = Vector3.new(-3028, 64, -9775) }
        else
            return { QuestName = "ForgottenQuest", QuestIndex = 2,
                     Enemies = { "Water Fighter", "Võ Sĩ Nước" },
                     NPCPos = Vector3.new(-3054, 235, -10142), MobPos = Vector3.new(-3352, 285, -10534) }
        end
    elseif seaNum == 3 then
        if level < 1525 then
            return { QuestName = "PiratePortQuest", QuestIndex = 1,
                     Enemies = { "Pirate Millionaire" },
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-245, 47, 5584) }
        elseif level < 1575 then
            return { QuestName = "PiratePortQuest", QuestIndex = 2,
                     Enemies = { "Pistol Billionaire" },
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-187, 86, 6013) }
        elseif level < 1600 then
            return { QuestName = "AmazonQuest", QuestIndex = 1,
                     Enemies = { "Dragon Crew Warrior" },
                     NPCPos = Vector3.new(5832, 51, -1101), MobPos = Vector3.new(6141, 51, -1340) }
        elseif level < 1625 then
            return { QuestName = "AmazonQuest", QuestIndex = 2,
                     Enemies = { "Dragon Crew Archer" },
                     NPCPos = Vector3.new(5832, 51, -1101), MobPos = Vector3.new(6616, 441, 449) }
        elseif level < 1650 then
            return { QuestName = "AmazonQuest2", QuestIndex = 1,
                     Enemies = { "Female Islander" },
                     NPCPos = Vector3.new(5446, 601, 749), MobPos = Vector3.new(4685, 735, 815) }
        elseif level < 1700 then
            return { QuestName = "AmazonQuest2", QuestIndex = 2,
                     Enemies = { "Giant Islander" },
                     NPCPos = Vector3.new(5446, 601, 749), MobPos = Vector3.new(4729, 590, -36) }
        elseif level < 1725 then
            return { QuestName = "MarineTreeIsland", QuestIndex = 1,
                     Enemies = { "Marine Commodore" },
                     NPCPos = Vector3.new(2180, 28, -6740), MobPos = Vector3.new(2286, 73, -7158) }
        elseif level < 1775 then
            return { QuestName = "MarineTreeIsland", QuestIndex = 2,
                     Enemies = { "Marine Rear Admiral" },
                     NPCPos = Vector3.new(2180, 28, -6740), MobPos = Vector3.new(3656, 160, -7001) }
        elseif level < 1800 then
            return { QuestName = "DeepForestIsland3", QuestIndex = 1,
                     Enemies = { "Fishman Raider" },
                     NPCPos = Vector3.new(-10581, 330, -8761), MobPos = Vector3.new(-10407, 331, -8368) }
        elseif level < 1825 then
            return { QuestName = "DeepForestIsland3", QuestIndex = 2,
                     Enemies = { "Fishman Captain" },
                     NPCPos = Vector3.new(-10581, 330, -8761), MobPos = Vector3.new(-10994, 352, -9002) }
        elseif level < 1850 then
            return { QuestName = "DeepForestIsland", QuestIndex = 1,
                     Enemies = { "Forest Pirate" },
                     NPCPos = Vector3.new(-13234, 331, -7625), MobPos = Vector3.new(-13274, 332, -7769) }
        elseif level < 1900 then
            return { QuestName = "DeepForestIsland", QuestIndex = 2,
                     Enemies = { "Mythological Pirate" },
                     NPCPos = Vector3.new(-13234, 331, -7625), MobPos = Vector3.new(-13680, 501, -6991) }
        elseif level < 1925 then
            return { QuestName = "DeepForestIsland2", QuestIndex = 1,
                     Enemies = { "Jungle Pirate" },
                     NPCPos = Vector3.new(-12680, 388, -9902), MobPos = Vector3.new(-12256, 331, -10485) }
        elseif level < 1975 then
            return { QuestName = "DeepForestIsland2", QuestIndex = 2,
                     Enemies = { "Musketeer Pirate" },
                     NPCPos = Vector3.new(-12680, 388, -9902), MobPos = Vector3.new(-13457, 391, -9859) }
        elseif level < 2000 then
            return { QuestName = "HauntedQuest1", QuestIndex = 1,
                     Enemies = { "Reborn Skeleton" },
                     NPCPos = Vector3.new(-9479, 141, 5566), MobPos = Vector3.new(-8763, 165, 6159) }
        elseif level < 2025 then
            return { QuestName = "HauntedQuest1", QuestIndex = 2,
                     Enemies = { "Living Zombie" },
                     NPCPos = Vector3.new(-9479, 141, 5566), MobPos = Vector3.new(-10144, 138, 5838) }
        elseif level < 2050 then
            return { QuestName = "HauntedQuest2", QuestIndex = 1,
                     Enemies = { "Demonic Soul" },
                     NPCPos = Vector3.new(-9516, 172, 6078), MobPos = Vector3.new(-9505, 172, 6158) }
        elseif level < 2075 then
            return { QuestName = "HauntedQuest2", QuestIndex = 2,
                     Enemies = { "Posessed Mummy" },
                     NPCPos = Vector3.new(-9516, 172, 6078), MobPos = Vector3.new(-9582, 6, 6205) }
        elseif level < 2100 then
            return { QuestName = "NutsIslandQuest", QuestIndex = 1,
                     Enemies = { "Peanut Scout" },
                     NPCPos = Vector3.new(-2104, 38, -10194), MobPos = Vector3.new(-2143, 47, -10029) }
        elseif level < 2125 then
            return { QuestName = "NutsIslandQuest", QuestIndex = 2,
                     Enemies = { "Peanut President" },
                     NPCPos = Vector3.new(-2104, 38, -10194), MobPos = Vector3.new(-1859, 38, -10422) }
        elseif level < 2150 then
            return { QuestName = "IceCreamIslandQuest", QuestIndex = 1,
                     Enemies = { "Ice Cream Chef" },
                     NPCPos = Vector3.new(-820, 65, -10965), MobPos = Vector3.new(-872, 65, -10919) }
        elseif level < 2200 then
            return { QuestName = "IceCreamIslandQuest", QuestIndex = 2,
                     Enemies = { "Ice Cream Commander" },
                     NPCPos = Vector3.new(-820, 65, -10965), MobPos = Vector3.new(-558, 112, -11290) }
        elseif level < 2225 then
            return { QuestName = "CakeQuest1", QuestIndex = 1,
                     Enemies = { "Cookie Crafter" },
                     NPCPos = Vector3.new(-2021, 37, -12028), MobPos = Vector3.new(-2374, 37, -12125) }
        elseif level < 2250 then
            return { QuestName = "CakeQuest1", QuestIndex = 2,
                     Enemies = { "Cake Guard" },
                     NPCPos = Vector3.new(-2021, 37, -12028), MobPos = Vector3.new(-1598, 43, -12244) }
        elseif level < 2275 then
            return { QuestName = "CakeQuest2", QuestIndex = 1,
                     Enemies = { "Baking Staff" },
                     NPCPos = Vector3.new(-1927, 37, -12842), MobPos = Vector3.new(-1887, 77, -12998) }
        elseif level < 2300 then
            return { QuestName = "CakeQuest2", QuestIndex = 2,
                     Enemies = { "Head Baker" },
                     NPCPos = Vector3.new(-1927, 37, -12842), MobPos = Vector3.new(-2216, 82, -12869) }
        elseif level < 2325 then
            return { QuestName = "ChocQuest1", QuestIndex = 1,
                     Enemies = { "Cocoa Warrior" },
                     NPCPos = Vector3.new(233, 29, -12201), MobPos = Vector3.new(-21, 80, -12352) }
        elseif level < 2350 then
            return { QuestName = "ChocQuest1", QuestIndex = 2,
                     Enemies = { "Chocolate Bar Battler" },
                     NPCPos = Vector3.new(233, 29, -12201), MobPos = Vector3.new(582, 77, -12463) }
        elseif level < 2375 then
            return { QuestName = "ChocQuest2", QuestIndex = 1,
                     Enemies = { "Sweet Thief" },
                     NPCPos = Vector3.new(150, 30, -12774), MobPos = Vector3.new(165, 76, -12600) }
        elseif level < 2400 then
            return { QuestName = "ChocQuest2", QuestIndex = 2,
                     Enemies = { "Candy Rebel" },
                     NPCPos = Vector3.new(150, 30, -12774), MobPos = Vector3.new(134, 77, -12876) }
        elseif level < 2425 then
            return { QuestName = "CandyQuest1", QuestIndex = 1,
                     Enemies = { "Candy Pirate" },
                     NPCPos = Vector3.new(-1150, 20, -14446), MobPos = Vector3.new(-1310, 20, -14500) }
        elseif level < 2450 then
            return { QuestName = "CandyQuest1", QuestIndex = 2,
                     Enemies = { "Snow Demon" },
                     NPCPos = Vector3.new(-1150, 20, -14446), MobPos = Vector3.new(-880, 20, -14500) }
        elseif level < 2475 then
            return { QuestName = "TikiQuest1", QuestIndex = 1,
                     Enemies = { "Isle Outlaw" },
                     NPCPos = Vector3.new(-16547, 55, -173), MobPos = Vector3.new(-16442, 116, -264) }
        elseif level < 2500 then
            return { QuestName = "TikiQuest1", QuestIndex = 2,
                     Enemies = { "Island Boy" },
                     NPCPos = Vector3.new(-16547, 55, -173), MobPos = Vector3.new(-16901, 84, -192) }
        elseif level < 2525 then
            return { QuestName = "TikiQuest2", QuestIndex = 1,
                     Enemies = { "Sun-kissed Warrior" },
                     NPCPos = Vector3.new(-16539, 55, 1051), MobPos = Vector3.new(-16349, 86, 1004) }
        else
            return { QuestName = "TikiQuest2", QuestIndex = 2,
                     Enemies = { "Isle Champion" },
                     NPCPos = Vector3.new(-16539, 55, 1051), MobPos = Vector3.new(-16634, 85, 1106) }
        end
    end
    return nil
end

-- Lấy tên quái + NPC từ dữ liệu của chính game (ReplicatedStorage.Quests / GuideModule)
do
    local raw = getQuestData
    -- bảng gốc (toạ độ NPC + quái cùng đảo) để đối chiếu khi dữ liệu game trả NPC ở tầng đảo khác
    local staticCache = {}
    local function staticEntry(name, idx, seaNum)
        local key = tostring(seaNum) .. "|" .. tostring(name) .. "|" .. tostring(idx)
        local c = staticCache[key]
        if c ~= nil then return c or nil end
        c = false
        for L = 1, 2800 do
            local ok, e = pcall(raw, L, seaNum)
            if ok and type(e) == "table" and e.QuestName == name and e.QuestIndex == idx and e.NPCPos and e.MobPos then
                c = { NPCPos = e.NPCPos, MobPos = e.MobPos }
                break
            end
        end
        staticCache[key] = c
        return c or nil
    end
    -- Đảo trời trên cùng (Sea 1, cấp 450-624) đã làm lại ở Update 30: chỉ lấy toạ độ từ game, không dùng toạ độ cứng cũ
    local function liveSpawns(names)
        local want, list = {}, {}
        local function clean(n)
            n = string.lower(n):gsub("%s*%[.-%]%s*", ""):gsub("%s*%d+$", "")
            return n
        end
        for _, n in ipairs(names) do want[clean(n)] = true end
        local origin = workspace:FindFirstChild("_WorldOrigin")
        for _, folder in ipairs({ origin and origin:FindFirstChild("EnemySpawns") or false,
                                  workspace:FindFirstChild("Enemies") or false }) do
            if folder then
                for _, m in ipairs(folder:GetChildren()) do
                    if want[clean(m.Name)] then
                        if m:IsA("BasePart") then
                            list[#list + 1] = m.Position
                        elseif m:IsA("Model") then
                            list[#list + 1] = m:GetPivot().Position
                        end
                    end
                end
            end
        end
        return list
    end
    local function nearestOf(list, ref)
        local best, bd = nil, math.huge
        for _, p in ipairs(list) do
            local d = (p - ref).Magnitude
            if d < bd then best, bd = p, d end
        end
        return best, bd
    end

    getQuestData = function(level, seaNum)
        local q = raw(level, seaNum)
        -- chọn nhiệm vụ theo dữ liệu thật của game: LevelReq cao nhất ≤ cấp hiện tại mà có NPC phát ở sea này
        pcall(function()
            local quests = require(ReplicatedStorage.Quests)
            local lvHas = {}
            for _, npc in pairs(require(ReplicatedStorage.GuideModule).Data.NPCList) do
                for _, L in ipairs(npc.Levels or {}) do lvHas[L] = true end
            end
            local bName, bIdx, bReq
            for name, list in pairs(quests) do
                if type(list) == "table" then
                    for idx, info in pairs(list) do
                        local solo = type(info) == "table" and type(info.Task) == "table" -- nhiệm vụ boss (chỉ cần giết 1)
                        if solo then
                            for _, count in pairs(info.Task) do
                                if count ~= 1 then solo = false break end
                            end
                        end
                        -- bỏ nhiệm vụ cốt truyện (Bartilo, Citizen: đòi giết 50 con), không dùng để cày cấp
                        local story = name == "BartiloQuest" or name == "CitizenQuest"
                        if type(info) == "table" and type(info.Task) == "table" then
                            for _, count in pairs(info.Task) do
                                if count > 15 then story = true end
                            end
                        end
                        if not solo and not story and type(info) == "table" and type(info.LevelReq) == "number" and info.LevelReq <= level
                            and lvHas[info.LevelReq] and type(info.Task) == "table"
                            and (not bReq or info.LevelReq > bReq) then
                            bName, bIdx, bReq = name, idx, info.LevelReq
                        end
                    end
                end
            end
            local cur = q and quests[q.QuestName] and quests[q.QuestName][q.QuestIndex]
            local fixed = (seaNum == 2 or (seaNum == 3 and level < 2550))
                and cur and (cur.LevelReq or 0) <= level
            if bName and not fixed and (not q or q.QuestName ~= bName or q.QuestIndex ~= bIdx) then
                q = { QuestName = bName, QuestIndex = bIdx, Enemies = {}, Rebuilt = true }
            end
        end)
        if not q then return q end
        pcall(function()
            local info = require(ReplicatedStorage.Quests)[q.QuestName][q.QuestIndex]
            for mob in pairs(info.Task) do
                if not table.find(q.Enemies, mob) then table.insert(q.Enemies, 1, mob) end
            end
            if seaNum == 1 and info.LevelReq >= 450 and info.LevelReq < 625 then
                local spawns = liveSpawns(q.Enemies)
                local npcPos, npcName, bestD = nil, nil, math.huge
                for key, npc in pairs(require(ReplicatedStorage.GuideModule).Data.NPCList) do
                    if table.find(npc.Levels, info.LevelReq) then
                        local pos
                        if typeof(key) == "CFrame" then pos = key.Position
                        elseif key:IsA("BasePart") then pos = key.Position
                        else pos = key:GetPivot().Position end
                        -- nhiều NPC cùng cấp: lấy NPC gần chỗ quái thật nhất
                        local _, d = nearestOf(spawns, pos)
                        if not npcPos or d < bestD then npcPos, npcName, bestD = pos, npc.NPCName, d end
                    end
                end
                if npcPos then
                    q.NPCPos, q.NPCName, q.Exact, q.NPCAlt = npcPos, npcName, true, nil
                    q.MobPos = nearestOf(spawns, npcPos) or npcPos
                elseif spawns[1] then
                    -- game không trả NPC: bay tới bãi quái rồi dò NPC thật quanh đó
                    q.NPCPos, q.MobPos, q.NPCName, q.Exact, q.NPCAlt = spawns[1], spawns[1], nil, false, nil
                end
                return
            end
            local st = staticEntry(q.QuestName, q.QuestIndex, seaNum)
            local chosen
            for key, npc in pairs(require(ReplicatedStorage.GuideModule).Data.NPCList) do
                if table.find(npc.Levels, info.LevelReq) then
                    local pos
                    if typeof(key) == "CFrame" then pos = key.Position
                    elseif key:IsA("BasePart") then pos = key.Position
                    else pos = key:GetPivot().Position end
                    local cand = { pos = pos, name = npc.NPCName }
                    -- có nhiều NPC cùng cấp: lấy NPC gần vị trí đúng đảo nhất
                    if not chosen or (st and (pos - st.NPCPos).Magnitude < (chosen.pos - st.NPCPos).Magnitude) then
                        chosen = cand
                    end
                end
            end
            if chosen then
                if st and math.abs(chosen.pos.Y - st.MobPos.Y) > 2500 and math.abs(st.NPCPos.Y - st.MobPos.Y) < 2500 then
                    -- NPC của game nằm đảo trời khác tầng với quái (bay lên nhận rồi lại bay xuống đánh):
                    -- đi NPC cùng tầng với quái trước; nhận không được 2 lần thì thử NPC của game
                    -- khoá vào NPC cùng tầng (toạ độ chắc chắn), giữ NPC của game làm phương án dự phòng
                    q.NPCPos, q.MobPos, q.Exact, q.NPCAlt = st.NPCPos, st.MobPos, true, chosen.pos
                else
                    q.NPCPos, q.NPCName, q.Exact = chosen.pos, chosen.name or q.NPCName, true
                    if q.Rebuilt or not q.MobPos then q.MobPos = chosen.pos end -- toạ độ quái thật dò sau từ điểm hồi sinh
                end
            end
        end)
        return q
    end
end

local currentTween = nil
local currentGoalPos = nil
local lastTeleportTry = 0
local travel = { final = nil, scale = 1, rubber = 0, cool = 0, start = nil, goal = nil, t0 = 0, dur = 1 }

function stopTween()
    currentGoalPos = nil
    if currentTween then
        pcall(function()
            currentTween:Cancel()
        end)
        currentTween = nil
    end
end

-- ghim nhân vật đứng im một chỗ (không rơi xuống nước) trong vài giây
function questState.Pin(pos, seconds)
    questState.PinAt, questState.PinUntil = pos, os.clock() + seconds
end

function holdPosition()
    stopTween()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end
end

-- Xoáy nước vào Underwater City: tìm trong map hiện tại (Sea 1 đã được làm lại nên toạ độ cũ có thể lệch)
local whirlpoolCache = { pos = nil, part = nil, at = -100 }
local function findWhirlpool()
    local c = whirlpoolCache
    if c.part and c.part.Parent then return c.part.Position, c.part end
    if os.clock() - c.at < 20 then return c.pos end
    c.at = os.clock()
    pcall(function()
        for _, o in ipairs(workspace:GetDescendants()) do
            if string.find(string.lower(o.Name), "whirlpool", 1, true) then
                local part = o:IsA("BasePart") and o
                    or (o:IsA("Model") and (o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)))
                if part and part.Position.X < 40000 then
                    c.part, c.pos = part, part.Position
                    break
                end
            end
        end
    end)
    return c.pos, c.part
end

-- tới điểm dịch chuyển thì dừng 1 giây rồi mới kích hoạt
local function portalDwell(now)
    if now - (questState.DwellLast or -100) > 1 then questState.DwellAt = now end
    questState.DwellLast = now
    return now - questState.DwellAt >= 1
end

local function handleSpecialIslandTravel(targetPos, seaNum)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return false end

    local now = os.clock()
    local commF = getCommF()
    local myPos = root.Position

    if seaNum == 1 then
        -- đảo trời trên cùng: bay thẳng tới toạ độ thật, không qua cổng toạ độ cũ

        if targetPos.X > 50000 and myPos.X < 40000 then
            questState.WaterOk = now + 3 -- đang đi vào xoáy nước: được phép xuống nước
            -- thử vào thẳng bằng lệnh của game trước, không được thì bay tới đúng xoáy nước hiện tại
            if commF and (now - (questState.DirectTry or -100)) > 8 then
                questState.DirectTry = now
                task.spawn(function()
                    pcall(function() commF:InvokeServer("requestEntrance", Vector3.new(61163, 11, 1819)) end)
                end)
                return true
            end
            local whirlpoolPos, whirlpoolPart = findWhirlpool()
            whirlpoolPos = whirlpoolPos or Vector3.new(4079, 2, -1815)
            do -- tìm mặt nước thật và lơ lửng cao hơn 8 studs (chạm xoáy bằng firetouch / lệnh, không cần lặn)
                local ok, surf = pcall(function()
                    local rp = RaycastParams.new()
                    rp.IgnoreWater = false
                    local hit = workspace:Raycast(Vector3.new(whirlpoolPos.X, 600, whirlpoolPos.Z), Vector3.new(0, -1200, 0), rp)
                    return hit and hit.Position.Y
                end)
                local y = (ok and surf) and surf or math.max(whirlpoolPos.Y, 0)
                whirlpoolPos = Vector3.new(whirlpoolPos.X, math.max(y, whirlpoolPos.Y) + 8, whirlpoolPos.Z)
            end
            if (myPos - whirlpoolPos).Magnitude > 25 then
                return false, whirlpoolPos
            else
                holdPosition()
                if not portalDwell(now) then return true end
                if whirlpoolPart and firetouchinterest then
                    pcall(function()
                        firetouchinterest(root, whirlpoolPart, 0)
                        task.wait()
                        firetouchinterest(root, whirlpoolPart, 1)
                    end)
                end
                if commF and (now - lastTeleportTry) > 1.2 then
                    lastTeleportTry = now
                    pcall(function()
                        commF:InvokeServer("requestEntrance", Vector3.new(61163, 11, 1819))
                    end)
                end
                return true
            end
        end

        if targetPos.X < 40000 and myPos.X > 50000 then
            -- tìm cổng (Portal) trong thành phố để đi lên; không thấy thì dùng toạ độ lối ra cũ
            local cityPortal
            if os.clock() - (questState.CityPortalAt or -100) > 6 then
                questState.CityPortalAt = os.clock()
                questState.CityPortal = nil
                pcall(function()
                    local best, bd
                    for _, o in ipairs(workspace:GetDescendants()) do
                        local n = string.lower(o.Name)
                        if (string.find(n, "portal", 1, true) or string.find(n, "exit", 1, true))
                            and not o:FindFirstAncestor("NPCs") and not o:FindFirstAncestor("Enemies") then
                            local part = o:IsA("BasePart") and o
                                or (o:IsA("Model") and (o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)))
                            if part and part.Position.X > 50000 then
                                local d = (part.Position - myPos).Magnitude
                                if not bd or d < bd then best, bd = part, d end
                            end
                        end
                    end
                    questState.CityPortal = best
                end)
            end
            cityPortal = questState.CityPortal
            if cityPortal and cityPortal.Parent then
                if (myPos - cityPortal.Position).Magnitude > 12 then
                    return false, cityPortal.Position
                end
                holdPosition()
                if not portalDwell(now) then return true end
                if firetouchinterest then
                    pcall(function()
                        firetouchinterest(root, cityPortal, 0)
                        task.wait()
                        firetouchinterest(root, cityPortal, 1)
                    end)
                end
                return true
            end
            local fishmanExit = Vector3.new(61163, 11, 1819)
            if (myPos - fishmanExit).Magnitude > 15 then
                return false, fishmanExit
            else
                holdPosition()
                if not portalDwell(now) then return true end
                if commF and (now - lastTeleportTry) > 1.2 then
                    lastTeleportTry = now
                    pcall(function()
                        -- thử toạ độ xoáy nước mới trước, rồi tới toạ độ cũ
                        questState.ExitN = (questState.ExitN or 0) + 1
                        commF:InvokeServer("requestEntrance",
                            questState.ExitN % 2 == 1 and Vector3.new(4079, 6, -1815) or Vector3.new(3864, 6, -1926))
                    end)
                end
                return true
            end
        end

    elseif seaNum == 2 then
        if targetPos.Z > 25000 and myPos.Z < 15000 then
            local shipEntrance = Vector3.new(-6508, 89, -132)
            if (myPos - shipEntrance).Magnitude > 14 then
                return false, shipEntrance
            else
                holdPosition()
                if not portalDwell(now) then return true end
                if commF and (now - lastTeleportTry) > 1.2 then
                    lastTeleportTry = now
                    pcall(function()
                        commF:InvokeServer("requestEntrance", Vector3.new(923, 126, 32852))
                    end)
                end
                return true
            end
        end

        if targetPos.Z < 15000 and myPos.Z > 25000 then
            local shipExit = Vector3.new(923, 126, 32852)
            if (myPos - shipExit).Magnitude > 14 then
                return false, shipExit
            else
                holdPosition()
                if not portalDwell(now) then return true end
                if commF and (now - lastTeleportTry) > 1.2 then
                    lastTeleportTry = now
                    pcall(function()
                        commF:InvokeServer("requestEntrance", Vector3.new(-6508, 89, -132))
                    end)
                end
                return true
            end
        end

    elseif seaNum == 3 then
        local isTargetHydra = (targetPos - Vector3.new(5749, 611, -276)).Magnitude < 2200
        local isMyHydra = (myPos - Vector3.new(5749, 611, -276)).Magnitude < 2200
        if isTargetHydra and not isMyHydra and (myPos - targetPos).Magnitude > 3500 then
            if commF and (now - lastTeleportTry) > 2 then
                lastTeleportTry = now
                pcall(function()
                    commF:InvokeServer("requestEntrance", Vector3.new(5749, 611, -276))
                end)
                return true
            end
        end
    end

    return false, nil
end

local PORTALS = {
    [1] = { Vector3.new(4079, 6, -1815), Vector3.new(61163, 11, 1819),
            Vector3.new(-4607.8, 872.5, -1667.6), Vector3.new(-7894.6, 5547.1, -380.3) },
    [2] = { Vector3.new(-6508, 89, -132), Vector3.new(923, 126, 32852), Vector3.new(2284, 15, 905), Vector3.new(-288, 306, 598) },
    [3] = { Vector3.new(-12463, 375, -7549), Vector3.new(5749, 611, -276), Vector3.new(-5075.5, 314.5, -3150) },
}
local portalFailed, portalPending = {}, nil

local function tryPortal(root, targetPos, seaNum)
    local now = os.clock()
    if portalPending then
        if now - portalPending.at < 1.5 then return true end
        if (root.Position - portalPending.pos).Magnitude > 800 then
            portalFailed[portalPending.pos] = now + 60 -- chưa mở khoá thì bay bình thường
        end
        portalPending = nil
    end
    local best, bestDist = nil, (root.Position - targetPos).Magnitude - 300
    for _, pos in ipairs(PORTALS[seaNum] or {}) do
        local d = (pos - targetPos).Magnitude
        if d < bestDist and (portalFailed[pos] or 0) < now then
            best, bestDist = pos, d
        end
    end
    local commF = getCommF()
    if not best or not commF then return false end
    -- dùng cổng quá 3 lần trong 40 giây = đang lặp (bị đưa đi rồi quay lại): tắt dùng cổng 2 phút, bay thường
    questState.PortalLog = questState.PortalLog or {}
    local log = {}
    for _, t in ipairs(questState.PortalLog) do if now - t < 40 then table.insert(log, t) end end
    questState.PortalLog = log
    if #log >= 3 then
        for _, pos in ipairs(PORTALS[seaNum] or {}) do portalFailed[pos] = now + 120 end
        questState.PortalLog = {}
        return false
    end
    table.insert(questState.PortalLog, now)
    stopTween()
    travel.final = nil
    portalPending = { pos = best, at = now }
    task.spawn(function()
        pcall(function() commF:InvokeServer("requestEntrance", best) end)
    end)
    return true
end

-- ═══════════ CỔNG ĐẢO TRỜI (Sea 1): tự nhớ chỗ dịch chuyển lên / xuống ═══════════
do
    local sea = (getCurrentSea())
    local FILE = "BananaOtter_Portals2_Sea" .. sea .. ".json" -- file mới: bỏ các cổng ghi nhầm trước đây
    local Http = game:GetService("HttpService")
    local links, lastPos, lastChar = {}, nil, nil
    local trail = {}

    pcall(function()
        if isfile and readfile and isfile(FILE) then
            for _, l in ipairs(Http:JSONDecode(readfile(FILE))) do
                links[#links + 1] = { from = Vector3.new(l[1], l[2], l[3]), to = Vector3.new(l[4], l[5], l[6]),
                    pit = l[7] == 1 or nil, door = l[7] == 2 or nil }
            end
        end
    end)

    -- toạ độ đo trong game: cửa trắng (đi xuống) và hố mây (đi lên). Đi qua thật sẽ được ghi đè bằng toạ độ chính xác
    if sea == 1 then
        local top, mid = Vector3.new(-6022, 5469, 2212), Vector3.new(-4166, 1092, -347)
        for _, seed in ipairs({
            { from = top, to = mid, door = true },
            { from = Vector3.new(-4209, 1092, -386), to = top, pit = true },
            { from = mid, to = top, pit = true },
        }) do
            local have = false
            for _, l in ipairs(links) do
                if (l.from - seed.from).Magnitude < 30 then
                    l.pit, l.door, l.seed, have = seed.pit, seed.door, true, true
                end
            end
            if not have then
                seed.seed = true
                links[#links + 1] = seed
            end
        end
    end

    local function save()
        pcall(function()
            local out = {}
            for _, l in ipairs(links) do
                out[#out + 1] = { l.from.X, l.from.Y, l.from.Z, l.to.X, l.to.Y, l.to.Z, l.pit and 1 or l.door and 2 or 0 }
            end
            writefile(FILE, Http:JSONEncode(out))
        end)
    end

    -- bị đưa đi xa trong 1 khung hình = vừa đi qua cổng (bay thường không nhảy được như vậy)
    RunService.Heartbeat:Connect(function()
        local ch = player.Character
        local r = ch and ch:FindFirstChild("HumanoidRootPart")
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if not r or not hum or hum.Health <= 0 then lastPos = nil return end
        local pos = r.Position
        local jump = (ch == lastChar and lastPos) and (pos - lastPos).Magnitude or 0
        local byRemote = portalPending ~= nil or os.clock() - lastTeleportTry < 4 -- dịch chuyển bằng lệnh: không phải cổng chạm
        local now = os.clock()
        local pulledBack = false -- bị kéo về chỗ vừa đi qua: không phải cổng
        if jump > 500 then
            for _, h in ipairs(trail) do
                if now - h.t < 5 and (h.pos - pos).Magnitude < 150 then pulledBack = true break end
            end
        end
        if not byRemote and not pulledBack and jump > 500 then
            local found
            for _, l in ipairs(links) do
                if (l.from - lastPos).Magnitude < 150 then found = l break end
            end
            if not found then
                found = {}
                links[#links + 1] = found
            end
            found.from, found.to, found.since, found.off, found.fails = lastPos, pos, nil, nil, 0
            travel.scale, travel.cool = 1, 0
            save()
        end
        lastPos, lastChar = pos, ch
        if not trail[1] or now - trail[#trail].t > 0.4 then
            trail[#trail + 1] = { pos = pos, t = now }
            if #trail > 14 then table.remove(trail, 1) end
        end
    end)

    -- chưa biết cổng mà phải đổi tầng cao: thử chạm các cổng quanh đây (đi được thì tự nhớ)
    local probe = { list = {}, at = -100, tried = {}, part = nil, since = nil }
    local function isPortalName(n)
        n = string.lower(n)
        if string.find(n, "raid", 1, true) or string.find(n, "boat", 1, true) or string.find(n, "shop", 1, true) then return false end
        return string.find(n, "portal", 1, true) or string.find(n, "entrance", 1, true) or string.find(n, "teleport", 1, true)
    end
    function questState.ProbePortal(myPos, targetPos)
        if math.abs(targetPos.Y - myPos.Y) < 1500 then return nil end
        local now = os.clock()
        if now - probe.at > 10 then
            probe.at, probe.list = now, {}
            for _, o in ipairs(workspace:GetDescendants()) do
                if o:IsA("TouchTransmitter") then
                    local part = o.Parent
                    if part and part:IsA("BasePart")
                        and (isPortalName(part.Name) or (part.Parent and isPortalName(part.Parent.Name))) then
                        probe.list[#probe.list + 1] = part
                    end
                end
            end
        end
        local part = probe.part
        if not part or not part.Parent or (probe.tried[part] or 0) > now then
            part, probe.since = nil, nil
            local bd = 1500
            for _, c in ipairs(probe.list) do
                local d = (c.Position - myPos).Magnitude
                if c.Parent and (probe.tried[c] or 0) < now and d < bd then part, bd = c, d end
            end
            probe.part = part
        end
        if not part then return nil end
        if (myPos - part.Position).Magnitude < 12 then
            probe.since = probe.since or now
            local ch = player.Character
            local r = ch and ch:FindFirstChild("HumanoidRootPart")
            if r and firetouchinterest then
                pcall(firetouchinterest, r, part, 0)
                pcall(firetouchinterest, r, part, 1)
            end
            if now - probe.since > 3 then probe.tried[part] = now + 300 end
        end
        return part.Position
    end

    -- bộ đồ đang có (để nhớ: với bộ này không phá được mây thì khỏi đi đường hố mây)
    local function toolSig()
        local names, can = {}, false
        for _, holder in ipairs({ player:FindFirstChild("Backpack"), player.Character }) do
            for _, t in ipairs(holder and holder:GetChildren() or {}) do
                if t:IsA("Tool") and (t.ToolTip == "Melee" or t.ToolTip == "Sword" or t.ToolTip == "Blox Fruit") then
                    names[#names + 1] = t.Name
                    if t.Name ~= "Combat" then can = true end
                end
            end
        end
        table.sort(names)
        return table.concat(names, "|"), can
    end

    -- phá mây: một lượt chiêu Z X C của từng loại vũ khí, nhắm xuống hố
    local function breakCloud(link)
        task.spawn(function()
            pcall(function()
                local vim = game:GetService("VirtualInputManager")
                for _, kind in ipairs({ "Melee", "Fruit", "Sword" }) do
                    local tool = equipWeapon(kind)
                    if tool then
                        task.wait(0.25)
                        for _, key in ipairs({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C }) do
                            if not link.since or unloaded then return end -- đã qua được / đã huỷ
                            local cam = workspace.CurrentCamera
                            cam.CFrame = CFrame.new(cam.CFrame.Position, link.from - Vector3.new(0, 25, 0))
                            vim:SendKeyEvent(true, key, false, game)
                            task.wait(0.15)
                            vim:SendKeyEvent(false, key, false, game)
                            task.wait(0.35)
                        end
                    end
                end
            end)
            link.doneAt = os.clock()
        end)
    end

    -- trả về điểm cổng cần bay tới nếu đi qua cổng gần hơn bay thẳng
    function questState.SkyRoute(myPos, targetPos)
        local now = os.clock()
        local best, bestCost = nil, (myPos - targetPos).Magnitude - 150
        local sig, canBreak = toolSig()
        for _, l in ipairs(links) do
            if (l.off or 0) < now and not (l.pit and (not canBreak or questState.CloudFail == sig)) then
                local cost = (myPos - l.from).Magnitude + (l.to - targetPos).Magnitude
                if cost < bestCost then best, bestCost = l, cost end
            end
        end
        if not best then return questState.ProbePortal(myPos, targetPos) end
        if (myPos - best.from).Magnitude < 12 then
            if not best.since or now - (best.seen or 0) > 2 then
                best.since, best.broke, best.doneAt, best.touchAt = now, nil, nil, 0
            end
            best.seen = now
            local t = now - best.since
            local function giveUp()
                best.off, best.since = now + 120, nil
                if not best.seed then
                    best.fails = (best.fails or 0) + 1
                    if best.fails >= 3 then -- không phải cổng thật: xoá luôn
                        local i = table.find(links, best)
                        if i then table.remove(links, i) end
                        save()
                    end
                end
                return nil
            end
            if best.pit then
                local low = best.from + Vector3.new(0, -9, 0)
                if t < 2 then return low end -- mây phá sẵn rồi thì xuống là lên luôn
                if not best.broke then best.broke = true breakCloud(best) end
                if not best.doneAt and t < 20 then return best.from + Vector3.new(0, 4, 0) end
                if best.doneAt and now - best.doneAt < 3.5 then return low end
                giveUp()
                for _, l in ipairs(links) do
                    if l.pit and (l.off or 0) < now then return nil end -- còn điểm hố mây khác để thử
                end
                questState.CloudFail = sig -- không phá được: lần sau bay thẳng ngay từ đầu
                return nil
            end
            if t > 10 then return giveUp() end
            if best.door then
                -- cửa trắng: chạm mọi vùng cảm ứng quanh cửa và đi qua đi lại
                if now - best.touchAt > 2 then
                    best.touchAt = now
                    local ch = player.Character
                    local r = ch and ch:FindFirstChild("HumanoidRootPart")
                    if r and firetouchinterest then
                        for _, o in ipairs(workspace:GetDescendants()) do
                            if o:IsA("TouchTransmitter") and o.Parent and o.Parent:IsA("BasePart")
                                and (o.Parent.Position - best.from).Magnitude < 30
                                and not o.Parent:IsDescendantOf(ch) and not string.find(o.Parent.Name, "Chest", 1, true) then
                                pcall(firetouchinterest, r, o.Parent, 0)
                                pcall(firetouchinterest, r, o.Parent, 1)
                            end
                        end
                    end
                end
                local offs = { Vector3.zero, Vector3.new(8, 0, 0), Vector3.new(-8, 0, 0), Vector3.new(0, 0, 8), Vector3.new(0, 0, -8) }
                return best.from + offs[math.floor(t * 2) % #offs + 1]
            end
            -- nhấp lên xuống để chạm vào cổng
            return best.from + Vector3.new(0, (math.floor(now * 2) % 2 == 0) and 4 or 0, 0)
        end
        best.since = nil
        return best.from
    end
end

function moveTo(targetPos, seaNum)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    -- đang ở tít trên cao (không gian, Y > 3500) mà đích nằm thấp: cổng thoát hay bị kẹt/đổi chỗ sau update
    -- → sau 6 giây thì bỏ cổng, bay thẳng xuống đích
    local inSpace = root.Position.Y > 3500 and targetPos.Y < 3000
    if inSpace then
        travel.spaceSince = travel.spaceSince or os.clock()
    else
        travel.spaceSince = nil
    end
    local skipPortal = inSpace and (os.clock() - travel.spaceSince) > 6

    if seaNum then
        local via = questState.SkyRoute(root.Position, targetPos)
        if via then targetPos, seaNum = via, nil end
    end

    local useGate = getgenv().NghungConfig.UsePortal or (seaNum == 3 and getgenv().NghungConfig.CastleGates)
    if seaNum and not skipPortal and useGate and tryPortal(root, targetPos, seaNum) then return end

    if seaNum and not skipPortal then
        local handled, waypoint = handleSpecialIslandTravel(targetPos, seaNum)
        if handled then
            return
        elseif waypoint then
            targetPos = waypoint
        end
    end

    -- không bao giờ đặt đích sát / dưới mặt biển (trừ thành phố dưới nước và lúc vào xoáy nước)
    if targetPos.X < 50000 and targetPos.Y < 12 and os.clock() >= (questState.WaterOk or 0) then
        targetPos = Vector3.new(targetPos.X, 12, targetPos.Z)
    end
    travel.hoverUntil = math.max(travel.hoverUntil or 0, os.clock() + 0.6)

    local dist = (root.Position - targetPos).Magnitude
    if dist >= 4.5 then
        questState.PinAt = nil -- đi chỗ khác: nhả ghim
    else
        questState.Pin(targetPos, 1.5)
        stopTween()
        travel.final = nil
        root.CFrame = CFrame.new(targetPos) * (root.CFrame - root.CFrame.Position)
        root.AssemblyLinearVelocity = Vector3.zero
        return
    end

    local base = getgenv().NghungConfig.FastFly and getgenv().NghungConfig.FastFlySpeed or 190
    if dist > 2000 then base = math.min(base, math.max(170, base * 0.75)) end
    local speed = math.max(base * travel.scale, 80)

    -- bay một đường thẳng (ngang hoặc chéo) tới đích, không vọt lên rồi hạ xuống
    local function buildPath(_, to)
        return { to }
    end

    -- đang bay: chỉ đổi đích, giữ nguyên vận tốc hiện tại (không khởi động lại → không giật)
    if currentTween and not currentTween.dead then
        local tk = currentTween
        tk.speed = speed
        tk.total = tk.travelled + (targetPos - root.Position).Magnitude
        if (tk.goal - targetPos).Magnitude > 60 then
            tk.path, tk.i = buildPath(root.Position, targetPos), 1
        else
            tk.path[#tk.path] = targetPos
            if #tk.path > 1 and tk.path[#tk.path - 1].Y > targetPos.Y + 20 and tk.i >= #tk.path - 1 then
                tk.path[#tk.path - 1] = Vector3.new(targetPos.X, tk.path[#tk.path - 1].Y, targetPos.Z)
            end
        end
        tk.goal, currentGoalPos, travel.final = targetPos, targetPos, targetPos
        return
    end

    -- vừa bị server kéo về → đứng yên một chút rồi bay tiếp
    if os.clock() < travel.cool then
        root.AssemblyLinearVelocity = Vector3.zero
        return
    end

    travel.final = targetPos
    local token = {
        goal = targetPos, speed = speed, dead = false, last = nil,
        path = buildPath(root.Position, targetPos), i = 1,
        travelled = 0, total = (targetPos - root.Position).Magnitude,
        cur = (os.clock() - (travel.lastMove or 0) < 0.4) and (travel.vel or 0) or 0,
    }
    function token:Cancel() self.dead = true end
    currentTween, currentGoalPos = token, targetPos
end

-- Bộ bay: tăng tốc êm, giảm tốc khi tới gần đích, giữ nguyên hướng nhìn
RunService.Heartbeat:Connect(function(dt)
    local tk = currentTween
    if not tk or tk.dead then return end
    local ch = player.Character
    local r = ch and ch:FindFirstChild("HumanoidRootPart")
    if not r then return end
    dt = math.min(dt, 0.1)

    -- bị server kéo ngược → giảm tốc, đợi rồi bay tiếp
    if tk.last and (r.Position - tk.last).Magnitude > 60 then
        stopTween()
        travel.rubber = travel.rubber + 1
        travel.scale = math.max(0.5, travel.scale * 0.75)
        travel.cool = os.clock() + 0.15
        return
    end

    local rot = r.CFrame - r.CFrame.Position
    local lastLeg = tk.i >= #tk.path
    local aim = tk.path[tk.i]
    local to = aim - r.Position
    local d = to.Magnitude
    if not lastLeg and d < 8 then
        tk.i = tk.i + 1
        return
    end
    if lastLeg and d < 1.5 then
        r.CFrame = CFrame.new(tk.goal) * rot
        r.AssemblyLinearVelocity = Vector3.zero
        currentTween, currentGoalPos = nil, nil
        travel.rubber, travel.vel = 0, 0
        travel.scale = math.min(1, travel.scale + 0.08)
        travel.hoverUntil = os.clock() + 3
        questState.Pin(tk.goal, 3)
        return
    end
    local limit = lastLeg and math.max(d * 5, 30) or tk.speed
    tk.cur = math.min(tk.speed, tk.cur + tk.speed * 4 * dt, limit)
    local step = math.min(tk.cur * dt, d)
    local np = r.Position + to.Unit * step
    tk.travelled = (tk.travelled or 0) + step
    r.CFrame = CFrame.new(np) * rot
    tk.last = np
    travel.vel, travel.lastMove = tk.cur, os.clock()
end)

-- đang ghim: giữ đúng chỗ, vận tốc 0 (bị game dịch đi xa thì nhả ra)
RunService.Heartbeat:Connect(function()
    local pos = questState.PinAt
    if not pos or currentTween then return end
    local ch = player.Character
    local r = ch and ch:FindFirstChild("HumanoidRootPart")
    if not r or os.clock() > (questState.PinUntil or 0) or (r.Position - pos).Magnitude > 15 then
        questState.PinAt = nil
        return
    end
    r.CFrame = CFrame.new(pos) * (r.CFrame - r.CFrame.Position)
    r.AssemblyLinearVelocity = Vector3.zero
    travel.hoverUntil = math.max(travel.hoverUntil or 0, os.clock() + 0.5)
end)

-- gỡ hiệu ứng xoay khi bay còn sót từ bản chạy trước
pcall(function() RunService:UnbindFromRenderStep("BO_FlySpin") end)

-- Chống rơi xuống biển: chỉ cứu khi vừa lọt xuống ngay chỗ đang đứng (xuyên sàn). Không bao giờ kéo ngược về chỗ xa.
do
    local safe, nextCheck, lastLift = nil, 0, 0
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.IgnoreWater = false
    RunService.Heartbeat:Connect(function()
        local now = os.clock()
        if now < nextCheck then return end
        nextCheck = now + 0.12
        local ch = player.Character
        local root = ch and ch:FindFirstChild("HumanoidRootPart")
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return end
        local pos = root.Position
        if pos.Y > 3000 then return end
        rp.FilterDescendantsInstances = { ch, workspace:FindFirstChild("Characters"), workspace:FindFirstChild("Enemies") }
        local hit = workspace:Raycast(pos, Vector3.new(0, -14, 0), rp)
        local inWater = hum:GetState() == Enum.HumanoidStateType.Swimming
        if not inWater then
            pcall(function()
                local t = workspace.Terrain
                local c = t:WorldToCell(pos)
                local mats = t:ReadVoxels(Region3.new(c * 4, (c + Vector3.one) * 4):ExpandToGrid(4), 4)
                inWater = mats[1][1][1] == Enum.Material.Water
            end)
        end
        if not inWater and hit and hit.Material ~= Enum.Material.Water and hit.Instance.CanCollide then
            safe = { pos = hit.Position + Vector3.new(0, 5, 0), t = now }
        end

        local cfg = getgenv().NghungConfig
        local active = cfg.AutoFarm or questState.Tp or questState.Hunting or currentTween ~= nil
            or now < (travel.hoverUntil or 0)
        if not active or now < (questState.WaterOk or 0) then return end
        local dest = (currentTween and currentTween.goal) or (questState.Tp and questState.Tp.pos)
        if dest and dest.Y < 8 then return end -- đích cố ý ở thấp (xoáy nước...)

        if inWater then
            -- vừa lọt xuống ngay chỗ này (≤ 4 giây, ≤ 120 studs): đưa lên lại đúng chỗ đó
            if safe and now - safe.t < 4
                and Vector3.new(pos.X - safe.pos.X, 0, pos.Z - safe.pos.Z).Magnitude < 120 then
                root.CFrame = CFrame.new(safe.pos)
                root.AssemblyLinearVelocity = Vector3.zero
                travel.hoverUntil = now + 1.5
            elseif now - lastLift > 0.4 then
                -- ở giữa biển: nâng thẳng lên khỏi mặt nước, không dừng chuyến bay đang chạy
                lastLift = now
                root.CFrame = root.CFrame + Vector3.new(0, 12, 0)
                root.AssemblyLinearVelocity = Vector3.zero
            end
        end
    end)
end

-- Haki vũ trang: tự bật mọi lúc (không cần đang đánh)
task.spawn(function()
    while task.wait(2) and not unloaded do
        local ch = player.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if getgenv().NghungConfig.AutoBuso and ch and hum and hum.Health > 0 and not ch:FindFirstChild("HasBuso") then
            pcall(function() getCommF():InvokeServer("Buso") end)
        end
    end
end)

player.CharacterAdded:Connect(function()
    stopTween()
    questState.PinAt = nil
    travel.final = nil
    travel.cool = os.clock() + 1.5
end)

RunService.Stepped:Connect(function()
    if getgenv().NghungConfig.AutoFarm or getgenv().NghungConfig.AutoChest or questState.Tp or questState.Hunting or currentTween ~= nil or os.clock() < (travel.hoverUntil or 0) then
        questState.Noclipped = true
        local char = player.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                root.AssemblyLinearVelocity = Vector3.zero
            end
        end
    elseif questState.Noclipped then
        questState.Noclipped = false
        local char = player.Character
        for _, n in ipairs({ "HumanoidRootPart", "UpperTorso", "LowerTorso", "Torso", "Head" }) do
            local part = char and char:FindFirstChild(n)
            if part then part.CanCollide = true end
        end
    end
end)

-- tắt chế độ nào: xoá sạch trạng thái bay / farm đang giữ
function questState.Release()
    stopTween()
    questState.PinAt = nil
    travel.final, travel.hoverUntil = nil, 0
    if questState.Tp and not questState.Tp.hq then questState.Tp = nil end
    questState.Hunting, questState.Locked, questState.NeedSwitch = false, nil, false
    questState.Assume, questState.AcceptTries, questState.NpcWaitSince = nil, 0, nil
    questState.BoltStop, questState.BoltPos = true, nil
end


local function isRealAliveMob(mob)
    if not mob or not mob.Parent then return false end
    local hum = mob:FindFirstChildOfClass("Humanoid")
    local mRoot = mob:FindFirstChild("HumanoidRootPart")
    if not hum or not mRoot then return false end
    if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then return false end
    if not mRoot:IsDescendantOf(workspace) then return false end
    if mRoot.Position.Y < -500 then return false end
    return true
end

local function matchMobName(mob, enemyPatterns)
    -- so khớp ĐÚNG tên (bỏ [Lv. N], số đuôi) để "Bandit" không dính "Snow Bandit"
    local function norm(n)
        n = string.lower(n)
        n = string.gsub(n, "%s*%[.-%]", "")
        n = string.gsub(n, "%s*%(.-%)", "")
        n = string.gsub(n, "%s*%d+$", "")
        return (string.match(n, "^%s*(.-)%s*$"))
    end
    local hum = mob:FindFirstChildOfClass("Humanoid")
    local name = norm(mob.Name)
    local disp = (hum and typeof(hum.DisplayName) == "string") and norm(hum.DisplayName) or ""
    for _, pat in ipairs(enemyPatterns) do
        local p = norm(pat)
        if name == p or disp == p then return true end
    end
    return false
end

local BOSS_WORDS = { "boss", "king", "vua", "lord", "chúa", "leader", "admiral", "đô đốc", "warden", "yeti", "bobby", "the saw", "thủ lĩnh" }
local function isBossMob(mob, enemyPatterns)
    local hum = mob:FindFirstChildOfClass("Humanoid")
    local txt = string.lower(mob.Name) .. "|" .. ((hum and typeof(hum.DisplayName) == "string") and string.lower(hum.DisplayName) or "")
    local patTxt = string.lower(table.concat(enemyPatterns, "|"))
    for _, w in ipairs(BOSS_WORDS) do
        if string.find(txt, w, 1, true) and not string.find(patTxt, w, 1, true) then
            return true
        end
    end
    return false
end

questState.BadMobs = {} -- bỏ qua vĩnh viễn, chỉ reset khi sang sea / server mới
function questState.IsBad(mob)
    local t = questState.BadMobs[mob]
    return t ~= nil
end
function questState.NearBad(pos)
    for mob in pairs(questState.BadMobs) do
        local r = mob.Parent and questState.IsBad(mob) and mob:FindFirstChild("HumanoidRootPart")
        if r and (r.Position - pos).Magnitude < 30 then return true end
    end
    return false
end

function questState.Resting()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 or hum.MaxHealth <= 0 then
        questState.LowHp = false
        return false
    end
    local ratio = hum.Health / hum.MaxHealth
    if ratio < 0.2 then questState.LowHp = true elseif ratio > 0.7 then questState.LowHp = false end
    return questState.LowHp == true
end

local function findEnemies(enemyPatterns, areaAnchorPos, maxRange)
    local enemies = workspace:FindFirstChild("Enemies")
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not enemies or not root then return nil, {} end

    local list = {}
    local closest, closestDist = nil, math.huge
    local referencePos = areaAnchorPos or root.Position

    for _, mob in ipairs(enemies:GetChildren()) do
        if isRealAliveMob(mob) and not questState.IsBad(mob) and matchMobName(mob, enemyPatterns)
            and not isBossMob(mob, enemyPatterns) then
            local mRoot = mob:FindFirstChild("HumanoidRootPart")
            if (mRoot.Position - referencePos).Magnitude <= (maxRange or 900) then
                table.insert(list, mob)
                local d = (root.Position - mRoot.Position).Magnitude
                if questState.NearBad(mRoot.Position) then d = d + 100000 end -- ưu tiên con ở xa con lỗi
                if d < closestDist then
                    closestDist = d
                    closest = mob
                end
            end
        end
    end

    return closest, list
end

local function bringMobs(mobList, fixedCenter)
    if not getgenv().NghungConfig.BringMob then return end
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    pcall(function()
        if sethiddenproperty then
            sethiddenproperty(player, "SimulationRadius", math.huge)
        end
    end)

    -- điểm gom phải có đất liền bên dưới, trên mặt nước thì không kéo quái
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local skip = { char }
    local enemies = workspace:FindFirstChild("Enemies")
    if enemies then skip[2] = enemies end
    params.FilterDescendantsInstances = skip
    local ground = workspace:Raycast(fixedCenter + Vector3.new(0, 4, 0), Vector3.new(0, -40, 0), params)
    if not ground or ground.Material == Enum.Material.Water then return end
    if questState.NearBad(fixedCenter) then return end
    local under = string.lower(ground.Instance.Name)
    if string.find(under, "water", 1, true) or under == "sea" then return end

    local near = {}
    for _, mob in ipairs(mobList) do
        if isRealAliveMob(mob) and not questState.IsBad(mob) then
            local d = (mob.HumanoidRootPart.Position - fixedCenter).Magnitude
            if d <= getgenv().NghungConfig.BringDistance then near[#near + 1] = { mob, d } end
        end
    end
    table.sort(near, function(a, b) return a[2] < b[2] end)

    for i, entry in ipairs(near) do
        local mob = entry[1]
        if i <= getgenv().NghungConfig.BringCount then
            local mRoot = mob:FindFirstChild("HumanoidRootPart")
            local distToCenter = (mRoot.Position - fixedCenter).Magnitude
            if distToCenter > 3 and distToCenter <= getgenv().NghungConfig.BringDistance then
                pcall(function()
                    mRoot.CFrame = CFrame.new(fixedCenter.X, fixedCenter.Y, fixedCenter.Z)
                    mRoot.AssemblyLinearVelocity = Vector3.zero
                    mRoot.CanCollide = false
                    local hum = mob:FindFirstChildOfClass("Humanoid")
                    if hum then hum.WalkSpeed, hum.JumpPower = 0, 0 end
                end)
            end
        end
    end
end

local lastAttackAt = 0
local function doFastAttack(mobList, primaryTarget, held)
    if unloaded then return end
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not root then return end

    -- Giới hạn tốc độ: tránh spam remote làm server bỏ qua đòn đánh
    local nowT = os.clock()
    if nowT - lastAttackAt < math.max((tonumber(getgenv().NghungConfig.AttackDelay) or 17) / 100, 0.05) then return end
    lastAttackAt = nowT

    local mode = 2 -- cố định: đánh vào Head
    local function partOf(mob)
        if mode == 2 then
            return mob:FindFirstChild("Head") or mob:FindFirstChild("HumanoidRootPart")
        elseif mode == 3 then
            return mob:FindFirstChild("UpperTorso") or mob:FindFirstChild("Torso") or mob:FindFirstChild("HumanoidRootPart")
        end
        return mob:FindFirstChild("HumanoidRootPart")
    end

    local tool = held or equipWeapon(getgenv().NghungConfig.WeaponType)
    if not tool then return end

    -- tự bật Haki vũ trang nếu đang tắt
    if getgenv().NghungConfig.AutoBuso and not char:FindFirstChild("HasBuso") and nowT - (getgenv().BO_BusoAt or 0) > 3 then
        getgenv().BO_BusoAt = nowT
        task.spawn(function()
            pcall(function() getCommF():InvokeServer("Buso") end)
        end)
    end

    -- in cấu trúc vũ khí 1 lần (để biết loại nào dùng kênh nào nếu còn không đánh được)
    getgenv().BO_ToolLogged = getgenv().BO_ToolLogged or {}
    if not getgenv().BO_ToolLogged[tool.Name] then
        getgenv().BO_ToolLogged[tool.Name] = true
        local kids = {}
        for _, c in ipairs(tool:GetChildren()) do kids[#kids + 1] = c.ClassName .. ":" .. c.Name end
        warn("[BananaOtter] vũ khí " .. tool.Name .. " | " .. tostring(tool.ToolTip) .. " | " .. table.concat(kids, ", "))
    end

    -- mọi RemoteEvent đánh/click nằm trong chính vũ khí (võ, trái, kiếm...) -> gửi M1 riêng
    if primaryTarget and isRealAliveMob(primaryTarget) then
        local dir = primaryTarget.HumanoidRootPart.Position - root.Position
        if dir.Magnitude > 0 then
            for _, c in ipairs(tool:GetChildren()) do
                if c:IsA("RemoteEvent") then
                    local n = string.lower(c.Name)
                    if string.find(n, "click", 1, true) or string.find(n, "attack", 1, true)
                        or string.find(n, "swing", 1, true) or string.find(n, "m1", 1, true) then
                        pcall(function() c:FireServer(dir.Unit, 1) end)
                    end
                end
            end
        end
    end

    -- súng: bắn bằng remote của game
    if tool.ToolTip == "Gun" and primaryTarget and isRealAliveMob(primaryTarget) then
        pcall(function()
            local modules = ReplicatedStorage:FindFirstChild("Modules")
            local net = modules and modules:FindFirstChild("Net")
            local shoot = net and net:FindFirstChild("RE/ShootGunEvent")
            local hitPart = primaryTarget:FindFirstChild("Head") or primaryTarget:FindFirstChild("HumanoidRootPart")
            if shoot and hitPart then shoot:FireServer(hitPart.Position, { hitPart }) end
        end)
    end

    if getgenv().NghungConfig.FruitExtra and tool.ToolTip ~= "Blox Fruit" and primaryTarget and isRealAliveMob(primaryTarget) then
        pcall(function()
            local dir = primaryTarget.HumanoidRootPart.Position - root.Position
            if dir.Magnitude <= 0 or dir.Magnitude > 60 then return end
            for _, holder in ipairs({ char, player.Backpack }) do
                for _, t in ipairs(holder:GetChildren()) do
                    if t:IsA("Tool") and t.ToolTip == "Blox Fruit" and t:FindFirstChild("LeftClickRemote") then
                        t.LeftClickRemote:FireServer(dir.Unit, 1)
                        return
                    end
                end
            end
        end)
    end

    -- không hoạt ảnh: cận chiến / kiếm đánh bằng remote, bỏ Activate
    local silent = false
    if getgenv().NghungConfig.NoAnim and (tool.ToolTip == "Melee" or tool.ToolTip == "Sword") then
        local modules = ReplicatedStorage:FindFirstChild("Modules")
        local net = modules and modules:FindFirstChild("Net")
        silent = net ~= nil and net:FindFirstChild("RE/RegisterHit") ~= nil
    end
    if not silent then
        pcall(function()
            tool:Activate()
        end)
    end

    -- Theo dõi máu quái để phát hiện con bị lỗi
    local hum = primaryTarget and primaryTarget:FindFirstChildOfClass("Humanoid")
    local hitRoot = primaryTarget and primaryTarget:FindFirstChild("HumanoidRootPart")
    if hum and hitRoot and (hitRoot.Position - root.Position).Magnitude <= 60 then
        local w = questState.HitWatch
        if not w or w.hum ~= hum or nowT - w.seen > 1 then
            w = { hum = hum, hp = hum.Health, at = nowT }
            questState.HitWatch = w
        end
        w.seen = nowT
        if hum.Health < w.hp then
            w.hp, w.at = hum.Health, nowT
            questState.LastDamage = nowT
        end
        -- 6s không mất máu trong khi con khác vẫn ăn dame -> con này bị lỗi
        if nowT - w.at > 6 and nowT - (questState.LastDamage or -999) < 60 then
            questState.BadMobs[primaryTarget] = nowT
        end
    end

    pcall(function()
        local modules = ReplicatedStorage:FindFirstChild("Modules")
        local net = modules and modules:FindFirstChild("Net")
        if net and mode ~= 4 then
            local function findNetRemote(exactName, keyword)
                local r = net:FindFirstChild(exactName)
                if r then return r end
                for _, c in ipairs(net:GetChildren()) do
                    if c:IsA("RemoteEvent") or c.ClassName == "UnreliableRemoteEvent" then
                        if string.find(string.lower(c.Name), keyword, 1, true) then
                            return c
                        end
                    end
                end
                return nil
            end
            local regAttack = findNetRemote("RE/RegisterAttack", "registerattack")
            local regHit = findNetRemote("RE/RegisterHit", "registerhit")
            if regAttack then
                regAttack:FireServer(0)
            end
            if regHit then
                local hits = {}
                if primaryTarget and isRealAliveMob(primaryTarget) then
                    local pRoot = primaryTarget:FindFirstChild("HumanoidRootPart")
                    if (pRoot.Position - root.Position).Magnitude <= getgenv().NghungConfig.ReachRadius then
                        table.insert(hits, { primaryTarget, partOf(primaryTarget) or pRoot })
                    end
                end

                if mobList then
                    for _, mob in ipairs(mobList) do
                        if mob ~= primaryTarget and isRealAliveMob(mob) then
                            local mRoot = mob:FindFirstChild("HumanoidRootPart")
                            if (mRoot.Position - root.Position).Magnitude <= getgenv().NghungConfig.ReachRadius then
                                table.insert(hits, { mob, partOf(mob) or mRoot })
                            end
                        end
                    end
                end

                if #hits > 0 then
                    regHit:FireServer(hits[1][2], hits)
                end
            end
        end
    end)
end

questState.Version = "1.0.8"

local BUBBLE_BASE = 40
local BUBBLE_BIG = 46

local ToggleBubble = Instance.new("TextButton")
ToggleBubble.AnchorPoint = Vector2.new(0.5, 0.5)
ToggleBubble.Size = UDim2.new(0, BUBBLE_BIG, 0, BUBBLE_BIG)
ToggleBubble.Position = UDim2.new(0, 14 + BUBBLE_BASE / 2, 0.24, BUBBLE_BASE / 2)
ToggleBubble.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ToggleBubble.BackgroundTransparency = 0.12
ToggleBubble.Text = ""
ToggleBubble.AutoButtonColor = false
ToggleBubble.Active = true
ToggleBubble.Draggable = true
ToggleBubble.Visible = true
ToggleBubble.Parent = ScreenGui
BO.corner(ToggleBubble, 40)

local bubbleLogo = Instance.new("ImageLabel")
bubbleLogo.AnchorPoint = Vector2.new(0.5, 0.5)
bubbleLogo.Size = UDim2.new(1, -4, 1, -4)
bubbleLogo.Position = UDim2.new(0.5, 0, 0.5, 0)
bubbleLogo.BackgroundTransparency = 1
bubbleLogo.ScaleType = Enum.ScaleType.Fit
bubbleLogo.Parent = ToggleBubble
bindLogo(bubbleLogo)

local function setBubbleOpen(isOpen)
    local info = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    TweenService:Create(ToggleBubble, info, {
        BackgroundColor3 = isOpen and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(215, 218, 224),
        BackgroundTransparency = isOpen and 0.12 or 0.5
    }):Play()
    TweenService:Create(bubbleLogo, info, {
        Size = isOpen and UDim2.new(1, -4, 1, -4) or UDim2.new(1, -14, 1, -14)
    }):Play()
end

local Main = Instance.new("Frame")
Main.Name = "Window"
Main.Size = UDim2.new(0, 500, 0, 290)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.Position = UDim2.new(0.5, 0, 0.5, 0)
Main.BackgroundColor3 = GlassBg
Main.BackgroundTransparency = 0.75
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = ScreenGui
BO.corner(Main, 8)
BO.stroke(Main, Color3.fromRGB(150, 160, 180), 1).Transparency = 0.45
-- ẩn menu trong lúc chạy thanh tải; sau 12 giây vẫn hiện lại nếu có gì đó bị lỗi
Main.Visible = false
ToggleBubble.Visible = false
-- ═══════════ THANH TẢI (đo theo từng phần thật của script) ═══════════
;(function()
    local WHITE = Color3.fromRGB(255, 255, 255)
    local function frame(parent, size, pos, color, radius)
        local f = Instance.new("Frame")
        f.Size, f.Position = size, pos
        f.BackgroundColor3 = color
        f.BorderSizePixel = 0
        f.Parent = parent
        BO.corner(f, radius)
        return f
    end

    local box = frame(ScreenGui, UDim2.new(0, 360, 0, 86), UDim2.new(0.5, -180, 0, 8), Color3.fromRGB(0, 0, 0), 34)
    box.ZIndex = 50
    BO.stroke(box, Color3.fromRGB(90, 110, 140), 1.5)
    local title = BO.label(box, "Banana Otter Loading UI Progress", 13, Enum.Font.GothamMedium, WHITE)
    title.Position = UDim2.new(0, 30, 0, 12)
    title.Size = UDim2.new(1, -96, 0, 22)
    title.TextTruncate = Enum.TextTruncate.AtEnd
    local percent = BO.label(box, "0%", 12, Enum.Font.Gotham, Color3.fromRGB(160, 160, 165), Enum.TextXAlignment.Right)
    percent.Position = UDim2.new(1, -80, 0, 12)
    percent.Size = UDim2.new(0, 50, 0, 22)
    local track = frame(box, UDim2.new(1, -60, 0, 5), UDim2.new(0, 30, 0, 42), Color3.fromRGB(60, 60, 64), 3)
    local fill = frame(track, UDim2.new(0, 0, 1, 0), UDim2.new(0, 0, 0, 0), WHITE, 3)
    local detail = BO.label(box, "", 10, Enum.Font.Gotham, Color3.fromRGB(160, 160, 165), Enum.TextXAlignment.Center)
    detail.Position = UDim2.new(0, 30, 0, 54)
    detail.Size = UDim2.new(1, -60, 0, 16)

    local badge = frame(ScreenGui, UDim2.new(0, 54, 0, 54), UDim2.new(0.5, -27, 0, 100), Color3.fromRGB(40, 42, 50), 12)
    BO.stroke(badge, Color3.fromRGB(70, 160, 255), 2)
    local img = Instance.new("ImageLabel")
    img.Size, img.Position = UDim2.new(1, -8, 1, -8), UDim2.new(0, 4, 0, 4)
    img.BackgroundTransparency = 1
    img.ScaleType = Enum.ScaleType.Fit
    img.Parent = badge
    pcall(bindLogo, img)

    local last, stage = os.clock(), "Cửa sổ chính"
    -- done = số phần đã dựng xong, total = tổng số phần; name = phần sắp dựng
    function questState.LoadStep(done, total, name)
        last, stage = os.clock(), name
        local a = done / total
        fill.Size = UDim2.new(a, 0, 1, 0)
        percent.Text = math.floor(a * 100) .. "%"
        detail.Text = name
        task.wait() -- nhường 1 khung hình để màn hình vẽ lại
    end
    function questState.LoadClose()
        box:Destroy()
        badge:Destroy()
    end

    -- script đứng quá 8 giây: báo phần bị kẹt và vẫn mở menu
    task.spawn(function()
        while not questState.Loaded and ScreenGui.Parent do
            if os.clock() - last > 8 then
                title.Text = "Tải bị lỗi ở phần:"
                detail.Text = stage .. " (bấm F9 để xem lỗi)"
                Main.Visible, ToggleBubble.Visible = true, true
                break
            end
            task.wait(0.5)
        end
    end)
end)()

local hdr = BO.header(Main, { height = 36, title = "Banana Otter Hub", badge = "Premium - Blox Fruit" })
hdr.title.TextColor3 = BO.C.Accent
hdr.title.TextSize = 13
do
    local row = hdr.title.Parent
    row.Position, row.Size = UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 1, 0)
    local lay = row:FindFirstChildOfClass("UIListLayout")
    if lay then lay.HorizontalAlignment = Enum.HorizontalAlignment.Center end
    for _, c in ipairs(row:GetChildren()) do
        if c:IsA("TextLabel") and c ~= hdr.title then -- phần "Premium - Blox Fruit" chữ trắng
            c.BackgroundTransparency = 1
            c.TextColor3 = BO.C.Text
            c.TextSize = 13
            c.Size = UDim2.new(0, 0, 1, 0)
            local pad = c:FindFirstChildOfClass("UIPadding")
            if pad then pad:Destroy() end
        end
    end
    hdr.sub.Text = "v" .. questState.Version .. "\nby Nghung Dev"
    hdr.sub.Position = UDim2.new(0, 46, 0, 4)
    hdr.sub.Size = UDim2.new(0, 72, 1, -8)
    hdr.sub.TextSize = 9
end
do -- nút địa cầu: đổi Tiếng Việt / English
    local globe = Instance.new("TextButton")
    globe.Size = UDim2.new(0, 26, 0, 26)
    globe.AnchorPoint = Vector2.new(1, 0.5)
    globe.Position = UDim2.new(1, -74, 0.5, 0)
    globe.BackgroundColor3 = BO.C.Row
    globe.BorderSizePixel = 0
    globe.Text = "🌐"
    globe.TextSize = 15
    globe.Parent = hdr.bar
    BO.corner(globe, 6)
    BO.stroke(globe, BO.C.Line, 1)
    globe.MouseButton1Click:Connect(function()
        local cfg = getgenv().NghungConfig
        cfg.Language = cfg.Language == "en" and "vi" or "en"
        applyLanguage()
        pcall(saveConfigNow)
    end)
end
local TopBar, MinBtn, CloseBtn = hdr.bar, hdr.min, hdr.close

TopBar.Active = true
do
    local UIS = game:GetService("UserInputService")
    local dragging, startMouse, startPos = false, nil, nil
    local function isPointer(i)
        return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
    end
    TopBar.InputBegan:Connect(function(input)
        if isPointer(input) then
            dragging, startMouse, startPos = true, input.Position, Main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - startMouse
            local size = ScreenGui.AbsoluteSize
            if size.X > 0 and size.Y > 0 then
                Main.Position = UDim2.new(
                    math.clamp(startPos.X.Scale + d.X / size.X, 0.04, 0.96), 0,
                    math.clamp(startPos.Y.Scale + d.Y / size.Y, 0.04, 0.96), 0)
            end
        end
    end)
end

local mainOpen = true

local function openMain()
    mainOpen = true
    Main.Visible = true
    setBubbleOpen(true)
    TweenService:Create(Main, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 0.75
    }):Play()
end

local function minimizeMain()
    mainOpen = false
    setBubbleOpen(false)
    TweenService:Create(Main, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        BackgroundTransparency = 1
    }):Play()
    task.wait(0.12)
    if not mainOpen then
        Main.Visible = false
    end
end

MinBtn.MouseButton1Click:Connect(minimizeMain)
ToggleBubble.MouseButton1Click:Connect(function()
    if mainOpen then
        minimizeMain()
    else
        openMain()
    end
end)
local function unloadScript()
    saveConfigNow()
    unloaded = true
    for fruit in pairs(EspBoards) do clearEsp(fruit) end
    if questState.EspCleanup then pcall(questState.EspCleanup) end
    questState.WalkWater = false
    questState.NoLava = false
    getgenv().NghungConfig.AutoFarm = false
    getgenv().NghungConfig.AutoStats = false
    getgenv().NghungConfig.FindFruit = false
    getgenv().NghungConfig.AutoRandomFruit = false
    getgenv().NghungConfig.AutoClick = false
    getgenv().NghungConfig.AutoV3 = false -- chỉ tắt khi unload, sau khi đã lưu cấu hình
    getgenv().NghungConfig.AutoV4 = false
    getgenv().NghungConfig.AutoChest = false
    questState.AutoBoss, questState.BossPick, questState.Material, questState.Nearest = false, nil, nil, nil
    questState.JobFarm, questState.JobChest, questState.Tp = false, false, nil
    pcall(function() if questState.Hidden then questState.Hidden.SetFlags(false) end end)
    questState.Release()
    holdPosition()
    ScreenGui:Destroy()
end
getgenv().BO_Unload = unloadScript -- chạy lại script thì bản cũ tự tắt
-- Bấm X hoặc "Tắt script" đều phải qua hộp xác nhận, không đóng thẳng
function questState.AskClose()
    BO.confirm(Main, {
        title = T("confirm_title"),
        body = T("confirm_body"),
        yes = T("confirm_yes"),
        no = T("confirm_no"),
        danger = true,
        radius = 8,
        onYes = unloadScript,
    })
end
CloseBtn.MouseButton1Click:Connect(questState.AskClose)

local Sidebar = Instance.new("ScrollingFrame")
Sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
Sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
Sidebar.ScrollBarThickness = 0
Sidebar.ClipsDescendants = true
Sidebar.Size = UDim2.new(0, 145, 0, 204)
Sidebar.Position = UDim2.new(0, 8, 0, 78)
Sidebar.BackgroundTransparency = 1
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
do
    local lay = Instance.new("UIListLayout", Sidebar)
    lay.Padding = UDim.new(0, 2)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    local pad = Instance.new("UIPadding", Sidebar)
    pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 6), UDim.new(0, 6)
    pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 6), UDim.new(0, 6)
end
do
    local scale = Instance.new("UIScale", Main)
    local levelFactor = { 0.70, 0.85, 1.00 } -- Nhỏ / Vừa / Lớn so với mức vừa khít màn hình
    local levelMax = { 0.75, 1.00, 1.30 }    -- trần trên máy tính màn hình lớn
    function questState.ApplyUiSize()
        local cam = workspace.CurrentCamera
        local vp = ScreenGui.AbsoluteSize
        if vp.X < 50 or vp.Y < 50 then vp = cam and cam.ViewportSize or Vector2.new(1280, 720) end
        local lvl = math.clamp(math.floor(tonumber(getgenv().NghungConfig.UiSize) or 2), 1, 3)
        local w, h = Main.Size.X.Offset, Main.Size.Y.Offset
        local fit = math.min(vp.X * 0.94 / w, vp.Y * 0.88 / h) -- tỉ lệ lớn nhất còn lọt màn hình
        scale.Scale = math.max(0.4, math.min(levelMax[lvl], fit * levelFactor[lvl]))
    end
    pcall(questState.ApplyUiSize)
    pcall(function() ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(questState.ApplyUiSize) end)
    pcall(function() workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(questState.ApplyUiSize) end)
end

local PageArea = Instance.new("Frame")
PageArea.Size = UDim2.new(0, 324, 0, 208)
PageArea.Position = UDim2.new(0, 164, 0, 72)
PageArea.BackgroundTransparency = 1
PageArea.Parent = Main

;(function() -- hai khung nền: cột trái và khung nội dung bên phải
    for _, r in ipairs({ { 8, 145 }, { 158, 334 } }) do
        local panel = Instance.new("Frame")
        panel.Position = UDim2.new(0, r[1], 0, 42)
        panel.Size = UDim2.new(0, r[2], 0, 242)
        panel.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
        panel.BackgroundTransparency = 0.12
        panel.BorderSizePixel = 0
        panel.ZIndex = 0 -- nằm dưới chữ và nút
        panel.Parent = Main
        BO.corner(panel, 8)
    end
end)()

local StatusBar = BO.statusBar(Main, T("status_ready"))
StatusBar.Size = UDim2.new(1, -16, 0, 18)
StatusBar.Position = UDim2.new(0, 8, 1, -24)
StatusBar.TextSize = 10
StatusBar.Visible = false -- nội dung hiện ở dòng đầu tab Status And Server

local QuestBarBg = Instance.new("Frame")
QuestBarBg.Size = UDim2.new(1, -36, 0, 2)
QuestBarBg.Position = UDim2.new(0, 18, 1, -4)
QuestBarBg.BackgroundColor3 = BO.C.Line
QuestBarBg.BorderSizePixel = 0
QuestBarBg.Visible = false
QuestBarBg.Parent = Main

local QuestBarFill = Instance.new("Frame")
QuestBarFill.Size = UDim2.new(0, 0, 1, 0)
QuestBarFill.BackgroundColor3 = Accent
QuestBarFill.BorderSizePixel = 0
QuestBarFill.Parent = QuestBarBg

local pages, tabBtns = {}, {}

;(function() -- tên tab đang mở + icon kính lúp (vẽ bằng khung)
    local head = BO.label(Main, "", 13, Enum.Font.GothamBold, TextMain)
    head.Position = UDim2.new(0, 168, 0, 47)
    head.Size = UDim2.new(1, -206, 0, 22)
    questState.TabHead = head
    function questState.Lens(parent, pos)
        local ring = Instance.new("Frame")
        ring.Position = pos
        ring.Size = UDim2.new(0, 9, 0, 9)
        ring.BackgroundTransparency = 1
        ring.Parent = parent
        BO.corner(ring, 9)
        BO.stroke(ring, TextMain, 1.5)
        local handle = Instance.new("Frame")
        handle.AnchorPoint = Vector2.new(0.5, 0.5)
        handle.Position = UDim2.new(1, 2, 1, 2)
        handle.Size = UDim2.new(0, 6, 0, 2)
        handle.Rotation = 45
        handle.BackgroundColor3 = TextMain
        handle.BorderSizePixel = 0
        handle.Parent = ring
    end
    questState.Lens(Main, UDim2.new(0, 472, 0, 52))
end)()

local function selectTab(name)
    if tabBtns[name] then questState.TabHead.Text = tabBtns[name].Text end
    if questState.PopupClose then questState.PopupClose() end
    for n, p in pairs(pages) do p.Visible = (n == name) end
    if questState.RefreshBinds then questState.RefreshBinds() end
    for n, b in pairs(tabBtns) do
        local on = (n == name)
        local mark = b:FindFirstChild("Mark")
        if mark then mark.Visible = on end
        BO.tween(b, 0.14, { BackgroundTransparency = 1, TextColor3 = TextMain })
    end
end
-- Danh sách chọn XỔ NGAY BÊN DƯỚI hàng đang bấm (đẩy các mục sau xuống)
;(function()
    local current, box, watch, onState
    local orders = {}
    local function arrow(open)
        if current and current.Parent then
            if open then
                local t = string.gsub(current.Text, "  ›$", "  v")
                if t ~= current.Text then current.Text = t end
            else
                current.Text = string.gsub(current.Text, "  v$", "  ›")
            end
        end
        if onState then onState(open) end
    end
    local function hide()
        if watch then watch:Disconnect() watch = nil end
        if current then arrow(false) end
        if box then box:Destroy() box = nil end
        for obj, order in pairs(orders) do obj.LayoutOrder = order end
        orders = {}
        current, onState = nil, nil
    end
    local function fill(entries)
        local target = box
        for _, c in ipairs(target:GetChildren()) do
            if c:IsA("TextButton") then c:Destroy() end
        end
        for i, e in ipairs(entries()) do
            local b = Instance.new("TextButton")
            BO.listButton(b)
            b.Text = e[1]
            b.TextSize = 11
            b.LayoutOrder = i
            b.Parent = target
            if e.chosen ~= nil then BO.jobMark(b)(e.chosen) end
            b.MouseButton1Click:Connect(function()
                if e.keep then
                    e[2](b)
                    if e.redraw and box == target then fill(entries) end
                else
                    hide()
                    e[2](b)
                end
            end)
        end
    end
    -- bấm lại hàng đang mở thì đóng
    function questState.Popup(key, name, entries, stateFn)
        if current == key then return hide() end
        hide()
        local anchor = key
        while anchor.Parent and not anchor.Parent:FindFirstChildOfClass("UIListLayout") do anchor = anchor.Parent end
        local parent = anchor.Parent
        if not parent then return end
        local items = {}
        for i, c in ipairs(parent:GetChildren()) do
            if c:IsA("GuiObject") then items[#items + 1] = { c, c.LayoutOrder, i } end
        end
        table.sort(items, function(a, b)
            if a[2] ~= b[2] then return a[2] < b[2] end
            return a[3] < b[3]
        end)
        local at = 0
        for n, it in ipairs(items) do
            orders[it[1]] = it[2]
            it[1].LayoutOrder = n * 10
            if it[1] == anchor then at = n * 10 end
        end
        current, onState = key, stateFn
        box = Instance.new("Frame")
        box.Name = "BO_Inline"
        box.Size = UDim2.new(1, -16, 0, 0)
        box.AutomaticSize = Enum.AutomaticSize.Y
        box.BackgroundTransparency = 1
        box.BorderSizePixel = 0
        box.LayoutOrder = at + 5
        local layout = Instance.new("UIListLayout", box)
        layout.Padding = UDim.new(0, 4)
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        box.Parent = parent
        local ok, err = pcall(fill, entries)
        if not ok then warn("[BananaOtter] list: " .. tostring(err)) if current == key then hide() end return end
        if current ~= key then return end
        arrow(true)
        watch = key:GetPropertyChangedSignal("Text"):Connect(function() arrow(true) end)
    end
    questState.PopupClose = hide
    questState.PopupShown = function() return box ~= nil end
    Main:GetPropertyChangedSignal("Visible"):Connect(function()
        if not Main.Visible then hide() end
    end)
end)()

questState.SelectTab = selectTab

local function makeTab(name, labelKey)
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = Accent
    page.ScrollBarImageTransparency = 0.3
    page.ScrollingDirection = Enum.ScrollingDirection.Y
    page.ScrollingEnabled = true
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = PageArea
    local pageLayout = Instance.new("UIListLayout", page)
    pageLayout.Padding = UDim.new(0, 6)
    pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    Instance.new("UIPadding", page).PaddingBottom = UDim.new(0, 10)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 27)
    btn.BackgroundColor3 = BO.C.Row
    btn.BackgroundTransparency = 1
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.TextColor3 = TextMain
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.TextTruncate = Enum.TextTruncate.AtEnd
    -- thứ tự: cày → đánh → săn → sự kiện → vật phẩm → tiện ích → cài đặt
    btn.LayoutOrder = ({ Character = -3, FarmSettings = -2, Farm = 1, Combat = 2, Hunt = 3, Raid = 4, SeaEvent = 5, Event = 6, Noel = 7,
        Items = 8, Race = 9, Fruit = 10, Shop = -1, Status = 0, Teleport = 12, ESP = 13, Settings = 14 })[name] or 50
    btn.Parent = Sidebar
    BO.corner(btn, 6)
    Instance.new("UIPadding", btn).PaddingLeft = UDim.new(0, 14)
    local mark = Instance.new("Frame")
    mark.Name = "Mark"
    mark.Size = UDim2.new(0, 4, 0, 18)
    mark.AnchorPoint = Vector2.new(0, 0.5)
    mark.Position = UDim2.new(0, -12, 0.5, 0)
    mark.BackgroundColor3 = Color3.fromRGB(255, 205, 40)
    mark.BorderSizePixel = 0
    mark.Visible = false
    mark.Parent = btn
    BO.corner(mark, 2)
    onLang(function()
        btn.Text = T(labelKey)
        if page.Visible then questState.TabHead.Text = btn.Text end
    end)

    btn.MouseEnter:Connect(function()
        if not mark.Visible then BO.tween(btn, 0.1, { BackgroundTransparency = 0.55 }) end
    end)
    btn.MouseLeave:Connect(function()
        if not mark.Visible then BO.tween(btn, 0.1, { BackgroundTransparency = 1 }) end
    end)
    btn.MouseButton1Click:Connect(function() selectTab(name) end)

    pages[name] = page
    tabBtns[name] = btn
    return page
end

local function makeToggle(parent, text, defaultVal, cb)
    local state = defaultVal and true or false
    local row = BO.row(parent, 36, true)
    local lbl = BO.label(row, "", 12, Enum.Font.GothamBold, TextMain)
    lbl.Size = UDim2.new(1, -62, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    onLang(function() lbl.Text = T(text) end)
    local paint = BO.switch(row, state)
    row.MouseButton1Click:Connect(function()
        state = not state
        paint(state)
        cb(state)
    end)
    local function setter(v) -- đổi trạng thái bằng code, không gọi cb
        state = v and true or false
        paint(state)
    end
    questState.Paint = questState.Paint or {}
    questState.Paint[text] = setter
    return setter
end

local function makeCycleBtn(parent, prefix, options, currentIdx, cb, fmt)
    fmt = fmt or tostring
    local idx = currentIdx
    local row = BO.row(parent, 36, true)
    local leftLbl = BO.label(row, "", 12, Enum.Font.GothamBold, TextMain)
    leftLbl.Size = UDim2.new(1, -128, 1, 0)
    leftLbl.Position = UDim2.new(0, 12, 0, 0)
    leftLbl.TextTruncate = Enum.TextTruncate.AtEnd
    onLang(function() leftLbl.Text = T(prefix) end)
    local chip = BO.chip(row)
    onLang(function() chip.Text = fmt(options[idx]) end)
    row.MouseButton1Click:Connect(function()
        idx = (idx % #options) + 1
        chip.Text = fmt(options[idx])
        cb(options[idx])
    end)
end

local function makeActionBtn(parent, labelText, accentCol, cb)
    local danger = accentCol and accentCol.R > 0.85 and accentCol.G < 0.45
    local btn = BO.button(parent, "", danger and "danger" or "accent", 36)
    onLang(function() btn.Text = T(labelText) end)
    btn.MouseButton1Click:Connect(function() cb(btn) end)
    return btn
end

local function makeInfoRow(parent, labelKey, value)
    local row = BO.row(parent, 32, false)
    local left = BO.label(row, "", 12, Enum.Font.Gotham, TextSub)
    left.Size = UDim2.new(0.55, 0, 1, 0)
    left.Position = UDim2.new(0, 12, 0, 0)
    onLang(function() left.Text = T(labelKey) end)
    local right = BO.label(row, value, 12, Enum.Font.GothamSemibold, Accent, Enum.TextXAlignment.Right)
    right.Size = UDim2.new(0.45, -12, 1, 0)
    right.Position = UDim2.new(0.55, 0, 0, 0)
    right.TextTruncate = Enum.TextTruncate.AtEnd
    return right
end


-- thứ tự tab theo chủ đề: Farm → Chiến đấu → Săn → Bay → Trái cây → Shop → Auto Võ/Sea → Cài đặt
local farmTab = makeTab("Farm", "tab_farm")
if (getCurrentSea()) == 1 then questState.EventTab = makeTab("Event", "tab_event") end -- chỉ Sea 1
local combatTab = makeTab("Combat", "tab_combat")
questState.HuntTab = makeTab("Hunt", "tab_hunt")
questState.TpTab = makeTab("Teleport", "tab_tp")
local fruitTab = makeTab("Fruit", "tab_fruit")
questState.EspTab = makeTab("ESP", "tab_esp") -- lưu trong questState để không vượt giới hạn 200 biến local
questState.ShopTab = makeTab("Shop", "tab_shop")
questState.ItemTab = makeTab("Items", "tab_item")
if (getCurrentSea()) == 2 then questState.RaceTab = makeTab("Race", "tab_race") end
if (getCurrentSea()) >= 2 then questState.RaidTab = makeTab("Raid", "tab_raid") end
if (getCurrentSea()) == 2 then questState.EventTab = makeTab("Event", "tab_event") end
if (getCurrentSea()) >= 2 then questState.SeaTab = makeTab("SeaEvent", "tab_sea") end
local settingsTab = makeTab("Settings", "tab_settings")

questState.LoadStep(1, 8, "Thanh tìm kiếm")
;(function() -- thanh tìm kiếm: lọc tab, nhóm mục và chức năng
    local input = Instance.new("TextBox")
    input.Size = UDim2.new(0, 133, 0, 26)
    input.Position = UDim2.new(0, 14, 0, 48)
    input.BackgroundColor3 = BO.C.Row
    input.BorderSizePixel = 0
    input.ClearTextOnFocus = false
    input.Text = ""
    input.TextColor3 = TextMain
    input.PlaceholderColor3 = TextSub
    input.Font = Enum.Font.Gotham
    input.TextSize = 10
    input.TextXAlignment = Enum.TextXAlignment.Left
    input.ClipsDescendants = true
    input.Parent = Main
    BO.corner(input, 8)
    Instance.new("UIPadding", input).PaddingLeft = UDim.new(0, 26)
    questState.Lens(input, UDim2.new(0, -19, 0.5, -6))
    input.PlaceholderText = "Search section or Function"
    input.TextTruncate = Enum.TextTruncate.AtEnd

    local accents = {
        a = "àáảãạăằắẳẵặâầấẩẫậÀÁẢÃẠĂẰẮẲẴẶÂẦẤẨẪẬ", e = "èéẻẽẹêềếểễệÈÉẺẼẸÊỀẾỂỄỆ", i = "ìíỉĩịÌÍỈĨỊ",
        o = "òóỏõọôồốổỗộơờớởỡợÒÓỎÕỌÔỒỐỔỖỘƠỜỚỞỠỢ", u = "ùúủũụưừứửữựÙÚỦŨỤƯỪỨỬỮỰ", y = "ỳýỷỹỵỲÝỶỸỴ", d = "đĐ",
    }
    local plain = {}
    for base, list in pairs(accents) do
        for ch in list:gmatch(utf8.charpattern) do plain[ch] = base end
    end
    local function norm(t)
        return (string.lower((tostring(t):gsub(utf8.charpattern, function(c) return plain[c] end))))
    end
    local function textOf(obj)
        local t = {}
        local function add(o)
            if o:IsA("TextLabel") or o:IsA("TextButton") then t[#t + 1] = o.Text end
        end
        add(obj)
        for _, d in ipairs(obj:GetDescendants()) do add(d) end
        local extra = questState.DropText and questState.DropText[obj]
        if extra then
            local ok, more = pcall(extra)
            if ok then t[#t + 1] = more end
        end
        return norm(table.concat(t, " "))
    end

    local saved = {} -- trạng thái ẩn/hiện trước khi tìm
    local function apply()
        if questState.PopupClose then questState.PopupClose() end
        for obj, vis in pairs(saved) do obj.Visible = vis end
        saved = {}
        local q = norm(input.Text)
        if q == "" then
            for _, b in pairs(tabBtns) do b.Visible = true end
            return
        end
        local found, current = {}, nil
        for name, page in pairs(pages) do
            local tabHit = string.find(norm(tabBtns[name].Text), q, 1, true) ~= nil
            local any, section, sectionHit = tabHit, nil, false
            for _, obj in ipairs(page:GetChildren()) do
                if obj:IsA("GuiObject") then
                    saved[obj] = obj.Visible
                    local hit = obj.Visible and string.find(textOf(obj), q, 1, true) ~= nil
                    if obj.Name == "BO_Section" then
                        section, sectionHit = obj, hit
                        obj.Visible = saved[obj] and (tabHit or hit)
                        any = any or hit
                    else
                        local show = saved[obj] and (tabHit or sectionHit or hit)
                        obj.Visible = show
                        if show then
                            any = true
                            if section then section.Visible = saved[section] end
                        end
                    end
                end
            end
            tabBtns[name].Visible = any
            found[name] = any
            if page.Visible then current = name end
        end
        if current and not found[current] then
            for _, b in ipairs(Sidebar:GetChildren()) do
                if b:IsA("TextButton") and b.Visible then
                    for name, btn in pairs(tabBtns) do
                        if btn == b then questState.SelectTab(name) return end
                    end
                end
            end
        end
    end
    input:GetPropertyChangedSignal("Text"):Connect(apply)
end)()
local statsTab = farmTab -- "Chỉ số" gộp vào Farm cho gọn

-- tiêu đề nhóm trong tab
function questState.Header(parent, key)
    local _, lbl = BO.section(parent, "")
    onLang(function() lbl.Text = T(key) end)
    return lbl
end

local function indexOf(list, value, default)
    for i, v in ipairs(list) do
        if v == value then return i end
    end
    return default or 1
end

questState.LoadStep(2, 8, "Tab Farm")
questState.Header(farmTab, "hdr_farm")
questState.FarmSet = makeToggle(farmTab, "farm_auto", getgenv().NghungConfig.AutoFarm, function(v)
    local byHand = not v and getgenv().NghungConfig.AutoFarm -- code tự tắt thì đã gán false trước
    getgenv().NghungConfig.AutoFarm = v
    if v then questState.FarmOnAt = os.clock() end
    if not v then
        questState.FarmOffAt = os.clock()
        questState.Release()
        -- chức năng đang tự bật farm cũng dừng luôn, không cho bật lại
        if byHand and questState.FarmStopper then
            local stop = questState.FarmStopper
            questState.FarmStopper = nil
            stop()
        end
    end
end)
makeToggle(farmTab, "combat_autoclick", getgenv().NghungConfig.AutoClick, function(v)
    getgenv().NghungConfig.AutoClick = v
    pcall(saveConfigNow)
end)
I18N.vi.farm_bring, I18N.en.farm_bring = "Tự động gom quái", "Auto Bring Mobs"
makeToggle(farmTab, "farm_bring", getgenv().NghungConfig.BringMob, function(v)
    getgenv().NghungConfig.BringMob = v
    pcall(saveConfigNow)
end)
makeToggle(farmTab, "farm_chest", getgenv().NghungConfig.AutoChest, function(v)
    getgenv().NghungConfig.AutoChest = v
    if not v then questState.Release() end
end)


-- ═══ NHIỆM VỤ ẨN · giao diện (logic ở khối "HIDDEN QUEST" gần main loop) ═══
questState.Hidden = { Chain = false, Master = false, Boss = false, Scan = false, Radius = 500, ExtraBoss = {}, Idx = 1, Count = 0 }
if (getCurrentSea()) == 1 then questState.Header(farmTab, "hdr_hidden") end
;(function()
    local HQ = questState.Hidden
    local setChain
    HQ.SetFlags = function(chain)  -- 1 công tắc cho cả chuỗi: hỏi Secret Master, nhặt đồ, fix, đánh boss
        HQ.Chain, HQ.Master, HQ.Boss, HQ.Scan = chain, chain, chain, chain
        if setChain then setChain(chain) end
    end
    if (getCurrentSea()) == 1 then -- Sea khác không hiện
        setChain = makeToggle(farmTab, "hid_chain", false, function(v)
            HQ.Chain, HQ.Master, HQ.Boss, HQ.Scan = v, v, v, v
            if v then
                HQ.Visited, HQ.NextStop = nil, nil
            else
                HQ.Pending, HQ.GraceUntil, questState.PinAt = nil, nil, nil
                questState.BoltStop, questState.BoltPos = true, nil
                if questState.Tp and questState.Tp.hq then questState.Tp = nil end
            end
        end)
        HQ.StatusLbl = makeInfoRow(farmTab, "hid_status", T("hid_st_idle"))
        HQ.StatusLbl.TextTruncate = Enum.TextTruncate.AtEnd
    end

    -- 1 = xong, 2 = đã thử (không thấy tăng cấp), nil = chưa làm. Lưu file để lần sau không làm lại
    HQ.State = {}
    local file = "BananaOtter_secrets_" .. player.UserId .. ".json"
    local http = game:GetService("HttpService")
    pcall(function()
        if isfile and readfile and isfile(file) then HQ.State = http:JSONDecode(readfile(file)) end
    end)
    local paints = {}
    function HQ.Mark(title, value)
        HQ.State[title] = value
        if paints[title] then paints[title]() end
        if writefile then pcall(function() writefile(file, http:JSONEncode(HQ.State)) end) end
    end
    if (getCurrentSea()) == 1 then
        local LIST = { -- true = phải tự làm tay
            { "Middle Town", "Janus (Early Access)", true }, { "Middle Town", "Canh buồm", true }, { "Middle Town", "Bản đồ kho báu", true },
            { "Jungle", "Nối zipline", true }, { "Jungle", "Khỉ trộm mũ" }, { "Jungle", "Gorilla King thức tỉnh" },
            { "Pirate Village", "Cối xay gió" }, { "Pirate Village", "Loạn quán rượu" }, { "Pirate Village", "Chef thức tỉnh", true },
            { "Desert", "Cứu Hasan" }, { "Desert", "8 bia đá" }, { "Desert", "Xương rồng" },
            { "Frozen Village", "Phá băng cứu thầy" }, { "Frozen Village", "Người tuyết", true }, { "Frozen Village", "Yeti thức tỉnh" },
            { "Marine Fortress", "Kéo cờ" }, { "Marine Fortress", "Hải tặc tấn công", true }, { "Marine Fortress", "Vice Admiral thức tỉnh", true },
            { "Lower Skylands", "Tia sét" }, { "Lower Skylands", "Lâu đài bị chiếm" }, { "Lower Skylands", "Mây bí mật" },
            { "Upper Skylands", "Đền cổ", true }, { "Upper Skylands", "Sky Warlord thức tỉnh" }, { "Upper Skylands", "Lightning God (chuông)", true },
            { "Prison", "Chặn tù vượt ngục" }, { "Prison", "Chìa khoá và áo khoác" }, { "Prison", "Warden thức tỉnh" },
            { "Colosseum", "4 bức tượng" }, { "Colosseum", "Đấu sĩ 3 đợt" }, { "Colosseum", "Bắn bia", true },
            { "Magma Village", "Tổ magma" }, { "Magma Village", "Phá máy khoan" }, { "Magma Village", "Magma General thức tỉnh" },
            { "Underwater City", "Cưỡi bong bóng" }, { "Underwater City", "Xoay pha lê", true }, { "Underwater City", "Fishman Lord thức tỉnh" },
            { "Fountain City", "Xoay ống nước", true }, { "Fountain City", "Cống ngầm" }, { "Fountain City", "Cyborg thức tỉnh" },
        }
        local head = BO.button(farmTab, "Nhiệm vụ đã làm / chưa làm  ›", "accent", 34)
        head.MouseButton1Click:Connect(function()
            questState.Popup(head, "Nhiệm vụ Sea 1", function()
                local out = {}
                for _, item in ipairs(LIST) do
                    local title = item[2]
                    local v = HQ.State[title]
                    local status = v == 1 and "xong" or v == 2 and "đã thử" or item[3] and "tự làm" or "chưa"
                    out[#out + 1] = { item[1] .. " · " .. title .. " (" .. status .. ")", function()
                        HQ.Mark(title, not HQ.State[title] and 1 or nil)
                    end, chosen = v == 1, keep = true, redraw = true }
                end
                return out
            end)
        end)
    end
    makeToggle(questState.TpTab, "tool_water", false, function(v) questState.WalkWater = v end)
    makeToggle(questState.TpTab, "tool_lava", false, function(v) questState.NoLava = v end)
end)()

questState.LoadStep(3, 8, "Sự kiện")
-- ═══════════ SỰ KIỆN SEA 1: nghe chat / thông báo, báo tên + cách làm, bay tới đảo ═══════════
questState.SeaEvents = function() -- hàm riêng: tránh vượt giới hạn 200 biến local
    local EVENTS = {
        { "Jungle · Khỉ trộm mũ", "Jungle", { "footprint", "dấu chân" }, "Đánh cây có dấu chân, hạ khỉ, trả mũ cho Adventurer." },
        { "Pirate Village · Loạn quán rượu", "Pirate Village", { "broken out at the tavern", "quán rượu" }, "Vào cửa quán rượu đang rung, hạ 3 tên cướp, nói chuyện chủ quán lấy thuốc, rồi nhận thưởng ở Pirate Adventurer." },
        { "Frozen · Người tuyết", "Frozen Village", { "snow heavily", "tuyết rơi" }, "Chạm đống tuyết, lăn 3 quả cầu tuyết chụm lại." },
        { "Marine Fortress · Hải tặc tấn công", "Marine Fortress", { "pirate sails", "buồm" }, "5 phút sau tàu tới: dùng pháo pháo đài, mỗi tàu 2 phát; chìm hết thì nhận ở NPC nhiệm vụ Marine." },
        { "Skylands · Lâu đài bị xâm chiếm", "Skylands 1", { "invaded the skylands castle", "invaded the sky castle", "xâm chiếm" }, "1) Tới lâu đài ở Skylands tầng dưới. 2) Bấm nút phá nắp mái nâu to. 3) Vào trong hạ hết địch. 4) Đọc tờ giấy trên bàn gần nắp mái để lấy mã. 5) Nhập mã ở Angelic Vault giữa lâu đài, lấy kho báu. 6) Báo Angel Guard ở nhà xa nhất trong làng, đảo cao thứ hai." },
        { "Skylands · Mây bí mật", "Skylands 1", { "secret cloud", "đám mây bí mật" }, "1) Tìm đám mây vàng bay quanh đảo. 2) Đánh CHIÊU vào nó 3 lần, rương rơi ra. 3) Lần thứ 3 rơi rương kim cương. 4) Hạ hết địch, tên cuối rơi chìa. 5) Mở rương." },
        { "Colosseum · Đám đông", "Colosseum", { "roar of excitement", "đấu trường" }, "Bắn bia xám trên cột, rồi bắn đủ 18 bia trong 90 giây." },
        { "Magma · Máy khoan", "Magma Village", { "loud drilling", "tiếng khoan", "máy khoan" }, "Vào hầm mỏ sau đảo, né đèn, phá máy khoan." },
        { "Fountain · Cống ngầm (trăng tròn)", "Fountain City", { "full moon", "trăng tròn" }, "Nâng nắp cạnh Freezeburg Quest Giver, dọn 3 phòng." },
        { "Giáng Sinh · Phát quà ở North Pole", "North Pole", { "presents event", "sự kiện quà", "phát quà" }, "Tới giữa đảo North Pole, đứng trong vòng tròn trước giờ phát quà." },
        { "Desert · Thu hoạch xương rồng", "Desert", {}, "Nhận ở Desert Merchant, chờ xương rồng ra quả, chém lấy 10." },
        { "Middle Town · Janus (Early Access)", "Middle Town", {}, "Phá cửa sổ trên xe hỏng cạnh Experienced Captain, chờ Janus." },
    }

    local function islandPos(name)
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local folder = origin and origin:FindFirstChild("Locations")
        local best
        for _, o in ipairs(folder and folder:GetChildren() or {}) do
            if o:IsA("BasePart") then
                local n = string.lower(o.Name)
                if name == "Skylands 1" or name == "Skylands TOP" then
                    if string.find(n, "sky", 1, true) and (not best or (name == "Skylands 1" and o.Position.Y < best.Y)
                        or (name == "Skylands TOP" and o.Position.Y > best.Y)) then best = o.Position end
                elseif string.find(n, string.lower(name), 1, true) then
                    return o.Position
                end
            end
        end
        return best
    end

    -- cách tự làm: fight = đánh quái quanh đảo · npcs = nói chuyện NPC · objs = vật thể cần chạm / đấm
    local PLAN = {
        ["Jungle · Khỉ trộm mũ"] = { fight = true, objs = { "footprint" }, npcs = { "adventurer" } },
        ["Pirate Village · Loạn quán rượu"] = { fight = true, npcs = { "bartender", "tavern", "pirate adventurer" } },
        ["Frozen · Người tuyết"] = { objs = { "snowball", "snowpile", "snow pile" } },
        ["Marine Fortress · Hải tặc tấn công"] = { objs = { "cannon" }, npcs = { "marine" } },
        ["Skylands · Lâu đài bị xâm chiếm"] = { fight = true, npcs = { "angel guard" } },
        ["Skylands · Mây bí mật"] = { fight = true, objs = { "secretcloud", "secret cloud", "goldcloud", "golden cloud" } },
        ["Colosseum · Đám đông"] = { objs = { "target" } },
        ["Magma · Máy khoan"] = { fight = true, objs = { "drill" } },
        ["Fountain · Cống ngầm (trăng tròn)"] = { fight = true, objs = { "sewer", "manhole" } },
        ["Giáng Sinh · Phát quà ở North Pole"] = { objs = { "present", "gift" } },
        ["Desert · Thu hoạch xương rồng"] = { objs = { "cactus" }, npcs = { "desert merchant" } },
        ["Middle Town · Janus (Early Access)"] = { fight = true, objs = { "window" } },
    }

    local checks, active, token = {}, nil, 0

    local function stop()
        if not active then return end
        if checks[active] then checks[active](false) end
        active, token = nil, token + 1
        questState.Nearest, questState.Tp, questState.PinAt = nil, nil, nil
        holdPosition()
    end
    questState.Stoppers = questState.Stoppers or {}
    table.insert(questState.Stoppers, stop)

    local function findObject(patterns, center, used)
        local best, bestD
        local enemies = workspace:FindFirstChild("Enemies")
        for _, o in ipairs(workspace:GetDescendants()) do
            if (o:IsA("BasePart") or o:IsA("Model")) and not used[o] and not (enemies and o:IsDescendantOf(enemies)) then
                local n = string.lower(o.Name)
                for _, p in ipairs(patterns) do
                    if string.find(n, p, 1, true) then
                        local part = o:IsA("BasePart") and o or o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)
                        if part then
                            local d = (part.Position - center).Magnitude
                            if d < 1200 and (not bestD or d < bestD) then best, bestD = { obj = o, part = part }, d end
                        end
                        break
                    end
                end
            end
        end
        return best
    end

    local function interact(inst)
        for _, d in ipairs(inst:GetDescendants()) do
            if d:IsA("ProximityPrompt") and fireproximityprompt then pcall(fireproximityprompt, d)
            elseif d:IsA("ClickDetector") and fireclickdetector then pcall(fireclickdetector, d) end
        end
    end

    local function run(ev)
        stop()
        local pos = islandPos(ev[2])
        if not pos then
            notifyBanner(ev[1], "Chưa thấy đảo này trong game. " .. ev[4], Color3.fromRGB(255, 112, 125), 8, true)
            if checks[ev[1]] then checks[ev[1]](false) end
            return
        end
        if getgenv().NghungConfig.AutoFarm and questState.FarmSet then -- tắt cày cấp để không bị kéo về
            getgenv().NghungConfig.AutoFarm = false
            questState.FarmSet(false)
            questState.Release()
        end
        active, token = ev[1], token + 1
        if checks[active] then checks[active](true) end
        notifyBanner(ev[1], ev[4], Accent, 25, true)
        local mine, plan, used = token, PLAN[ev[1]] or {}, {}
        task.spawn(function()
            local function alive() return token == mine and not unloaded end
            questState.Tp = { name = ev[1], pos = pos + Vector3.new(0, 60, 0) }
            while alive() and questState.Tp do task.wait(0.3) end
            while alive() do
                for _, name in ipairs(plan.npcs or {}) do
                    local npcPos, npcName = questState.FindNpc({ name })
                    if npcPos and not used[npcName] and (npcPos - pos).Magnitude < 1200 and alive() then
                        used[npcName] = true
                        questState.Nearest = nil
                        if questState.GoTo(npcPos, npcName) and alive() then
                            local folder = workspace:FindFirstChild("NPCs")
                            local npc = folder and folder:FindFirstChild(npcName)
                            if npc then interact(npc) end
                        end
                    end
                end
                local found = plan.objs and alive() and findObject(plan.objs, pos, used)
                if found then
                    used[found.obj] = true
                    questState.Nearest = nil
                    if questState.GoTo(found.part.Position + Vector3.new(0, 4, 0), ev[1]) and alive() then
                        interact(found.obj)
                        local ch = player.Character
                        local root = ch and ch:FindFirstChild("HumanoidRootPart")
                        if root and firetouchinterest then
                            pcall(firetouchinterest, root, found.part, 0)
                            pcall(firetouchinterest, root, found.part, 1)
                        end
                        local tool = equipWeapon("Melee")
                        for _ = 1, 6 do
                            if not alive() or not tool then break end
                            pcall(function() tool:Activate() end)
                            pcall(function() tool.LeftClickRemote:FireServer(Vector3.new(0, -1, 0), 1) end)
                            task.wait(0.35)
                        end
                    end
                else
                    if plan.fight then questState.Nearest = pos end
                    task.wait(4)
                    used = {} -- quét lại: vật thể / NPC có thể vừa hiện ra
                end
                task.wait(0.3)
            end
        end)
    end

    local autoFly, lastAt, logged = false, {}, {}
    local function hear(raw, fromSystem)
        if unloaded or (getCurrentSea()) ~= 1 then return end
        local text = string.gsub(tostring(raw or ""), "<[^>]->", "") -- bỏ màu chữ và tên vùng <...>
        if #text < 8 then return end
        local low = string.lower(text)
        for _, ev in ipairs(EVENTS) do
            for _, key in ipairs(ev[3]) do
                if string.find(low, key, 1, true) then
                    if os.clock() - (lastAt[ev[1]] or -100) < 60 then return end
                    lastAt[ev[1]] = os.clock()
                    if autoFly then run(ev) else notifyBanner("SỰ KIỆN: " .. ev[1], ev[4], Accent, 25, true) end
                    return
                end
            end
        end
        -- thông báo đỏ / hệ thống chưa nhận ra: lưu lại để bổ sung câu tiếng Việt
        if (fromSystem or string.find(tostring(raw), "255,102,102", 1, true)) and not logged[text]
            and not string.find(low, "đám mây trước tiên", 1, true) then
            logged[text] = true
            if appendfile then pcall(appendfile, "BananaOtter_Events.txt", text .. "\n") end
        end
    end

    pcall(function()
        game:GetService("TextChatService").MessageReceived:Connect(function(msg)
            if not msg.TextSource then hear(msg.Text, true) end
        end)
    end)
    playerGui.DescendantAdded:Connect(function(obj)
        if obj:IsA("TextLabel") and string.find(obj:GetFullName(), "Notification", 1, true) then
            task.delay(0.2, function() pcall(function() hear(obj.Text, false) end) end)
        end
    end)

    local tab = questState.EventTab
    makeToggle(tab, "Tự làm khi có thông báo sự kiện", false, function(v) autoFly = v end)
    for _, ev in ipairs(EVENTS) do
        local row = BO.row(tab, 36, true)
        local lbl = BO.label(row, ev[1], 12, Enum.Font.Gotham, TextMain)
        lbl.Size = UDim2.new(1, -50, 1, 0)
        lbl.Position = UDim2.new(0, 12, 0, 0)
        lbl.TextTruncate = Enum.TextTruncate.AtEnd
        local paint = BO.checkBox(row, -10)
        paint(false)
        checks[ev[1]] = paint
        row.MouseButton1Click:Connect(function()
            if active == ev[1] then stop() else run(ev) end
        end)
    end
end
if (getCurrentSea()) == 1 then questState.SeaEvents() end

do
    local flyOptions = { 150, 200, 240, 300, 380, 480 }
    questState.Header(questState.TpTab, "hdr_fly")
    makeCycleBtn(questState.TpTab, "set_flyspeed", flyOptions, indexOf(flyOptions, getgenv().NghungConfig.TweenSpeed, 3), function(val)
        getgenv().NghungConfig.TweenSpeed = val
        getgenv().NghungConfig.FastFly = val > 190
        getgenv().NghungConfig.FastFlySpeed = math.max(val, 200)
        saveConfigNow()
    end, function(v) return tostring(v) end)
    questState.Header(questState.TpTab, "hdr_run")
    local runOptions = { 16, 24, 32, 45, 60, 80, 100, 130 }
    makeCycleBtn(questState.TpTab, "set_runspeed", runOptions, indexOf(runOptions, getgenv().NghungConfig.WalkSpeed, 1), function(val)
        getgenv().NghungConfig.WalkSpeed = val
        saveConfigNow()
    end, function(v) return v == 16 and L("16 (mặc định)", "16 (default)") or tostring(v) end)
    local jumpOptions = { 0, 80, 120, 160, 220, 300 }
    makeCycleBtn(questState.TpTab, "set_jump", jumpOptions, indexOf(jumpOptions, getgenv().NghungConfig.JumpBoost, 1), function(val)
        getgenv().NghungConfig.JumpBoost = val
        saveConfigNow()
    end, function(v) return v == 0 and L("Mặc định", "Default") or tostring(v) end)
    if questState.RunConn then questState.RunConn:Disconnect() end
    if questState.RunConn2 then questState.RunConn2:Disconnect() end
    pcall(function() RunService:UnbindFromRenderStep("BO_RunSpeed") end)

    -- chạy nhanh: tự đẩy nhân vật theo hướng đang đi (game có ghi đè WalkSpeed cũng vẫn nhanh)
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.RespectCanCollide = true
    questState.RunConn = RunService.Heartbeat:Connect(function(dt)
        if unloaded then return end
        local ws = getgenv().NghungConfig.WalkSpeed
        local ch = player.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local root = ch and ch:FindFirstChild("HumanoidRootPart")
        if not ws or ws <= 16 or not hum or not root or hum.Health <= 0 or hum.Sit then return end
        if currentTween or questState.Noclipped then return end -- đang bay / farm thì không đẩy
        local dir = hum.MoveDirection
        local extra = ws - hum.WalkSpeed
        if extra <= 0 or dir.Magnitude < 0.1 then return end
        local step = dir * extra * math.min(dt, 0.1)
        rp.FilterDescendantsInstances = { ch }
        if workspace:Raycast(root.Position, step + dir.Unit * 2, rp) then return end -- phía trước là tường
        root.CFrame = root.CFrame + step
    end)

    -- nhảy cao: ngay khi nhân vật bắt đầu nhảy thì đẩy lên mạnh hơn
    local hooked
    questState.RunConn2 = RunService.Heartbeat:Connect(function()
        local ch = player.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if not hum or hum == hooked then return end
        hooked = hum
        if questState.JumpConn then questState.JumpConn:Disconnect() end
        questState.JumpConn = hum.StateChanged:Connect(function(_, new)
            local power = getgenv().NghungConfig.JumpBoost or 0
            if unloaded or power <= 0 or new ~= Enum.HumanoidStateType.Jumping or questState.Noclipped then return end
            task.delay(0.05, function()
                local root = ch:FindFirstChild("HumanoidRootPart")
                if root then
                    local v = root.AssemblyLinearVelocity
                    root.AssemblyLinearVelocity = Vector3.new(v.X, power, v.Z)
                end
            end)
        end)
    end)
    questState.Header(questState.TpTab, "hdr_tp")
end

questState.LoadStep(4, 8, "Tab ESP")
-- ═══════════ ESP (tab riêng) · FIX LAG ═══════════
do
    local cfg = getgenv().NghungConfig
    local Lighting = game:GetService("Lighting")
    local MAX_BOARDS = 40
    local espTab = questState.EspTab
    local espFolder = Instance.new("Folder")
    espFolder.Name = "BO_EspBoards"
    espFolder.Parent = ScreenGui
    local playerBoards, islandBoards, chestBoards = {}, {}, {}
    local chestList, chestScanAt = {}, 0

    local function newBoard(color, width, offsetY)
        local gui = Instance.new("BillboardGui")
        gui.Name = "BO_Esp"
        gui.AlwaysOnTop = true
        gui.Size = UDim2.new(0, width or 150, 0, 32)
        gui.StudsOffset = Vector3.new(0, offsetY or 3, 0)
        gui.LightInfluence = 0
        gui.ResetOnSpawn = false
        gui.Parent = espFolder
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.TextColor3 = color
        label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        label.TextStrokeTransparency = 0.4
        label.Font = Enum.Font.GothamBold
        label.TextSize = 12
        label.TextWrapped = true
        label.Parent = gui
        return { gui = gui, label = label, text = "" }
    end

    local function setText(b, text)
        if b.text ~= text then
            b.text = text
            b.label.Text = text
        end
    end

    local function clearBoards(map)
        for k, b in pairs(map) do
            pcall(function() b.gui:Destroy() end)
            map[k] = nil
        end
    end

    ;(function()
    -- Berry: bụi cây mang tag "BerryBush", tên quả nằm trong attribute của bụi
    local berryBoards = {}
    local CollectionService = game:GetService("CollectionService")
    local function updateBerries(root)
        if not cfg.BerryESP then
            if next(berryBoards) then clearBoards(berryBoards) end
            return
        end
        local cand = {}
        for _, bush in ipairs(CollectionService:GetTagged("BerryBush")) do
            local names = {}
            for _, v in pairs(bush:GetAttributes()) do
                if type(v) == "string" and v ~= "" then names[#names + 1] = v end
            end
            local model = bush.Parent
            if #names > 0 and model and bush:IsDescendantOf(workspace) then
                local ok, cf = pcall(function() return model:GetPivot() end)
                if ok then
                    table.sort(names)
                    local d = root and (cf.Position - root.Position).Magnitude or 0
                    cand[#cand + 1] = { bush = bush, pos = cf.Position, d = d, text = table.concat(names, ", ") }
                end
            end
        end
        table.sort(cand, function(a, b) return a.d < b.d end)
        local seen = {}
        for i = 1, math.min(#cand, MAX_BOARDS) do
            local c = cand[i]
            seen[c.bush] = true
            local b = berryBoards[c.bush]
            if not b or not b.gui.Parent then
                b = newBoard(Color3.fromRGB(190, 120, 255), 180, 2)
                local anchor = Instance.new("Attachment") -- điểm neo tại vị trí bụi cây
                anchor.Name = "BO_BerryPoint"
                anchor.Parent = workspace.Terrain
                b.anchor = anchor
                b.gui.Adornee = anchor
                b.gui.Destroying:Connect(function() anchor:Destroy() end)
                berryBoards[c.bush] = b
            end
            b.anchor.WorldPosition = c.pos
            setText(b, string.format("%s\n%d m", c.text, math.floor(c.d / 5) * 5))
        end
        for k, b in pairs(berryBoards) do
            if not seen[k] then
                pcall(function() b.gui:Destroy() end)
                berryBoards[k] = nil
            end
        end
    end
    questState.BerryUpdate, questState.BerryBoards = updateBerries, berryBoards
    end)()

    local function updatePlayers(root)
        if not cfg.PlayerESP then
            if next(playerBoards) then clearBoards(playerBoards) end
            return
        end
        local range = 0 -- không giới hạn
        local seen, count = {}, 0
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= player then
                local ch = plr.Character
                local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local dist = root and (hrp.Position - root.Position).Magnitude or 0
                    if (range <= 0 or dist <= range) and count < MAX_BOARDS then
                        count += 1
                        seen[plr] = true
                        local b = playerBoards[plr]
                        if not b or not b.gui.Parent then
                            b = newBoard(Color3.fromRGB(255, 90, 90), 170, 3.5)
                            playerBoards[plr] = b
                        end
                        if b.gui.Adornee ~= hrp then b.gui.Adornee = hrp end
                        local data = plr:FindFirstChild("Data")
                        local lv = data and data:FindFirstChild("Level")
                        local hp = math.floor(hum.Health / math.max(hum.MaxHealth, 1) * 100)
                        local nm = (plr.DisplayName ~= "" and plr.DisplayName) or plr.Name
                        setText(b, string.format("%s%s\n%d m • %d%%", nm,
                            lv and (" [Lv." .. tostring(lv.Value) .. "]") or "",
                            math.floor(dist / 5) * 5, hp))
                    end
                end
            end
        end
        for plr, b in pairs(playerBoards) do
            if not seen[plr] then
                pcall(function() b.gui:Destroy() end)
                playerBoards[plr] = nil
            end
        end
    end

    -- nhiều đảo cùng tên Skylands: đánh số 1, 2, 3... từ thấp lên cao
    function questState.IslandName(isl, folder)
        if not string.find(string.lower(isl.Name), "sky", 1, true) then return isl.Name end
        local rank = 1
        for _, o in ipairs(folder:GetChildren()) do
            if o ~= isl and o:IsA("BasePart") and string.find(string.lower(o.Name), "sky", 1, true)
                and o.Position.Y < isl.Position.Y then
                rank += 1
            end
        end
        return "Skylands " .. rank
    end

    local function updateIslands(root)
        if not cfg.IslandESP then
            if next(islandBoards) then clearBoards(islandBoards) end
            return
        end
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local folder = origin and origin:FindFirstChild("Locations")
        if not folder then return end
        local seen, count = {}, 0
        for _, isl in ipairs(folder:GetChildren()) do
            if isl:IsA("BasePart") and isl.Name ~= "Sea" and count < MAX_BOARDS then
                count += 1
                seen[isl] = true
                local b = islandBoards[isl]
                if not b or not b.gui.Parent then
                    b = newBoard(Color3.fromRGB(90, 200, 255), 200, 0)
                    b.gui.Adornee = isl
                    b.gui.StudsOffset = Vector3.new(0, 80, 0)
                    islandBoards[isl] = b
                end
                local dist = root and (isl.Position - root.Position).Magnitude or 0
                setText(b, string.format("%s\n%d m", questState.IslandName(isl, folder), math.floor(dist / 10) * 10))
            end
        end
        for isl, b in pairs(islandBoards) do
            if not seen[isl] then
                pcall(function() b.gui:Destroy() end)
                islandBoards[isl] = nil
            end
        end
    end

    local function updateChests(root)
        if not cfg.ChestESP then
            if next(chestBoards) then clearBoards(chestBoards) end
            return
        end
        local now = os.clock()
        if now - chestScanAt > 4 then
            chestScanAt = now
            chestList = {}
            for _, o in ipairs(workspace:GetDescendants()) do
                if o:IsA("BasePart") and string.match(o.Name, "^Chest%d") then
                    chestList[#chestList + 1] = o
                end
            end
        end
        local range = 0 -- không giới hạn
        local cand = {}
        for _, c in ipairs(chestList) do
            if c.Parent and c:IsDescendantOf(workspace) and c.CanTouch and not c:GetAttribute("IsDisabled") then
                local dist = root and (c.Position - root.Position).Magnitude or 0
                if range <= 0 or dist <= range then cand[#cand + 1] = { c = c, d = dist } end
            end
        end
        table.sort(cand, function(a, b) return a.d < b.d end)
        local en = cfg.Language == "en"
        local label = en and { "Silver chest", "Gold chest", "Diamond chest" } or { "Rương bạc", "Rương vàng", "Rương kim cương" }
        local colors = { Color3.fromRGB(215, 215, 225), Color3.fromRGB(255, 215, 60), Color3.fromRGB(170, 120, 255) }
        local seen = {}
        for i = 1, math.min(#cand, MAX_BOARDS) do
            local c = cand[i].c
            seen[c] = true
            local tier = math.clamp(tonumber(string.match(c.Name, "^Chest(%d)")) or 1, 1, 3)
            local b = chestBoards[c]
            if not b or not b.gui.Parent then
                b = newBoard(colors[tier], 150, 2)
                b.gui.Adornee = c
                chestBoards[c] = b
            end
            setText(b, string.format("%s\n%d m", label[tier], math.floor(cand[i].d / 5) * 5))
        end
        for c, b in pairs(chestBoards) do
            if not seen[c] then
                pcall(function() b.gui:Destroy() end)
                chestBoards[c] = nil
            end
        end
    end

    -- Hoa tộc V2: Flower1 (xanh), Flower2 (đỏ) nằm trên map; hoa vàng rớt từ quái (Swan Pirate)
    local flowerBoards = {}
    local function updateFlowers(root)
        if not cfg.FlowerESP or (getCurrentSea()) ~= 2 then
            if next(flowerBoards) then clearBoards(flowerBoards) end
            return
        end
        local en = cfg.Language == "en"
        local seen = {}
        local function mark(obj, part, text, color)
            seen[obj] = true
            local b = flowerBoards[obj]
            if not b or not b.gui.Parent then
                b = newBoard(color, 170, 3)
                b.gui.Adornee = part
                flowerBoards[obj] = b
            end
            local d = root and math.floor((part.Position - root.Position).Magnitude) or 0
            setText(b, string.format("%s\n%d m", text, d))
        end
        for _, f in ipairs({
            { "Flower1", en and "Blue flower" or "Hoa xanh", Color3.fromRGB(80, 160, 255) },
            { "Flower2", en and "Red flower" or "Hoa đỏ", Color3.fromRGB(255, 80, 80) },
        }) do
            local obj = workspace:FindFirstChild(f[1])
            local part = obj and (obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart", true))
            if part and part.Transparency < 1 then mark(obj, part, f[2], f[3]) end
        end
        local folder = workspace:FindFirstChild("Enemies")
        for _, mob in ipairs(folder and folder:GetChildren() or {}) do
            local hum = mob:FindFirstChildOfClass("Humanoid")
            local r = mob:FindFirstChild("HumanoidRootPart")
            if hum and r and hum.Health > 0 and string.find(mob.Name, "Swan Pirate", 1, true) then
                mark(mob, r, en and "Yellow flower (kill)" or "Hoa vàng (đánh)", Color3.fromRGB(255, 220, 60))
            end
        end
        for k, b in pairs(flowerBoards) do
            if not seen[k] then
                pcall(function() b.gui:Destroy() end)
                flowerBoards[k] = nil
            end
        end
    end

    task.spawn(function()
        while not unloaded do
            task.wait(0.1)
            if cfg.PlayerESP or cfg.IslandESP or cfg.ChestESP or cfg.FlowerESP or cfg.BerryESP or next(questState.BerryBoards) or next(flowerBoards) or next(playerBoards) or next(islandBoards) or next(chestBoards) then
                local ch = player.Character
                local root = ch and ch:FindFirstChild("HumanoidRootPart")
                pcall(updatePlayers, root)
                pcall(updateIslands, root)
                pcall(updateChests, root)
                pcall(updateFlowers, root)
                pcall(questState.BerryUpdate, root)
            end
        end
    end)

    -- ───────── FIX LAG ─────────
    local PARTICLES = { ParticleEmitter = true, Trail = true, Beam = true, Smoke = true, Fire = true, Sparkles = true }
    local EFFECTS = { BloomEffect = true, BlurEffect = true, SunRaysEffect = true, DepthOfFieldEffect = true }
    local lag = { on = false, hard = false, saved = {}, off = setmetatable({}, { __mode = "k" }), parts = setmetatable({}, { __mode = "k" }) }

    local function lightenOne(d)
        if PARTICLES[d.ClassName] then
            if lag.off[d] == nil then lag.off[d] = d.Enabled end
            d.Enabled = false
        end
    end

    local function applyFixLag(on)
        if on and not lag.on then
            lag.on = true
            local sv = lag.saved
            pcall(function() sv.Quality = settings().Rendering.QualityLevel end)
            pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
            pcall(function() sv.Shadows = Lighting.GlobalShadows; Lighting.GlobalShadows = false end)
            pcall(function()
                local t = workspace.Terrain
                sv.Wave, sv.Refl, sv.Speed = t.WaterWaveSize, t.WaterReflectance, t.WaterWaveSpeed
                t.WaterWaveSize, t.WaterReflectance, t.WaterWaveSpeed = 0, 0, 0
            end)
            sv.Fx = {}
            for _, e in ipairs(Lighting:GetChildren()) do
                if EFFECTS[e.ClassName] then
                    sv.Fx[e] = e.Enabled
                    pcall(function() e.Enabled = false end)
                end
            end
            task.spawn(function()
                local n = 0
                for _, d in ipairs(workspace:GetDescendants()) do
                    if not lag.on then break end
                    pcall(lightenOne, d)
                    n += 1
                    if n % 600 == 0 then task.wait() end
                end
            end)
            lag.conn = workspace.DescendantAdded:Connect(function(d)
                if lag.on then pcall(lightenOne, d) end
            end)
        elseif not on and lag.on then
            lag.on = false
            if lag.conn then lag.conn:Disconnect() lag.conn = nil end
            local sv = lag.saved
            pcall(function() if sv.Quality then settings().Rendering.QualityLevel = sv.Quality end end)
            pcall(function() if sv.Shadows ~= nil then Lighting.GlobalShadows = sv.Shadows end end)
            pcall(function()
                local t = workspace.Terrain
                if sv.Wave then t.WaterWaveSize, t.WaterReflectance, t.WaterWaveSpeed = sv.Wave, sv.Refl, sv.Speed end
            end)
            for e, en in pairs(sv.Fx or {}) do pcall(function() e.Enabled = en end) end
            for d, en in pairs(lag.off) do
                if d.Parent then pcall(function() d.Enabled = en end) end
                lag.off[d] = nil
            end
        end
    end

    local function hardOne(d)
        if d:IsA("BasePart") then
            if lag.parts[d] == nil then lag.parts[d] = { d.Material, d.Reflectance, d.CastShadow } end
            d.Material = Enum.Material.SmoothPlastic
            d.Reflectance = 0
            d.CastShadow = false
        elseif d:IsA("Decal") or d:IsA("Texture") then
            if lag.parts[d] == nil then lag.parts[d] = { d.Transparency } end
            d.Transparency = 1
        end
    end

    local function isCharacterPart(d)
        local m = d:FindFirstAncestorOfClass("Model")
        return m ~= nil and m:FindFirstChildOfClass("Humanoid") ~= nil
    end

    local function applyHard(on)
        if on and not lag.hard then
            lag.hard = true
            task.spawn(function()
                local n = 0
                for _, d in ipairs(workspace:GetDescendants()) do
                    if not lag.hard then break end
                    if (d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture")) and not isCharacterPart(d) then
                        pcall(hardOne, d)
                    end
                    n += 1
                    if n % 400 == 0 then task.wait() end
                end
            end)
            lag.hconn = workspace.DescendantAdded:Connect(function(d)
                if lag.hard and (d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture")) then
                    task.defer(function()
                        if lag.hard and d.Parent and not isCharacterPart(d) then pcall(hardOne, d) end
                    end)
                end
            end)
        elseif not on and lag.hard then
            lag.hard = false
            if lag.hconn then lag.hconn:Disconnect() lag.hconn = nil end
            task.spawn(function()
                local n = 0
                for d, rec in pairs(lag.parts) do
                    if d.Parent then
                        pcall(function()
                            if #rec == 3 then
                                d.Material, d.Reflectance, d.CastShadow = rec[1], rec[2], rec[3]
                            else
                                d.Transparency = rec[1]
                            end
                        end)
                    end
                    lag.parts[d] = nil
                    n += 1
                    if n % 400 == 0 then task.wait() end
                end
            end)
        end
    end

    questState.EspCleanup = function()
        clearBoards(playerBoards)
        clearBoards(islandBoards)
        clearBoards(chestBoards)
        clearBoards(flowerBoards)
        clearBoards(questState.BerryBoards)
        applyHard(false)
        applyFixLag(false)
    end

    -- ───────── giao diện tab ESP ─────────
    questState.Header(espTab, "hdr_esp")
    I18N.vi.esp_berry, I18N.en.esp_berry = "ESP Berry", "ESP Berry"
    makeToggle(espTab, "esp_berry", cfg.BerryESP, function(v)
        cfg.BerryESP = v
        if not v then clearBoards(questState.BerryBoards) end
        pcall(saveConfigNow)
    end)
    makeToggle(espTab, "esp_island", cfg.IslandESP, function(v)
        cfg.IslandESP = v
        if not v then clearBoards(islandBoards) end
        pcall(saveConfigNow)
    end)
    makeToggle(espTab, "fruit_esp", cfg.FruitESP, function(v)
        cfg.FruitESP = v
        updateFruitEsp()
        pcall(saveConfigNow)
    end)
    makeToggle(espTab, "esp_player", cfg.PlayerESP, function(v)
        cfg.PlayerESP = v
        if not v then clearBoards(playerBoards) end
        pcall(saveConfigNow)
    end)
    makeToggle(espTab, "esp_chest", cfg.ChestESP, function(v)
        cfg.ChestESP = v
        if not v then clearBoards(chestBoards) end
        pcall(saveConfigNow)
    end)
    if (getCurrentSea()) == 2 then
        makeToggle(espTab, "esp_flower", cfg.FlowerESP, function(v)
            cfg.FlowerESP = v
            if not v then clearBoards(flowerBoards) end
            pcall(saveConfigNow)
        end)
    end

    questState.Header(espTab, "hdr_lag")
    local setLight, setHard
    setLight = makeToggle(espTab, "lag_fix", cfg.FixLag, function(v)
        cfg.FixLag = v
        applyFixLag(v)
        if not v and cfg.FixLagHard then
            cfg.FixLagHard = false
            applyHard(false)
            setHard(false)
        end
    end)
    setHard = makeToggle(espTab, "lag_hard", cfg.FixLagHard, function(v)
        cfg.FixLagHard = v
        applyHard(v)
        if v and not cfg.FixLag then
            cfg.FixLag = true
            applyFixLag(true)
            setLight(true)
        end
    end)
    if cfg.FixLag then applyFixLag(true) end
    if cfg.FixLagHard then applyHard(true) end
end

questState.LoadStep(5, 8, "Tab Trái ác quỷ")
questState.Header(fruitTab, "hdr_fruit_find")
makeToggle(fruitTab, "fruit_find", getgenv().NghungConfig.FindFruit, function(v)
    getgenv().NghungConfig.FindFruit = v
    if not v then
        FruitState.Target = nil
        questState.Release()
    end
end)
makeToggle(fruitTab, "fruit_store", getgenv().NghungConfig.AutoStoreFruit, function(v)
    getgenv().NghungConfig.AutoStoreFruit = v
end)

questState.Header(fruitTab, "hdr_fruit_roll")
makeToggle(fruitTab, "fruit_random", getgenv().NghungConfig.AutoRandomFruit, function(v)
    getgenv().NghungConfig.AutoRandomFruit = v
end)
I18N.vi.rf_mode, I18N.en.rf_mode = "Random bằng", "Roll with"
makeCycleBtn(fruitTab, "rf_mode", { "beli", "candy" }, getgenv().NghungConfig.RandomMode == "candy" and 2 or 1, function(v)
    getgenv().NghungConfig.RandomMode = v
    questState.RfNextAt = 0
    pcall(saveConfigNow)
end, function(v)
    if v == "candy" then return L("Kẹo (250)", "Candy (250)") end
    return L("Tiền (Beli)", "Money (Beli)")
end)
makeActionBtn(fruitTab, "fruit_now", AccentPurple, function(btn)
    task.spawn(function()
        local ok, msg = tryRandomFruit()
        StatusBar.Text = T("status_rf", msg)
        if ok then
            notifyBanner(T("rf_ok_title"), msg, Accent, 4.5)
        else
            notifyBanner(T("rf_fail_title"), msg, Color3.fromRGB(255, 112, 125), 6)
        end
    end)
end)

-- ═══════════ NHẬP TOÀN BỘ CODE GAME ═══════════
-- Danh sách gom từ nhiều trang (cập nhật 17/12/2026). Code hết hạn/đã dùng server sẽ từ chối, không hại gì.
questState.Codes = {
    -- đang chạy
    "SUB2GAMERROBOT_EXP1", "SUB2GAMERROBOT_RESET1", "KITT_RESET", "Sub2UncleKizaru", "EASTEREXP",
    "LIGHTNINGABUSE", "1LOSTADMIN", "VENOMREWORK", "CHRISTMASSOON", "66BVISITS",
    "Sub2CaptainMaui", "Sub2Fer999", "Enyu_is_Pro", "Starcodeheo", "Magicbus", "JCWK", "kittgaming",
    "Bluxxy", "BUXXY", "Axiore", "TheGreatAce", "Sub2NoobMaster123", "TantaiGaming", "StrawHatMaine",
    "Sub2Daigrock", "Sub2OfficialNoobie", "Bignews", "fudd10_v2", "Fudd10", "CHANDLER", "KITT",
    -- cũ / có trang ghi hết hạn (thử nốt cho đủ)
    "15B_BESTBROTHERS", "1BILLION", "2BILLION", "1MLIKES_RESET", "24NOADMIN", "ADMINFIGHT", "ADMINHACKED",
    "ADMIN_STRENGTH", "ADMIN_TROLL", "ADMIN", "BANDOL", "BANEXPLOIT", "BOSS", "CHANDLER2", "CODE_SERVICIO",
    "DEVSCOOKING", "DRAGONABUSE", "EASTER", "E_SERVICIO", "GAMERROBOT", "GAMER_ROBOT_1M", "GIFTING_HOURS",
    "NOMOREHACK", "NOOB2PRO", "NOOB_REFUND", "SEATROLLING", "SECRET_ADMIN", "STAFFBATTLE", "TRIPLEABUSE",
    "UPD15", "UPD16", "UPD17", "UPD18", "UPD19", "UPD20", "XMAS", "XMAS2023", "XMAS2024", "YOUTUBE", "krazydares",
}

function questState.RedeemAll()
    if questState.RedeemBusy then
        notifyBanner(T("codes_title"), T("codes_busy"), Accent, 3)
        return
    end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local redeem = remotes and remotes:FindFirstChild("Redeem")
    if not redeem then
        notifyBanner(T("codes_title"), T("codes_noremote"), Color3.fromRGB(255, 112, 125), 5)
        return
    end
    questState.RedeemBusy = true
    task.spawn(function()
        local list, seen = {}, {}
        for _, c in ipairs(questState.Codes) do
            local k = string.lower(c)
            if not seen[k] then seen[k] = true list[#list + 1] = c end
        end
        local accepted, rejected = 0, 0
        local function try(code)
            local ok, res = pcall(function()
                if redeem:IsA("RemoteFunction") then return redeem:InvokeServer(code) end
                redeem:FireServer(code)
                return true
            end)
            if not ok then return false end
            if type(res) == "string" then
                local low = string.lower(res)
                if string.find(low, "invalid", 1, true) or string.find(low, "expired", 1, true)
                    or string.find(low, "already", 1, true) or string.find(low, "used", 1, true)
                    or string.find(low, "not ", 1, true) or string.find(low, "error", 1, true) then
                    return false
                end
            elseif res == false or res == nil then
                return res == nil -- FireServer / không trả giá trị: coi như đã gửi
            end
            return true
        end
        for i, code in ipairs(list) do
            StatusBar.Text = "  " .. T("codes_run", i, #list, code)
            local good = try(code)
            local up = string.upper(code)
            if not good and up ~= code then good = try(up) end -- phòng server phân biệt hoa/thường
            if good then accepted += 1 else rejected += 1 end
            task.wait(0.6)
        end
        questState.RedeemBusy = false
        local msg = T("codes_done", #list, accepted, rejected)
        StatusBar.Text = "  " .. msg
        notifyBanner(T("codes_title"), msg, Accent, 6)
    end)
end

questState.Header(fruitTab, "hdr_codes")
makeActionBtn(fruitTab, "codes_all", AccentPurple, function()
    questState.RedeemAll()
end)

local reachOptions = { 50, 70, 90, 110 }
local heightOptions = { 6.5, 8, 10, 13, 16, 20, 25, 30, 35, 40 }
local weaponOptions = { "Melee", "Sword", "Gun", "Fruit" }
local statOptions = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }

local function makeList(parent, titleKey, options, key, prefix)
    local cfg = getgenv().NghungConfig
    local head = Instance.new("TextButton")
    BO.listButton(head)
    head.Parent = parent
    local function refresh()
        head.Text = T(titleKey) .. T(prefix .. tostring(cfg[key])) .. "  ›"
    end
    head.MouseButton1Click:Connect(function()
        questState.Popup(head, T(titleKey), function()
            local out = {}
            for _, v in ipairs(options) do
                out[#out + 1] = { T(prefix .. tostring(v)), function()
                    cfg[key] = v
                    refresh()
                    saveConfigNow()
                end, chosen = cfg[key] == v }
            end
            return out
        end)
    end)
    onLang(refresh)
    questState.Binds = questState.Binds or {}
    table.insert(questState.Binds, refresh)
end
questState.LoadStep(6, 8, "Tab Chiến đấu")
questState.Header(combatTab, "hdr_weapon")
makeList(combatTab, "pick_weapon", { "Melee", "Sword", "Gun", "Fruit" }, "WeaponType", "weapon_")
makeList(combatTab, "combat_speed", { 1, 2, 3 }, "AttackSpeed", "speed_")
;(function() -- chọn tốc độ ở đây cũng đổi "Thời gian chờ đánh"
    local last = getgenv().NghungConfig.AttackSpeed
    task.spawn(function()
        while task.wait(0.3) and not unloaded do
            local now = getgenv().NghungConfig.AttackSpeed
            if now ~= last then
                last = now
                getgenv().NghungConfig.AttackDelay = ({ 35, 17, 7 })[now] or 17
                saveConfigNow()
            end
        end
    end)
end)()
makeToggle(combatTab, "combat_fast", getgenv().NghungConfig.FastAttack, function(v)
    getgenv().NghungConfig.FastAttack = v
end)
makeCycleBtn(combatTab, "combat_reach", reachOptions, indexOf(reachOptions, getgenv().NghungConfig.ReachRadius, 2), function(val)
    getgenv().NghungConfig.ReachRadius = val
end)
makeCycleBtn(combatTab, "combat_height", heightOptions, indexOf(heightOptions, getgenv().NghungConfig.FarmHeight, 2), function(val)
    getgenv().NghungConfig.FarmHeight = val
end)

-- ───────── Auto bật tộc V3 / V4 ─────────
;(function() -- bọc hàm để không vượt giới hạn 200 biến local
    I18N.vi.hdr_race_auto, I18N.en.hdr_race_auto = "KỸ NĂNG TỘC", "RACE SKILLS"
    I18N.vi.race_auto_v3, I18N.en.race_auto_v3 = "Tự bật tộc V3", "Auto Race V3"
    I18N.vi.race_auto_v4, I18N.en.race_auto_v4 = "Tự bật tộc V4", "Auto Race V4"
    questState.Header(combatTab, "hdr_race_auto")
    makeToggle(combatTab, "race_auto_v3", getgenv().NghungConfig.AutoV3, function(v)
        getgenv().NghungConfig.AutoV3 = v
        pcall(saveConfigNow)
    end)
    makeToggle(combatTab, "race_auto_v4", getgenv().NghungConfig.AutoV4, function(v)
        getgenv().NghungConfig.AutoV4 = v
        pcall(saveConfigNow)
    end)

    task.spawn(function()
        local lastV3 = 0
        while not unloaded do
            pcall(function()
                local cfg = getgenv().NghungConfig
                local char = game:GetService("Players").LocalPlayer.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 then
                    -- V3 có hồi chiêu: thử lại mỗi 5 giây, game tự bỏ qua nếu chưa hồi
                    if cfg.AutoV3 and os.clock() - lastV3 >= 5 then
                        lastV3 = os.clock()
                        pcall(function() game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility") end)
                    end
                    -- V4: chỉ bấm khi thanh năng lượng đầy và chưa biến hình
                    if cfg.AutoV4 then
                        local energy = char:FindFirstChild("RaceEnergy")
                        local active = char:FindFirstChild("RaceTransformed")
                        if energy and energy.Value >= 1 and not (active and active.Value) then
                            task.spawn(pcall, function()
                                local lp = game:GetService("Players").LocalPlayer
                                local tool = lp.Backpack:FindFirstChild("Awakening") or char:FindFirstChild("Awakening")
                                tool.RemoteFunction:InvokeServer(true)
                            end)
                        end
                    end
                end
            end)
            task.wait(1)
        end
    end)
end)()


do
    local tab = questState.TpTab
    local function button()
        local b = Instance.new("TextButton")
        BO.listButton(b)
        b.Parent = tab
        return b
    end
    local stop, head = button(), button()
    local function refresh()
        stop.Text = T("tp_stop")
        head.Text = T("tp_pick") .. "  ›"
    end
    stop.MouseButton1Click:Connect(function()
        questState.Tp = nil
        questState.Release()
    end)
    head.MouseButton1Click:Connect(function()
        questState.Popup(head, T("tp_pick"), function()
            local origin = workspace:FindFirstChild("_WorldOrigin")
            local folder = origin and origin:FindFirstChild("Locations")
            local out, seen = {}, {}
            for _, isl in ipairs(folder and folder:GetChildren() or {}) do
                if isl:IsA("BasePart") and isl.Name ~= "Sea" then
                    local label = questState.IslandName(isl, folder)
                    if not seen[label] then
                        seen[label] = true
                        local pos = isl.Position
                        out[#out + 1] = { label, function()
                            questState.Tp = { name = label, pos = pos + Vector3.new(0, 60, 0) }
                        end }
                    end
                end
            end
            table.sort(out, function(a, b) return a[1] < b[1] end)
            return out
        end)
    end)
    onLang(refresh)
end

do
    local function button(tab, text)
        local b = Instance.new("TextButton")
        BO.listButton(b)
        b.Text = text
        b.Parent = tab
        return b
    end
    -- danh sách xổ xuống; mỗi mục là { chữ, hàm khi bấm }
    local function drop(tab, title, entries)
        local head = button(tab, "")
        questState.DropText = questState.DropText or {}
        questState.DropText[head] = function()
            local t = {}
            for _, e in ipairs(entries()) do t[#t + 1] = e[1] end
            return table.concat(t, " ")
        end
        local function name() return type(title) == "function" and title() or title end
        onLang(function() head.Text = name() .. "  ›" end)
        local function open()
            questState.Popup(head, name(), function()
                local out = entries()
                for _, e in ipairs(out) do e.keep = tab == questState.ShopTab end
                return out
            end)
        end
        head.MouseButton1Click:Connect(open)
        return open
    end
    local function sea() local n = getCurrentSea() return n end

    local hunt = questState.HuntTab
    local auto = button(hunt, "")
    local autoMark = BO.jobMark(auto)
    local function paintAuto()
        local on = questState.AutoBoss and true or false
        auto.Text = T("hunt_auto")
        autoMark(on)
    end
    onLang(paintAuto)
    questState.Binds = questState.Binds or {}
    table.insert(questState.Binds, paintAuto)
    auto.MouseButton1Click:Connect(function()
        questState.AutoBoss = not questState.AutoBoss
        paintAuto()
        if not questState.AutoBoss then questState.Release() end
    end)
    drop(hunt, function() return T("hunt_server") end, function()
        local list = {}
        for name in pairs(questState.Bosses()) do
            table.insert(list, { name, function()
                questState.BossPick, questState.Material = name, nil
            end })
        end
        table.sort(list, function(a, b) return a[1] < b[1] end)
        return list
    end)
    drop(hunt, function() return T("hunt_mats") end, function()
        local list = {}
        for _, m in ipairs(questState.Materials[sea()] or {}) do
            table.insert(list, { m[1], function()
                questState.Material, questState.BossPick = m, nil
            end })
        end
        return list
    end)
    local stopBtn = button(hunt, "")
    onLang(function() stopBtn.Text = T("hunt_stop") end)
    stopBtn.MouseButton1Click:Connect(function()
        questState.AutoBoss, questState.BossPick, questState.Material = false, nil, nil
        questState.Nearest = nil
        paintAuto()
        questState.Release()
    end)

    local function pdata(name)
        local d = player:FindFirstChild("Data")
        local v = d and d:FindFirstChild(name)
        return v and tonumber(v.Value) or nil
    end
    local function commas(n)
        local s = tostring(math.floor(n or 0))
        return (s:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
    end
    -- NPC dạy võ (tìm theo một phần tên) và tên tool khi đã sở hữu võ
    -- tên NPC dạy võ (so khớp sau khi bỏ dấu cách, gạch nối, dấu phẩy)
    local NPC_FOR = {
        BuyBlackLeg = { "darkstepteacher", "blacklegteacher" }, BuyElectro = { "madscientist" },
        BuyFishmanKarate = { "waterkung" }, BlackbeardReward = { "sabi" },
        BuySuperhuman = { "martialartsmaster" }, BuyDeathStep = { "phoeyu" },
        BuySharkmanKarate = { "sharkmanteacher", "daigrock" }, BuyElectricClaw = { "previoushero" },
        BuyDragonTalon = { "uzoth" }, BuyGodhuman = { "ancientmonk" },
        BuySanguineArt = { "shafi" },
    }
    -- đảo có thầy dạy, theo từng sea (nguồn: wiki Blox Fruits)
    questState.ISLAND = {
        [1] = { BuyBlackLeg = "Pirate Village", BuyElectro = "Skylands", BuyFishmanKarate = "Underwater City" },
        [2] = { BuyBlackLeg = "Hot and Cold", BuyElectro = "Hot and Cold", BuyFishmanKarate = "Hot and Cold",
                BlackbeardReward = "Kingdom of Rose", BuySuperhuman = "Snow Mountain",
                BuyDeathStep = "Ice Castle", BuySharkmanKarate = "Forgotten Island" },
        [3] = { BuyBlackLeg = "Castle on the Sea", BuyElectro = "Castle on the Sea",
                BuyFishmanKarate = "Castle on the Sea", BlackbeardReward = "Castle on the Sea",
                BuySuperhuman = "Castle on the Sea", BuyDeathStep = "Castle on the Sea",
                BuySharkmanKarate = "Castle on the Sea", BuyElectricClaw = "Floating Turtle",
                BuyGodhuman = "Floating Turtle", BuyDragonTalon = "Hydra Island", BuySanguineArt = "Tiki Outpost" },
    }
    function questState.T_plain(n) return (string.gsub(string.lower(n), "[^%w]", "")) end
    -- vị trí đảo lấy từ chính game
    function questState.T_islandPos(name)
        local o = workspace:FindFirstChild("_WorldOrigin")
        local f = o and o:FindFirstChild("Locations")
        for _, l in ipairs(f and f:GetChildren() or {}) do
            if l:IsA("BasePart") and questState.T_plain(l.Name) == questState.T_plain(name) then return l.Position end
        end
        return nil
    end
    function questState.T_stream(pos)
        pcall(function() player:RequestStreamAroundAsync(pos, 5) end)
    end
    -- chỉ nhận NPC nằm đúng khu (refs), không bay theo NPC trùng tên ở đảo khác
    function questState.T_findTeacher(remote, refs)
        for _, place in ipairs({ workspace, ReplicatedStorage }) do
            local folder = place:FindFirstChild("NPCs")
            for _, npc in ipairs(folder and folder:GetDescendants() or {}) do
                if npc:IsA("Model") then
                    for _, want in ipairs(NPC_FOR[remote]) do
                        if string.find(questState.T_plain(npc.Name), want, 1, true) then
                            local pos = questState.NpcPos(npc)
                            if pos then
                                if #refs == 0 then return pos, npc.Name end
                                for _, ref in ipairs(refs) do
                                    if (pos - ref).Magnitude < 2500 then return pos, npc.Name end
                                end
                            end
                        end
                    end
                end
            end
        end
        return nil
    end
    -- mua võ: gọi server, chưa được thì bay tới đúng thầy dạy rồi mua lại
    local SPOT = {
        [1] = { BuyBlackLeg = Vector3.new(-1141, 4, 3831), BuyElectro = Vector3.new(-5024, 794, -640),
                BuyFishmanKarate = Vector3.new(61122, 18, 1569) },
        [2] = { BuyBlackLeg = Vector3.new(-6064, 15, -4902), BuyElectro = Vector3.new(-6064, 15, -4902),
                BuyFishmanKarate = Vector3.new(-6064, 15, -4902), BlackbeardReward = Vector3.new(-427, 73, 1836),
                BuySuperhuman = Vector3.new(609, 401, -5372), BuyDeathStep = Vector3.new(5667, 26, -6486),
                BuySharkmanKarate = Vector3.new(-3054, 235, -10142) },
        [3] = { BuyElectricClaw = Vector3.new(-13234, 331, -7625), BuyGodhuman = Vector3.new(-13234, 331, -7625),
                BuyDragonTalon = Vector3.new(5749, 611, -276), BuySanguineArt = Vector3.new(-16547, 55, -173) },
    }
    function questState.BuyStyle(remote, ...)
        local gen = questState.CancelGen or 0
        local function cancelled() return (questState.CancelGen or 0) ~= gen end
        questState.BuyState, questState.BuyRes = nil, nil
        local args = table.pack(remote, ...)
        local commF = getCommF()
        if not commF then return nil end
        local function invoke()
            local ok, res = pcall(function() return commF:InvokeServer(table.unpack(args, 1, args.n)) end)
            questState.BuyRes = tostring(res)
            return ok and res or nil
        end
        local function owned()
            local name, bp = ({
                BuyBlackLeg = "Black Leg", BuyElectro = "Electro", BuyFishmanKarate = "Water Kung Fu",
                BlackbeardReward = "Dragon Claw", BuySuperhuman = "Superhuman", BuyDeathStep = "Death Step",
                BuySharkmanKarate = "Sharkman Karate", BuyElectricClaw = "Electric Claw",
                BuyDragonTalon = "Dragon Talon", BuyGodhuman = "Godhuman", BuySanguineArt = "Sanguine Art",
            })[remote], player:FindFirstChild("Backpack")
            local alt = ({ ["Black Leg"] = "Dark Step", Electro = "Electric", ["Dragon Claw"] = "Dragon Breath" })[name]
            for _, n in ipairs({ name or "", alt or "" }) do
                local t = (player.Character and player.Character:FindFirstChild(n)) or (bp and bp:FindFirstChild(n))
                if t then return t end
            end
            return nil
        end
        -- chờ tool xuất hiện, có là đi tiếp ngay
        local function settle(limit)
            local t = os.clock()
            while not owned() and os.clock() - t < limit do task.wait(0.05) end
        end
        local res = invoke()
        settle(0.35)
        if owned() or not NPC_FOR[remote] then return res end
        if remote == "BuyElectro" and questState.ElectricBolt then
            questState.ElectricBolt() -- Update 30: cần Lightning Bolt trước
            res = invoke()
            settle(0.35)
            if owned() then return res end
        end
        if cancelled() then questState.BuyState = "cancel" return res end
        local sea = getCurrentSea()
        local island = questState.ISLAND[sea] and questState.ISLAND[sea][remote]
        local spots = {}
        local fixed = SPOT[sea] and SPOT[sea][remote]
        if not island and not fixed then
            questState.BuyState = "othersea"
            return res
        end
        if not fixed and sea == 3 and island == "Castle on the Sea" then fixed = Vector3.new(-5085, 316, -3156) end
        if fixed then spots[#spots + 1] = fixed end
        local center = island and questState.T_islandPos(island)
        if center then spots[#spots + 1] = center end
        local pos, npcName = questState.T_findTeacher(remote, spots)
        local label = remote == "BlackbeardReward" and "Dragon Claw"
            or (remote:gsub("^Buy", ""):gsub("(%l)(%u)", "%1 %2"))
        local where = island or "?"
        notifyBanner("Auto võ", L("Đang bay tới thầy " .. label .. " (" .. where .. ")",
            "Flying to the " .. label .. " teacher (" .. where .. ")"), Accent, 6)
        for _, spot in ipairs(spots) do
            if pos then break end
            questState.T_stream(spot)
            if cancelled() then questState.BuyState = "cancel" return res end
            if not questState.GoTo(spot, island or remote) then
                questState.BuyState = cancelled() and "cancel" or "notreached"
                return res
            end
            for _ = 1, 30 do -- chờ NPC tải, thấy là đi ngay
                pos, npcName = questState.T_findTeacher(remote, spots)
                if pos or cancelled() then break end
                task.wait(0.2)
            end
        end
        questState.TeacherIsland = island
        if cancelled() then questState.BuyState = "cancel" return res end
        if not pos then
            questState.BuyState = "notfound"
        elseif questState.GoTo(pos, npcName) and not cancelled() then
            task.wait(0.25)
            res = invoke()
            settle(0.8)
            questState.BuyState = "refused"
        else
            questState.BuyState = cancelled() and "cancel" or "notreached"
        end
        return res
    end
    -- lý do mua võ thất bại, tính theo đúng võ đang mua
    function questState.BuyFail(style, beli, frag, need)
        local d = player:FindFirstChild("Data")
        local function have(n) local v = d and d:FindFirstChild(n) return v and tonumber(v.Value) end
        local miss = {}
        local b, f = have("Beli"), have("Fragments")
        if b and (beli or 0) > b then miss[#miss + 1] = L("Thiếu Beli: ", "Beli: ") .. math.floor(b) .. "/" .. beli end
        if f and (frag or 0) > f then miss[#miss + 1] = L("Thiếu Fragment: ", "Fragments: ") .. math.floor(f) .. "/" .. frag end
        if #miss > 0 then return style .. "\n" .. table.concat(miss, "\n") end
        local state, text = questState.BuyState, nil
        if state == "othersea" then
            text = L("Chưa mua được " .. style .. " từ sea này (mã trả về: " .. tostring(questState.BuyRes) .. "). Thầy dạy ở sea khác",
                "Couldn't buy " .. style .. " from this sea (reply: " .. tostring(questState.BuyRes) .. "). Its teacher is in another sea")
        elseif state == "cancel" then
            return L("Đã huỷ mua " .. style, "Cancelled buying " .. style)
        elseif state == "notfound" then
            local where = tostring(questState.TeacherIsland or "?")
            text = L("Chưa mua được " .. style .. ": đã tới " .. where .. " nhưng không thấy thầy dạy",
                "Couldn't buy " .. style .. ": teacher not found at " .. where)
        elseif state == "notreached" then
            text = L("Chưa mua được " .. style .. ": chưa bay tới được thầy dạy",
                "Couldn't buy " .. style .. ": could not reach its teacher")
        else
            text = L("Chưa mua được " .. style .. ": máy chủ không bán (mã trả về: ",
                "Couldn't buy " .. style .. ": server did not sell it (reply: ") .. tostring(questState.BuyRes) .. ")"
        end
        for _, st in ipairs(questState.Styles or {}) do
            if st.name == style then
                for _, n in ipairs(st.need) do
                    local have = questState.Book and questState.Book[n[1]]
                    text = text .. "\n" .. n[1] .. ": " .. (have and tostring(have) or "?") .. "/" .. n[3] .. L(" thông thạo", " mastery")
                end
            end
        end
        if need and need ~= "" then text = text .. "\n" .. L("Võ này cần: ", "This style needs: ") .. need end
        return text
    end
    local OWN_TOOL = {
        BuyBlackLeg = "Black Leg", BuyElectro = "Electro", BuyFishmanKarate = "Water Kung Fu",
        BlackbeardReward = "Dragon Claw", BuySuperhuman = "Superhuman", BuyDeathStep = "Death Step",
        BuySharkmanKarate = "Sharkman Karate", BuyElectricClaw = "Electric Claw",
        BuyDragonTalon = "Dragon Talon", BuyGodhuman = "Godhuman", BuySanguineArt = "Sanguine Art",
    }
    local function hasTool(name)
        local bp = player:FindFirstChild("Backpack")
        return name ~= nil and ((player.Character and player.Character:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))) ~= nil
    end
    -- mỗi mục: item(chữ, Beli cần, Fragment cần, ...tham số gửi server)
    -- bấm lần 1 để xác nhận (6 giây), bấm lần 2 mới mua; thiếu tiền thì báo ngay, không gọi server
    local function item(label, beli, frag, ...)
        local args, armedAt = table.pack(...), 0
        return { label, function(b, now) -- now = mua ngay, không hỏi lại
            local haveB, haveF = pdata("Beli"), pdata("Fragments")
            local miss = {}
            if haveB and (beli or 0) > haveB then
                table.insert(miss, "Beli " .. commas(haveB) .. "/" .. commas(beli))
            end
            if haveF and (frag or 0) > haveF then
                table.insert(miss, "Fragment " .. commas(haveF) .. "/" .. commas(frag))
            end
            if #miss > 0 then
                armedAt = 0
                b.Text = L("Thiếu ", "Missing ") .. table.concat(miss, " · ")
                notifyBanner(L("Cửa hàng", "Shop"), label .. ": " .. L("thiếu ", "missing ") .. table.concat(miss, ", "), Color3.fromRGB(255, 112, 125), 4)
                task.delay(3, function() if b.Parent then b.Text = label end end)
                return
            end
            if not now and os.clock() - armedAt > 6 then
                local stamp = os.clock()
                armedAt = stamp
                b.Text = L("Bấm lần nữa để mua: ", "Tap again to buy: ") .. label
                task.delay(6, function()
                    if b.Parent and armedAt == stamp then armedAt = 0 b.Text = label end
                end)
                return
            end
            armedAt = 0
            local commF = getCommF()
            if not commF then b.Text = label return end
            local remote = args[1]
            local owned = OWN_TOOL[remote]
            if hasTool(owned) then
                b.Text = label
                notifyBanner(L("Cửa hàng", "Shop"), L("Bạn đã có " .. owned .. " rồi", "You already own " .. owned), Color3.fromRGB(255, 112, 125), 4)
                return
            end
            local function invoke()
                return pcall(function() return commF:InvokeServer(table.unpack(args, 1, args.n)) end)
            end
            local ok, res
            if NPC_FOR[remote] then
                ok, res = true, questState.BuyStyle(table.unpack(args, 1, args.n))
            else
                ok, res = invoke()
            end
            task.wait(0.8)
            local msg
            if hasTool(owned) then
                msg = L("Đã mua thành công!", "Purchased successfully!")
            elseif not ok then
                msg = L("Lỗi gọi server", "Server call failed")
            elseif res == nil or res == 0 or res == false then
                msg = NPC_FOR[remote] and questState.BuyFail(owned or label, beli, frag)
                    or L("Máy chủ từ chối bán món này", "The server refused to sell this item")
            else
                msg = L("Máy chủ: ", "Server: ") .. tostring(res)
            end
            b.Text = label
            if not hasTool(owned) and (not ok or res == nil or res == 0 or res == false) then
                notifyBanner(L("Cửa hàng", "Shop"), msg, Color3.fromRGB(255, 112, 125), 6)
            end
        end }
    end

    -- Cửa hàng: hiện đủ mọi món ở mọi sea, máy chủ quyết định có bán hay không
    local shop = questState.ShopTab
    ;(function()
        local GOLD = Color3.fromRGB(214, 176, 82)
        local function title(vi, en)
            local _, lbl = BO.section(shop, "")
            onLang(function() lbl.Text = L(vi, en) end)
        end
        local function rowLabel(row, text, rightSpace)
            local lbl = BO.label(row, text, 12, Enum.Font.GothamBold, TextMain)
            lbl.Position = UDim2.new(0, 12, 0, 0)
            lbl.Size = UDim2.new(1, -rightSpace, 1, 0)
            lbl.TextTruncate = Enum.TextTruncate.AtEnd
            return lbl
        end
        -- hàng có nút vàng "Click"; fn nhận nhãn bên trái để đổi chữ báo trạng thái
        local function clickRow(text, fn)
            local row = BO.row(shop, 38, false)
            local lbl = rowLabel(row, text, 104)
            local b = Instance.new("TextButton")
            b.AnchorPoint = Vector2.new(1, 0.5)
            b.Position = UDim2.new(1, -7, 0.5, 0)
            b.Size = UDim2.new(0, 80, 0, 26)
            b.BackgroundColor3 = GOLD
            b.BorderSizePixel = 0
            b.Text = "Click"
            b.TextColor3 = Color3.fromRGB(24, 20, 8)
            b.Font = Enum.Font.GothamBold
            b.TextSize = 11
            b.Parent = row
            BO.corner(b, 8)
            b.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            local shine = Instance.new("UIGradient")
            shine.Color = ColorSequence.new(Color3.fromRGB(230, 196, 104), Color3.fromRGB(178, 140, 60))
            shine.Rotation = 90
            shine.Parent = b
            local busy = false
            b.MouseButton1Click:Connect(function()
                if busy then return end
                busy = true
                local ok, err = pcall(fn, lbl)
                busy = false
                if not ok then notifyBanner(L("Cửa hàng", "Shop"), tostring(err), Accent, 5) end
            end)
            return lbl
        end
        local function buyRow(it) clickRow(it[1], it[2]) end
        -- hàng ô tick: tick = mua ngay, xong thì tự bỏ tick
        local function tickRow(it)
            local row = BO.row(shop, 38, true)
            local lbl = rowLabel(row, it[1], 48)
            local paint = BO.checkBox(row, -10)
            local busy = false
            row.MouseButton1Click:Connect(function()
                if busy then return end
                busy = true
                paint(true)
                local ok, err = pcall(it[2], lbl, true)
                paint(false)
                busy = false
                if not ok then notifyBanner(L("Cửa hàng", "Shop"), tostring(err), Accent, 5) end
            end)
        end
        -- lệnh đơn giản (không kiểm tra tiền): bấm 2 lần mới chạy
        local function commandRow(text, ...)
            local args, armedAt = table.pack(...), 0
            clickRow(text, function(lbl)
                if os.clock() - armedAt > 5 then
                    armedAt = os.clock()
                    lbl.Text = L("Bấm lần nữa: ", "Tap again: ") .. text
                    task.delay(5, function()
                        if lbl.Parent and os.clock() - armedAt >= 5 then lbl.Text = text end
                    end)
                    return
                end
                armedAt = 0
                lbl.Text = text
                local commF = getCommF()
                if not commF then return end
                local ok, res = pcall(function() return commF:InvokeServer(table.unpack(args, 1, args.n)) end)
                notifyBanner(L("Cửa hàng", "Shop"), text .. ": " .. (ok and L("máy chủ trả về ", "server replied ") .. tostring(res)
                    or L("lỗi gọi server", "server call failed")), Accent, 5)
            end)
        end

        title("Misc Shop", "Misc Shop")
        clickRow("Redeem Code", function() questState.RedeemAll() end)
        commandRow("Teleport Old World", "TravelMain")
        commandRow("Teleport New World", "TravelDressrosa")
        commandRow("Teleport Third Sea", "TravelZou")
        buyRow(item("Buy Dual Flintlock", 0, 0, "BuyItem", "Dual Flintlock"))
        buyRow(item("Buy Cannon", 0, 0, "BuyItem", "Cannon"))
        commandRow("Reroll Race", "BlackbeardReward", "Reroll", "2")
        commandRow("Reset Stats", "BlackbeardReward", "Refund", "2")
        commandRow("Buy Race Cyborg", "CyborgTrainer", "Buy")
        commandRow("Buy Race Ghoul", "Ectoplasm", "Change", 4)

        title("Fighting Shop", "Fighting Shop")
        tickRow(item("Black Leg", 150000, 0, "BuyBlackLeg"))
        tickRow(item("Electro", 500000, 0, "BuyElectro"))
        tickRow(item("Fishman Karate", 750000, 0, "BuyFishmanKarate"))
        tickRow(item("Dragon Breath", 0, 1500, "BlackbeardReward", "DragonClaw", "2"))
        tickRow(item("Superhuman", 3000000, 0, "BuySuperhuman"))
        tickRow(item("Death Step", 2500000, 5000, "BuyDeathStep"))
        tickRow(item("Sharkman Karate", 2500000, 5000, "BuySharkmanKarate"))
        tickRow(item("Electric Claw", 3000000, 5000, "BuyElectricClaw"))
        tickRow(item("Dragon Talon", 3000000, 5000, "BuyDragonTalon"))
        tickRow(item("God Human", 5000000, 5000, "BuyGodhuman"))
        tickRow(item("Sanguine Art", 5000000, 5000, "BuySanguineArt"))

        title("Abilities Shop", "Abilities Shop")
        buyRow(item("Skyjump [ $10,000 Beli ]", 10000, 0, "BuyHaki", "Geppo"))
        buyRow(item("Buso Haki [ $25,000 Beli ]", 25000, 0, "BuyHaki", "Buso"))
        buyRow(item("Observation Haki [ $750,000 Beli ]", 750000, 0, "KenTalk", "Buy"))
        buyRow(item("Soru [ $100,000 Beli ]", 100000, 0, "BuyHaki", "Soru"))

        title("Kiếm và phụ kiện", "Swords and Accessories")
    end)()
    drop(shop, function() return L("Kiếm", "Swords") end, function()
        local list = {}
        for _, v in ipairs({ { "Cutlass", 1000 }, { "Katana", 1000 }, { "Dual Katana", 12000 }, { "Iron Mace", 25000 },
            { "Triple Katana", 60000 }, { "Pipe", 100000 }, { "Dual-Headed Blade", 400000 }, { "Soul Cane", 750000 }, { "Bisento", 1200000 } }) do
            table.insert(list, item(v[1] .. " — $" .. commas(v[2]), v[2], 0, "BuyItem", v[1]))
        end
        return list
    end)
    drop(shop, function() return L("Phụ kiện", "Accessories") end, function()
        return {
            item("Black Cape — $50,000", 50000, 0, "BuyItem", "Black Cape"),
            item("Swordsman Hat — $150,000", 150000, 0, "BuyItem", "Swordsman Hat"),
            item("Tomoe Ring — $500,000", 500000, 0, "BuyItem", "Tomoe Ring"),
        }
    end)
    questState.OpenFruitShop = drop(shop, function() return L("Cửa hàng trái", "Fruit Shop") end, function()
        local list = {}
        local commF = getCommF()
        local ok, fruits = pcall(function() return commF:InvokeServer("GetFruits") end)
        local onSale = {}
        for _, f in ipairs(ok and type(fruits) == "table" and fruits or {}) do
            if f.OnSale then table.insert(onSale, f) end
        end
        table.sort(onSale, function(x, y) return (tonumber(x.Price) or 0) < (tonumber(y.Price) or 0) end)
        for _, f in ipairs(onSale) do
            table.insert(list, item(f.Name .. " — $" .. commas(f.Price or 0), tonumber(f.Price) or 0, 0, "PurchaseRawFruit", f.Name))
        end
        return list
    end)
end

do
    local function btn(tab, text, fn)
        local b = Instance.new("TextButton")
        BO.listButton(b)
        b.Text = text
        b.Parent = tab
        if fn then b.MouseButton1Click:Connect(function() fn(b) end) end
        return b
    end
    local function call(...)
        local commF, args = getCommF(), table.pack(...)
        if not commF then return nil end
        local ok, res = pcall(function() return commF:InvokeServer(table.unpack(args, 1, args.n)) end)
        if ok then return res end
        return nil
    end
    local function data(name)
        local d = player:FindFirstChild("Data")
        local v = d and d:FindFirstChild(name)
        return v and tonumber(v.Value) or 0
    end
    local function myRoot()
        local c = player.Character
        return c and c:FindFirstChild("HumanoidRootPart")
    end
    local ALIAS = {
        ["Black Leg"] = "Dark Step", ["Dark Step"] = "Black Leg", Electro = "Electric", Electric = "Electro",
        ["Dragon Claw"] = "Dragon Breath", ["Dragon Breath"] = "Dragon Claw",
    }
    local function findTool(name)
        local bp = player:FindFirstChild("Backpack")
        for _, n in ipairs({ name, ALIAS[name] }) do
            local t = (player.Character and player.Character:FindFirstChild(n)) or (bp and bp:FindFirstChild(n))
            if t then return t end
        end
        return nil
    end
    local function mapPart(...)
        local node = workspace:FindFirstChild("Map")
        for _, n in ipairs({ ... }) do node = node and node:FindFirstChild(n) end
        return node
    end
    -- bay tới một điểm và chờ tới nơi (dùng chung đường bay với Teleport)
    local go = questState.GoTo
    local function touch(part)
        local r = myRoot()
        if part and r and go(part.Position, part.Name) then
            r = myRoot()
            if firetouchinterest then
                pcall(firetouchinterest, r, part, 0)
                pcall(firetouchinterest, r, part, 1)
            end
            r.CFrame = part.CFrame
            task.wait(0.2)
        end
    end

    local jobs = {}
    local status = {}
    local function job(tab, key, titleSrc, step, seas)
        if seas and not seas[(getCurrentSea())] then return end -- chỉ hiện job dùng được ở sea này
        local function title() return type(titleSrc) == "function" and titleSrc() or titleSrc end
        local b = btn(tab, "")
        local mark = BO.jobMark(b)
        local function paint()
            local on = jobs[key] and true or false
            b.Text = title()
            mark(on)
        end
        onLang(paint)
        local function set(on)
            jobs[key] = on or nil
            paint()
            if not on and questState.MasteryKey == key then questState.Mastery, questState.MasteryKey = nil, nil end
            if not on and questState.JobChest then
                questState.JobChest = false
                getgenv().NghungConfig.AutoChest = false
            end
            if not on and questState.JobFarm then -- job tự bật Auto Farm thì tự tắt khi job dừng
                questState.JobFarm = false
                getgenv().NghungConfig.AutoFarm = false
                if questState.FarmSet then questState.FarmSet(false) end
            end
        end
        questState.Stoppers = questState.Stoppers or {}
        table.insert(questState.Stoppers, function() if jobs[key] then set(false) end end)
        b.MouseButton1Click:Connect(function()
            set(not jobs[key])
            if not jobs[key] then
                questState.CancelGen = (questState.CancelGen or 0) + 1
                questState.BossPick, questState.Material, questState.Tp = nil, nil, nil
                holdPosition()
                return
            end
            task.spawn(function()
                while jobs[key] and not unloaded do
                    local ok, done = pcall(step)
                    if not jobs[key] then break end -- đã tắt trong lúc đang chạy
                    if questState.JobFarm then
                        questState.FarmStopper = function()
                            questState.CancelGen = (questState.CancelGen or 0) + 1
                            set(false)
                        end
                    end
                    if not ok then
                        notifyBanner(title(), tostring(done), Color3.fromRGB(255, 112, 125), 5)
                        set(false)
                    elseif done then
                        if type(done) == "string" then notifyBanner(title(), done, Color3.fromRGB(255, 112, 125), 8) end -- chuỗi trả về = lý do dừng
                        set(false)
                        questState.BossPick, questState.Material = nil, nil
                    end
                    task.wait(0.4)
                end
            end)
        end)
    end
    local function say(key, text)
        if status[key] ~= text then
            status[key] = text
            notifyBanner(key, text, Accent, 5)
        end
    end
    -- đánh boss theo tên, chưa hồi sinh thì báo chờ
    local function fightBoss(name)
        questState.Material, questState.BossPick = nil, name
        if questState.Bosses()[name] then return true end
        say("Boss", L("Đang chờ " .. name .. " hồi sinh", "Waiting for " .. name .. " to respawn"))
        return false
    end


    do
        local nb, nbMark
        local function paintNb()
            local on = questState.Nearest ~= nil
            nb.Text = T("hunt_nearest")
            nbMark(on)
        end
        nb = btn(questState.HuntTab, "", function()
            local r = myRoot()
            questState.Nearest = (not questState.Nearest and r) and r.Position or nil
            paintNb()
            if not questState.Nearest then holdPosition() end
        end)
        nbMark = BO.jobMark(nb)
        onLang(paintNb)
        questState.Binds = questState.Binds or {}
        table.insert(questState.Binds, paintNb)
    end

    local tab = questState.ItemTab
    I18N.vi.hdr_it_buy, I18N.en.hdr_it_buy = "MUA VÀ VŨ KHÍ", "SHOPPING AND WEAPONS"
    I18N.vi.hdr_it_sea, I18N.en.hdr_it_sea = "QUA SEA", "SEA UNLOCK"
    I18N.vi.hdr_it_sword, I18N.en.hdr_it_sword = "KIẾM", "SWORDS"
    I18N.vi.hdr_it_mastery, I18N.en.hdr_it_mastery = "THÔNG THẠO", "MASTERY"
    I18N.vi.hdr_it_style, I18N.en.hdr_it_style = "VÕ", "FIGHTING STYLES"
    questState.Header(tab, "hdr_it_buy")

    job(tab, "buy", function() return L("Tự mua Haki / Võ", "Auto Buy Haki / Melee") end, function()
        local beli = data("Beli")
        for _, v in ipairs({ { 10000, "BuyHaki", "Geppo" }, { 25000, "BuyHaki", "Buso" }, { 100000, "BuyHaki", "Soru" },
            { 150000, "BuyBlackLeg" }, { 500000, "BuyElectro" }, { 750000, "BuyFishmanKarate" } }) do
            local key = v[2] .. (v[3] or "")
            if not status[key] and beli >= v[1] then
                local res = v[3] and call(table.unpack(v, 2)) or questState.BuyStyle(v[2])
                status[key] = true
                notifyBanner(L("Tự mua", "Auto Buy"), key .. ": " .. tostring(res), Accent, 3)
                return false
            end
        end
        return false
    end, { [1] = true })

    job(tab, "pole", function() return L("Tự lấy Pole (Dạng 1)", "Auto Pole (1st Form)") end, function()
        if findTool("Pole (1st Form)") then return true end
        fightBoss("Thunder God")
        return false
    end, { [1] = true })

    job(tab, "saber", function() return L("Tự lấy Saber", "Auto Saber") end, function()
        if findTool("Saber") then return true end
        if data("Level") < 200 then return L("Cần cấp 200", "Need level 200") end
        local q = call("ProQuestProgress")
        if type(q) ~= "table" then return L("Game không trả tiến độ Saber", "The game did not return Saber progress") end
        if q.KilledShanks then return L("Đã hạ Saber Expert", "Saber Expert is already defeated") end
        local function humanoid()
            return player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        end
        local function hold(name)
            local t, h = findTool(name), humanoid()
            if t and h then h:EquipTool(t) task.wait(0.3) end
            return t
        end
        local function at(pos, label)
            questState.BossPick = nil
            say("Saber", label)
            return go(pos, label)
        end

        -- 1) 5 nút ở Jungle
        for i = 1, 5 do
            if q.Plates and not q.Plates[i] then
                local plate = mapPart("Jungle", "QuestPlates", "Plate" .. i, "Button")
                if not plate then
                    if not at(Vector3.new(-1598, 37, 153), L("B1: tới Jungle", "Step 1: go to the Jungle")) then return false end
                    task.wait(0.7)
                    plate = mapPart("Jungle", "QuestPlates", "Plate" .. i, "Button")
                    if not plate then return L("Đã tới Jungle nhưng không thấy nút " .. i, "Reached the Jungle but could not find button " .. i) end
                end
                say("Saber", L("B1: bấm nút " .. i .. "/5", "Step 1: press button " .. i .. "/5"))
                touch(plate)
                return false
            end
        end

        if not q.UsedTorch then -- 2) đuốc -> đốt rèm ở Desert
            if not findTool("Torch") then
                if not at(Vector3.new(-1610, 12, 164), L("B2: lấy đuốc", "Step 2: get the torch")) then return false end
                call("ProQuestProgress", "GetTorch")
                task.wait(0.3)
            end
            hold("Torch")
            if at(Vector3.new(1114, 5, 4350), L("B2: đốt rèm ở Desert", "Step 2: burn the curtain in the Desert")) then
                call("ProQuestProgress", "DestroyTorch")
            end
        elseif not q.UsedCup then -- 3) cốc -> hứng nước -> đưa Sick Man
            if not findTool("Cup") then
                if not at(Vector3.new(1114, 5, 4350), L("B3: lấy cốc", "Step 3: get the cup")) then return false end
                call("ProQuestProgress", "GetCup")
                task.wait(0.3)
            end
            local cup = hold("Cup")
            if cup and at(Vector3.new(1395, 37, -1322), L("B3: hứng nước, đưa Sick Man", "Step 3: fill the cup and bring it to the Sick Man")) then
                call("ProQuestProgress", "FillCup", cup)
                task.wait(0.3)
                call("ProQuestProgress", "SickMan")
            end
        elseif not q.TalkedSon then -- 4) Rich Man
            if at(Vector3.new(-910, 14, 4078), L("B4: nói chuyện Rich Man", "Step 4: talk to the Rich Man")) then
                call("ProQuestProgress", "RichSon")
            end
        elseif not q.KilledMob then -- 5) Mob Leader
            say("Saber", L("B5: hạ Mob Leader", "Step 5: defeat Mob Leader"))
            if not questState.Bosses()["Mob Leader"] then
                if go(Vector3.new(-2848, 7, 5342), "Mob Leader") then task.wait(0.7) end
            end
            fightBoss("Mob Leader")
        elseif not q.UsedRelic then -- 6) lấy Relic -> mở cửa ở Jungle
            if not findTool("Relic") then
                if not at(Vector3.new(-910, 14, 4078), L("B6: nhận Relic", "Step 6: get the Relic")) then return false end
                call("ProQuestProgress", "RichSon")
                task.wait(0.3)
            end
            hold("Relic")
            if at(Vector3.new(-1405, 30, 4), L("B6: đặt Relic mở cửa", "Step 6: place the Relic to open the door")) then
                call("ProQuestProgress", "PlaceRelic")
            end
        else -- 7) Saber Expert
            say("Saber", L("B7: hạ Saber Expert", "Step 7: defeat Saber Expert"))
            if not questState.Bosses()["Saber Expert"] then
                if go(Vector3.new(-1461, 30, -51), "Saber Expert") then task.wait(0.7) end
            end
            fightBoss("Saber Expert")
        end
        return false
    end, { [1] = true })

    if getCurrentSea() < 3 then questState.Header(tab, "hdr_it_sea") end
    job(tab, "sea2", function() return L("Tự qua Sea 2", "Auto Second Sea") end, function()
        if getCurrentSea() ~= 1 then return L("Bạn đã qua Sea 1", "You are already past Sea 1") end
        if data("Level") < 700 then -- chưa đủ cấp: tự cày, đủ 700 mới làm nhiệm vụ
            if not getgenv().NghungConfig.AutoFarm then
                questState.JobFarm = true
                getgenv().NghungConfig.AutoFarm = true
                if questState.FarmSet then questState.FarmSet(true) end
            end
            return false
        end
        -- đủ cấp: tắt cày và nhiệm vụ ẩn để không tranh nhau bay
        if getgenv().NghungConfig.AutoFarm then
            questState.JobFarm = false
            getgenv().NghungConfig.AutoFarm = false
            if questState.FarmSet then questState.FarmSet(false) end
            questState.Release()
        end
        if questState.Hidden and questState.Hidden.Chain then questState.Hidden.SetFlags(false) end

        local function npc(name, fallback, label)
            local pos = questState.FindNpc({ name }) or fallback
            return pos and go(pos, label)
        end
        local door = mapPart("Ice", "Door")
        if not door then -- đảo tuyết chưa tải: bay tới rồi tìm lại
            if not go(Vector3.new(1389, 87, -1298), "Frozen Village") then return false end
            task.wait(2)
            door = mapPart("Ice", "Door")
        end
        if door and door.CanCollide then
            questState.BossPick = nil
            local key = findTool("Key")
            if not key then -- 1) lấy chìa ở Military Detective
                npc("detective", nil, "Military Detective")
                call("DressrosaQuestProgress", "Detective")
                task.wait(1)
                key = findTool("Key")
            end
            local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
            if key and hum then -- 2) mở cửa băng
                if key.Parent ~= player.Character then hum:EquipTool(key) end
                touch(door)
            end
        elseif questState.Bosses()["Ice Admiral"] then -- 3) hạ Ice Admiral
            fightBoss("Ice Admiral")
        else -- 4) báo Experienced Captain rồi qua Sea 2
            questState.BossPick = nil
            npc("experienced captain", nil, "Experienced Captain")
            call("DressrosaQuestProgress", "Dressrosa")
            call("TravelDressrosa")
            say("Sea 2", L("Đang chờ Ice Admiral hoặc cửa mở", "Waiting for Ice Admiral or the door to open"))
        end
        return false
    end, { [1] = true })

    job(tab, "sea3", function() return L("Tự qua Sea 3", "Auto Third Sea") end, function()
        if getCurrentSea() ~= 2 then return L("Chỉ dùng ở Sea 2", "Only works in Sea 2") end
        if data("Level") < 1500 then return L("Cần cấp 1500", "Need level 1500") end
        call("TravelZou")
        task.wait(3)
        call("ZQuestProgress", "Begin")
        if questState.Bosses()["rip_indra"] then
            fightBoss("rip_indra")
        else
            say("Sea 3", L("Cần làm tay: Bartilo, Colosseum, đưa trái 1M cho Trevor, hạ Don Swan", "Do these by hand: Bartilo, Colosseum, give Trevor a 1M fruit, defeat Don Swan"))
        end
        return false
    end, { [2] = true })

    -- ───────── Raid (Sea 2, Sea 3) ─────────
    if questState.RaidTab then
        local tab = questState.RaidTab
        local CHIPS = { "Flame", "Ice", "Quake", "Light", "Dark", "Spider", "Magma", "Buddha", "Sand", "Phoenix", "Dough" }
        local cfg = getgenv().NghungConfig
        cfg.RaidChip = cfg.RaidChip or "Flame"

        local head, info
        local note = ""
        local function paintHead()
            head.Text = L("Chip muốn mua: ", "Chip to buy: ") .. cfg.RaidChip .. "  ›"
        end
        local function show(vi, en)
            note = L(vi, en)
            info.Text = L("Trạng thái: ", "Status: ") .. note
        end
        head = btn(tab, "", function()
            questState.Popup(head, L("Chọn chip", "Pick a chip"), function()
                local out = {}
                for _, name in ipairs(CHIPS) do
                    out[#out + 1] = { name, function()
                        cfg.RaidChip = name
                        paintHead()
                    end, chosen = cfg.RaidChip == name }
                end
                return out
            end)
        end)

        local lastInRaid = 0
        local payHead
        local pay = nil -- nil = trả bằng Beli; hoặc { name, stored }
        local function paintPay()
            payHead.Text = L("Trả chip bằng: ", "Pay with: ") .. (pay and pay.name or "Beli") .. "  ›"
        end
        payHead = btn(tab, "", function()
            questState.Popup(payHead, L("Trả chip bằng", "Pay with"), function()
                local out = { { "Beli (100.000)", function() pay = nil paintPay() end, chosen = pay == nil } }
                local function add(name, label, stored)
                    out[#out + 1] = { label, function()
                        pay = { name = name, stored = stored }
                        paintPay()
                    end, chosen = pay ~= nil and pay.name == name }
                end
                for _, box in ipairs({ player.Character, player:FindFirstChild("Backpack") }) do
                    for _, t in ipairs(box and box:GetChildren() or {}) do
                        if t:IsA("Tool") and string.find(t.Name, "Fruit", 1, true) then
                            add(t.Name, t.Name .. L(" (đang cầm)", " (held)"), false)
                        end
                    end
                end
                for _, it in ipairs(call("getInventory") or {}) do
                    if it.Type == "Blox Fruit" then
                        add(it.Name, it.Name .. L(" (trong kho)", " (stored)"), true)
                    end
                end
                return out
            end)
        end)
        onLang(paintPay)

        local function raidNow()
            local gui = player:FindFirstChild("PlayerGui")
            local main = gui and gui:FindFirstChild("Main")
            local timer = main and main:FindFirstChild("Timer")
            if timer and timer.Visible then return true end
            local top = main and main:FindFirstChild("TopHUDList")
            local raid = top and top:FindFirstChild("RaidTimer")
            if raid and raid.Visible then return true end
            -- không thấy đồng hồ: đang đứng cạnh một đảo raid thì vẫn tính là trong raid
            local r = myRoot()
            local origin = workspace:FindFirstChild("_WorldOrigin")
            local folder = origin and origin:FindFirstChild("Locations")
            if not r then return false end
            local button = mapPart(getCurrentSea() == 2 and "CircleIsland" or "Boat Castle", "RaidSummon2", "Button", "Main")
            if button and (button.Position - r.Position).Magnitude < 600 then return false end
            for _, o in ipairs(folder and folder:GetChildren() or {}) do
                if string.match(o.Name, "^Island [1-5]$") and o:IsA("BasePart")
                    and (o.Position - r.Position).Magnitude < 2500 then
                    return true
                end
            end
            return false
        end
        local function inRaid()
            if raidNow() then
                lastInRaid = os.clock()
                return true
            end
            return os.clock() - lastInRaid < 3
        end
        -- đang bay tới phòng raid mà bị kéo vào raid thì dừng bay ngay, không bay ra ngoài
        local function flyUnlessRaid(pos, name)
            if inRaid() then return end
            local done = false
            task.spawn(function()
                while not done do
                    if raidNow() then
                        questState.Tp = nil
                        break
                    end
                    task.wait(0.1)
                end
            end)
            go(pos, name)
            done = true
        end
        local current -- đảo đang đánh (1..5), chỉ tăng trong một lượt raid
        -- vị trí 5 đảo của đúng phòng raid mình đang đứng
        local function islandSpots(ref)
            local origin = workspace:FindFirstChild("_WorldOrigin")
            local folder = origin and origin:FindFirstChild("Locations")
            local spots, dist = {}, {}
            for _, o in ipairs(folder and folder:GetChildren() or {}) do
                local n = tonumber(string.match(o.Name, "^Island (%d)$"))
                if n and o:IsA("BasePart") then
                    local d = (o.Position - ref).Magnitude
                    if d < 4500 and d < (dist[n] or math.huge) then spots[n], dist[n] = o.Position, d end
                end
            end
            return spots
        end
        local function nearestSpot(spots, pos)
            local best, dist = nil, math.huge
            for n, p in pairs(spots) do
                local d = (p - pos).Magnitude
                if d < dist then best, dist = n, d end
            end
            return best, dist
        end
        local function isCasting(boss)
            local hum = boss:FindFirstChildOfClass("Humanoid")
            local animator = hum and hum:FindFirstChildOfClass("Animator")
            for _, track in ipairs(animator and animator:GetPlayingAnimationTracks() or {}) do
                if string.sub(track.Priority.Name, 1, 6) == "Action" then return true end
            end
            return false
        end
        local function fight(active)
            local start = myRoot()
            if not start then return end
            local anchor = start.Position
            local seen, since, lastMob = false, os.clock(), os.clock()
            local dodgeUntil, dodgeFrom, rest, lastHealth = 0, nil, 0, nil
            local healing = false -- máu dưới 30% thì lên cao, trên 65% mới xuống đánh lại
            while active() and inRaid() and not unloaded do
                local me = myRoot()
                local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                if not me or not hum or hum.Health <= 0 then break end
                local spots = islandSpots(anchor)
                current = current or nearestSpot(spots, me.Position) or 1
                if spots[current] then anchor = spots[current] end

                -- quái ở đảo hiện tại hoặc đảo phía trước, bỏ qua đảo cũ
                local mobs, ahead = {}, current
                local folder = workspace:FindFirstChild("Enemies")
                for _, m in ipairs(folder and folder:GetChildren() or {}) do
                    local part, h = m:FindFirstChild("HumanoidRootPart"), m:FindFirstChildOfClass("Humanoid")
                    if part and h and h.Health > 0 and not questState.IsBad(m) then
                        local n, d = nearestSpot(spots, part.Position)
                        if n and n >= current and d < 1500 then
                            mobs[#mobs + 1] = { m = m, part = part, hum = h, n = n }
                        end
                    end
                end
                local target, best, boss = nil, math.huge, nil
                if #mobs > 0 then
                    ahead = math.huge
                    for _, e in ipairs(mobs) do ahead = math.min(ahead, e.n) end
                    if ahead > current then current, since = ahead, os.clock() end
                    for _, e in ipairs(mobs) do
                        if e.n == current then
                            local d = (e.part.Position - me.Position).Magnitude
                            if d < best then target, best = e, d end
                            if string.find(e.m.Name, "Boss", 1, true)
                                or (current == 5 and (not boss or e.hum.MaxHealth > boss.hum.MaxHealth)) then
                                boss = e
                            end
                        end
                    end
                end

                local ratio = hum.Health / math.max(hum.MaxHealth, 1)
                if ratio < 0.3 then healing = true elseif ratio > 0.65 then healing = false end

                if healing and spots[current] then
                    lastMob = os.clock()
                    questState.Tp = { name = "Rest", pos = spots[current] + Vector3.new(0, 200, 0), hq = true, noPortal = true }
                    show("Máu yếu, đang hồi máu trên cao", "Low health, healing above the island")
                elseif target then
                    seen, lastMob = true, os.clock()
                    local now = os.clock()
                    local hurt = lastHealth and (lastHealth - hum.Health) > hum.MaxHealth * 0.1
                    if boss and now > rest and hurt then
                        dodgeFrom = dodgeFrom or now
                        dodgeUntil, rest = now + 1, now + 4
                    elseif now > dodgeUntil then
                        dodgeFrom = nil
                    end
                    if boss and now < dodgeUntil then
                        questState.Tp = { name = "Dodge", pos = boss.part.Position + Vector3.new(0, 50, 0), hq = true, noPortal = true }
                        show("Đảo " .. current .. "/5 · đang né chiêu boss", "Island " .. current .. "/5 · dodging")
                    else
                        local aim = boss or target
                        local at = aim.part.Position + Vector3.new(0, 20, 0)
                        questState.Tp = { name = aim.m.Name, pos = at, hq = true, noPortal = true }
                        questState.RaidAt = os.clock()
                        local pack = { aim.m }
                        if not boss then
                            pack = {}
                            for _, e in ipairs(mobs) do
                                if e.n == current then pack[#pack + 1] = e.m end
                            end
                            bringMobs(pack, aim.part.Position)
                        end
                        if (me.Position - aim.part.Position).Magnitude < 60 then doFastAttack(pack, aim.m) end
                        show("Đảo " .. current .. "/5 · còn " .. #mobs .. " quái", "Island " .. current .. "/5 · " .. #mobs .. " enemies")
                    end
                else
                    local cleared = (seen and os.clock() - lastMob > 2) or (not seen and os.clock() - since > 12)
                    if cleared and current < 5 and spots[current + 1] then
                        current, seen, since = current + 1, false, os.clock()
                        anchor = spots[current]
                    end
                    if spots[current] then
                        questState.Tp = { name = "Island " .. current, pos = spots[current] + Vector3.new(0, 90, 0), hq = true, noPortal = true }
                    end
                    show("Đảo " .. current .. "/5 · chờ quái", "Island " .. current .. "/5 · waiting")
                end
                lastHealth = hum.Health
                task.wait(0.05)
            end
            questState.Tp = nil
            holdPosition()
        end

        job(tab, "raid", "Auto Raid", function()
            local function active() return jobs.raid end
            if cfg.AutoFarm then return L("Hãy tắt Tự động cày cấp trước khi bật Auto Raid", "Turn off Auto Farm first") end
            if inRaid() then
                fight(active)
                show("Đã xong lượt raid", "Raid finished")
                return false
            end
            current = nil -- ngoài raid: lượt sau bắt đầu lại
            local chip = findTool("Special Microchip")
            if not chip then
                local lv = data("Level")
                if lv < 1100 then
                    return L("Thiếu cấp để tự mở Raid: " .. lv .. "/1100. Vẫn có thể vào Raid của người khác rồi bật Auto Raid",
                        "Level " .. lv .. "/1100 to host. You can still join someone's raid and turn this on")
                end
                local advanced = cfg.RaidChip == "Phoenix" or cfg.RaidChip == "Dough"
                if advanced and data("Fragments") < 1000 then
                    return L("Thiếu Fragment: " .. data("Fragments") .. "/1000", "Fragments: " .. data("Fragments") .. "/1000")
                end
                show("Đang mua chip " .. cfg.RaidChip, "Buying " .. cfg.RaidChip .. " chip")
                local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                if not hum then return false end
                local fruit
                if pay then
                    if pay.stored then
                        call("LoadFruit", pay.name)
                        task.wait(1.5)
                    end
                    for _, box in ipairs({ player.Character, player:FindFirstChild("Backpack") }) do
                        for _, t in ipairs(box and box:GetChildren() or {}) do
                            -- trái lấy từ kho có tên dạng "X Fruit", tên trong kho dạng "X-X"
                            local short = string.match(pay.name, "^([^%-]+)") or pay.name
                            if t:IsA("Tool") and string.find(t.Name, "Fruit", 1, true)
                                and string.find(t.Name, short, 1, true) then fruit = t end
                        end
                    end
                    if not fruit then
                        return L("Thiếu: không lấy được trái " .. pay.name .. " ra tay. Hãy chọn lại cách trả chip",
                            "Missing: couldn't take out " .. pay.name .. ". Pick another payment")
                    end
                    hum:EquipTool(fruit)
                    task.wait(0.3)
                else
                    if data("Beli") < 100000 then
                        return L("Thiếu Beli: " .. data("Beli") .. "/100000", "Beli: " .. data("Beli") .. "/100000")
                    end
                    hum:UnequipTools() -- không cầm trái để khỏi bị lấy mất
                end
                local function buy()
                    local commF = getCommF()
                    local ok, res = false, "no CommF_"
                    if commF then
                        ok, res = pcall(function() return commF:InvokeServer("RaidsNpc", "Select", cfg.RaidChip) end)
                    end
                    local asked = os.clock()
                    repeat
                        chip = findTool("Special Microchip")
                        if not chip then task.wait(0.05) end
                    until chip or os.clock() - asked > 3
                    return ok and tostring(res) or ("error: " .. tostring(res))
                end
                local res, visited = buy(), false
                if not chip and jobs.raid then -- mua từ xa không được: tới tận nơi rồi mua lại
                    local pos, name = questState.FindNpc({ "mysterious scientist" })
                    if pos then
                        show("Đang tới nhà khoa học để mua chip", "Going to the Mysterious Scientist")
                        hum:UnequipTools()
                        flyUnlessRaid(pos, name)
                        if inRaid() then return false end
                        if not jobs.raid then return false end
                        task.wait(1)
                        local me = myRoot()
                        visited = me ~= nil and (me.Position - pos).Magnitude < 20
                        if fruit and fruit.Parent then hum:EquipTool(fruit) task.wait(0.3) end
                        res = buy()
                    end
                end
                if chip and pay then
                    pay = nil -- mỗi lần chọn chỉ đổi một trái
                    paintPay()
                end
                if not chip then
                    hum:UnequipTools() -- cất trái, tránh hiện bảng Ăn / Thả
                    local why = "\n" .. L("Máy chủ trả về: ", "Server reply: ") .. res
                        .. (visited and L(" (đã đứng cạnh NPC)", " (next to the NPC)") or L(" (chưa tới được NPC)", " (NPC not reached)"))
                    local tip = pay and L("Chưa đổi được chip " .. cfg.RaidChip .. " bằng trái " .. pay.name,
                            "Couldn't trade " .. pay.name .. " for the " .. cfg.RaidChip .. " chip")
                        or L("Chưa mua được chip bằng Beli (thường do đang chờ 2 giờ). Muốn mua ngay: tab Raid > Trả chip bằng > chọn trái (trái sẽ mất)",
                            "Couldn't buy with Beli (usually the 2 hour cooldown). To get one now: Raid tab > Pay with > pick a fruit (it will be used up)")
                    return tip .. why
                end
            end
            local sea = getCurrentSea()
            local castle = Vector3.new(-5075.5, 314.5, -3150)
            local me = myRoot()
            if sea == 3 and me and (me.Position - castle).Magnitude > 2000 then
                -- dùng cổng về Lâu đài: gọi tại chỗ, không được thì ra cổng ở Dinh thự (đảo Rùa) rồi gọi lại
                local function portal()
                    call("requestEntrance", castle)
                    task.wait(1.5)
                    local r = myRoot()
                    return r ~= nil and (r.Position - castle).Magnitude < 2000
                end
                show("Đang dùng cổng về Lâu đài", "Using the portal to the Castle")
                local mansion = Vector3.new(-12463, 375, -7549)
                if not portal() and jobs.raid and (myRoot().Position - mansion).Magnitude < 5000 then
                    flyUnlessRaid(mansion, "Mansion")
                    if inRaid() then return false end
                    if not portal() then
                        say("Raid", L("Cổng về Lâu đài không nhận (chưa mở khoá?), đang bay thường",
                            "Castle portal refused (not unlocked?), flying instead"))
                    end
                end
            end
            local island = sea == 2 and "CircleIsland" or "Boat Castle"
            local button = mapPart(island, "RaidSummon2", "Button", "Main")
            if not button then
                show("Đang bay tới phòng Raid", "Flying to the raid room")
                local pos, name = questState.FindNpc({ "mysterious scientist" })
                if pos then flyUnlessRaid(pos, name) end
                task.wait(1)
                button = mapPart(island, "RaidSummon2", "Button", "Main")
            end
            if inRaid() then return false end
            if not button then return L("Không tìm thấy nút mở Raid", "Raid button not found") end
            if not jobs.raid then return false end
            flyUnlessRaid(button.Position, "Raid")
            if inRaid() then return false end
            local click = button:FindFirstChildOfClass("ClickDetector")
            if not (click and fireclickdetector) then
                return L("Máy của bạn không tự bấm nút được, hãy bấm nút mở Raid bằng tay", "Press the raid button by hand")
            end
            show("Đã bấm nút, chờ vào Raid", "Button pressed, waiting")
            pcall(fireclickdetector, click)
            local t = os.clock()
            while jobs.raid and not inRaid() and os.clock() - t < 40 do task.wait(0.5) end
            if jobs.raid and not inRaid() then
                return L("Chưa vào được Raid: phòng đang có người khác dùng hoặc chip không hợp lệ",
                    "Raid didn't start: the room may be in use")
            end
            fight(active)
            return false
        end)
        info = btn(tab, "")
        onLang(function()
            paintHead()
            info.Text = L("Trạng thái: ", "Status: ") .. (note ~= "" and note or L("chưa chạy", "idle"))
        end)

        if getCurrentSea() == 2 then
            -- tìm boss theo tên, kể cả khi chưa tải ra bản đồ
            local function findBoss(prefix)
                for _, folder in ipairs({ workspace:FindFirstChild("Enemies"), ReplicatedStorage }) do
                    for _, m in ipairs(folder:GetChildren()) do
                        local hum = m:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 and m:FindFirstChild("HumanoidRootPart")
                            and (m.Name == prefix or string.sub(m.Name, 1, #prefix + 2) == prefix .. " [") then
                            return m
                        end
                    end
                end
            end
            local function hit(boss, height)
                local at = boss.HumanoidRootPart.Position + Vector3.new(0, height, 0)
                questState.Tp = { name = boss.Name, pos = at, hq = true }
                local me = myRoot()
                if me and (me.Position - boss.HumanoidRootPart.Position).Magnitude < 60 then doFastAttack({ boss }, boss) end
            end

            -- đánh boss sự kiện: tạm dừng cày cấp, hạ xong thì cày tiếp
            local function assault(key, boss)
                local farming, started = cfg.AutoFarm, os.clock()
                if farming then
                    cfg.AutoFarm = false
                    questState.Release()
                end
                while jobs[key] and boss.Parent and not unloaded do
                    local hum = boss:FindFirstChildOfClass("Humanoid")
                    local root = boss:FindFirstChild("HumanoidRootPart")
                    if not hum or hum.Health <= 0 or not root then break end
                    if questState.Resting() then
                        questState.Tp = { name = "Rest", pos = root.Position + Vector3.new(0, 90, 0), hq = true }
                    else
                        hit(boss, 20)
                    end
                    task.wait(0.05)
                end
                questState.Tp = nil
                holdPosition()
                if farming and (questState.FarmOffAt or -1) < started then cfg.AutoFarm = true end
            end

            job(questState.EventTab, "darkbeard", "Auto Farm Darkbeard", function()
                local boss = findBoss("Darkbeard")
                if boss then
                    assault("darkbeard", boss)
                    return false
                end
                local fist = findTool("Fist of Darkness")
                if not fist then
                    say("Darkbeard", L("Thiếu: Fist of Darkness để gọi Darkbeard (nhặt từ rương hoặc hạ Sea Beast ở Sea 2). Đang chờ",
                        "Missing: Fist of Darkness to summon Darkbeard (from chests or Sea Beasts). Waiting"))
                    return false
                end
                local altar = mapPart("DarkbeardArena", "Summoner", "Detection")
                local pos = altar and altar.Position or questState.BossSpawn("Darkbeard")
                if not pos then
                    say("Darkbeard", L("Có Fist of Darkness nhưng chưa thấy bệ triệu hồi: hãy tới Dark Arena",
                        "You have the Fist but the altar isn't loaded: go to the Dark Arena"))
                    return false
                end
                go(pos, "Dark Arena")
                local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                if hum and jobs.darkbeard then hum:EquipTool(fist) end
                task.wait(2)
                return false
            end)

            job(questState.EventTab, "donswan", "Auto Farm Don Swan", function()
                local unlocks = call("GetUnlockables")
                if type(unlocks) == "table" and not unlocks.FlamingoAccess then
                    return L("Thiếu: chưa mở cửa phòng Don Swan. Hãy đưa cho Trevor 1 trái ác quỷ giá từ 1.000.000 Beli",
                        "Missing: Don Swan's room is locked. Give Trevor a fruit worth 1,000,000 Beli or more")
                end
                local boss = findBoss("Don Swan")
                if not boss then
                    say("Don Swan", L("Don Swan chưa hồi sinh ở server này, đang chờ", "Don Swan has not respawned here yet, waiting"))
                    return false
                end
                local me = myRoot()
                if me and (me.Position - boss.HumanoidRootPart.Position).Magnitude > 600 then
                    call("requestEntrance", Vector3.new(2284.9, 15.5, 905.5)) -- cửa vào phòng Swan
                    task.wait(1)
                end
                assault("donswan", boss)
                return false
            end)

            -- ── Raid Law (Order) ──
            questState.LawStep = function(k)
                local boss = findBoss("Order")
                if not boss then
                    local chip = findTool("Microchip")
                    if not chip then
                        if data("Level") < 1100 then
                            return L("Thiếu cấp để tự mở Raid Law: " .. data("Level") .. "/1100",
                                "Level " .. data("Level") .. "/1100 to host Law raid")
                        end
                        if data("Fragments") < 1000 then
                            return L("Thiếu Fragment: " .. data("Fragments") .. "/1000", "Fragments: " .. data("Fragments") .. "/1000")
                        end
                        call("BlackbeardReward", "Microchip", "2")
                        task.wait(1.5)
                        if not findTool("Microchip") then
                            return L("Chưa mua được chip Law từ Arlthmetic", "Couldn't buy the Law chip")
                        end
                    end
                    local button = mapPart("CircleIsland", "RaidSummon", "Button", "Main")
                    if not button then
                        local pos, name = questState.FindNpc({ "arlthmetic" })
                        if pos then go(pos, name) end
                        task.wait(1)
                        button = mapPart("CircleIsland", "RaidSummon", "Button", "Main")
                    end
                    if not button then return L("Không tìm thấy nút mở Raid Law", "Law raid button not found") end
                    if not jobs[k] then return false end
                    go(button.Position, "Law")
                    local click = button:FindFirstChildOfClass("ClickDetector")
                    if click and fireclickdetector then pcall(fireclickdetector, click) end
                    local t = os.clock()
                    while jobs[k] and not findBoss("Order") and os.clock() - t < 30 do task.wait(0.5) end
                    if jobs[k] and not findBoss("Order") then
                        return L("Order chưa xuất hiện: hãy đứng vào ống xanh đậm, bấm nút rồi bật lại",
                            "Order didn't spawn: stand in the dark blue tube, press the button, then retry")
                    end
                    return false
                end
                -- đánh theo giai đoạn máu; phòng kín nên chỉ né lên thấp
                local dodge, lastHp = 0, nil
                while jobs[k] and boss.Parent and not unloaded do
                    local bh = boss:FindFirstChildOfClass("Humanoid")
                    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                    local root = boss:FindFirstChild("HumanoidRootPart")
                    if not bh or bh.Health <= 0 or not hum or hum.Health <= 0 or not root then break end
                    local ratio = bh.Health / bh.MaxHealth
                    local phase = ratio > 0.66 and 1 or ratio > 0.33 and 2 or 3
                    local hurt = lastHp and lastHp - hum.Health > hum.MaxHealth * 0.1
                    if os.clock() > dodge + 3 and hurt then
                        dodge = os.clock() + 1
                    end
                    lastHp = hum.Health
                    if questState.Resting() or os.clock() < dodge then
                        questState.Tp = { name = "Dodge", pos = root.Position + Vector3.new(0, 35, 0), hq = true }
                    else
                        hit(boss, 18)
                    end
                    task.wait(0.05)
                end
                questState.Tp = nil
                holdPosition()
                local bh = boss:FindFirstChildOfClass("Humanoid")
                if bh and bh.Health <= 0 and k == "law" then return L("Đã hạ Order. Bật lại nếu muốn đánh tiếp", "Order defeated. Turn on again for another") end
                return false
            end
            job(tab, "law", "Raid Law", function() return questState.LawStep("law") end)

            -- ── Sea Event: Sea 2 (Auto Sea Beast, Auto Boat) · Sea 3 làm sau ──
            if (getCurrentSea()) == 3 then
                btn(questState.SeaTab, L("Sea Event Sea 3: chưa có tính năng", "Sea 3 Sea Event: coming soon"))
            end

            ;(function() -- hàm riêng: tránh vượt giới hạn 200 biến local
            local function seaBeast()
                local r, folder = myRoot(), workspace:FindFirstChild("SeaBeasts")
                local best, dist = nil, 3000
                for _, m in ipairs(r and folder and folder:GetChildren() or {}) do
                    local part = m:FindFirstChild("HumanoidRootPart")
                    local hp = m:FindFirstChild("Health")
                    local dead = hp and hp:IsA("ValueBase") and hp.Value <= 0
                    if part and not dead and (part.Position - r.Position).Magnitude < dist then
                        best, dist = m, (part.Position - r.Position).Magnitude
                    end
                end
                return best
            end
            local function myHum()
                return player.Character and player.Character:FindFirstChildOfClass("Humanoid")
            end
            -- sự kiện biển cần tạm dừng cày cấp, nếu không hai bên giành nhau điều khiển
            local function pauseFarm()
                local cfg = getgenv().NghungConfig
                if not cfg.AutoFarm then return end
                cfg.AutoFarm = false
                questState.Release()
                if questState.FarmSet then questState.FarmSet(false) end
            end

            local function myBoat()
                local folder = workspace:FindFirstChild("Boats")
                for _, boat in ipairs(folder and folder:GetChildren() or {}) do
                    local owner = boat:FindFirstChild("Owner")
                    if owner and (owner.Value == player or tostring(owner.Value) == player.Name) then
                        return boat, boat:FindFirstChildWhichIsA("VehicleSeat", true)
                    end
                end
            end
            local buyTries, lastBuy = 0, -100
            -- mua thuyền → ngồi ghế lái → chạy; dùng chung cho Auto Sea Beast và Auto Boat
            local function sail(key)
                local function stop()
                    if key == "seabeast" then return seaBeast() ~= nil end
                    return jobs.seabeast -- Auto Sea Beast đang bật thì nó tự lái
                end
                if stop() then return false end
                pauseFarm()
                local hum, r = myHum(), myRoot()
                if not hum or not r or hum.Health <= 0 then return false end
                local boat, seat = myBoat()
                if not boat or not seat then
                    if os.clock() - lastBuy < 8 then return false end
                    if buyTries >= 3 then -- treo máy: không tắt, nghỉ 60 giây rồi thử lại
                        buyTries, lastBuy = 0, os.clock() + 52
                        say("Boat", L("Chưa mua được thuyền (thiếu Beli?), 60 giây nữa thử lại", "Could not buy a boat (not enough Beli?), retrying in 60s"))
                        return false
                    end
                    local pos, npcName = questState.FindNpc({ "boat dealer" })
                    if pos and not questState.GoTo(pos, npcName) then return false end
                    call("BuyBoat", buyTries < 2 and "PirateBrigade" or "Dinghy")
                    buyTries, lastBuy = buyTries + 1, os.clock()
                    return false
                end
                buyTries = 0
                if hum.SeatPart ~= seat then
                    if (r.Position - seat.Position).Magnitude > 25 then
                        questState.GoTo(seat.Position + Vector3.new(0, 6, 0), "Boat")
                        return false
                    end
                    questState.Tp = nil
                    stopTween()
                    questState.PinAt = nil
                    r.CFrame = seat.CFrame + Vector3.new(0, 2, 0)
                    seat:Sit(hum)
                    task.wait(0.5)
                    return false
                end

                -- lái: chạy thẳng theo hướng mũi thuyền, đi 2500 thì quay đầu
                local look = seat.CFrame.LookVector
                local flat = Vector3.new(look.X, 0, look.Z)
                if flat.Magnitude < 0.1 then return false end
                local dir, travelled = flat.Unit, 0
                questState.SeaY = questState.SeaY or setmetatable({}, { __mode = "k" })
                local y = questState.SeaY[boat] or boat:GetPivot().Position.Y
                questState.SeaY[boat] = y
                local solid = {}
                for _, p in ipairs(boat:GetDescendants()) do
                    if p:IsA("BasePart") and p.CanCollide then solid[#solid + 1] = p p.CanCollide = false end
                end
                say("Boat", L("Đang lái thuyền ra biển", "Sailing"))

                -- dò đá / đảo dưới thuyền và phía trước; trả về đỉnh vật cản cao nhất (nil = thoáng)
                local rp = RaycastParams.new()
                rp.FilterType = Enum.RaycastFilterType.Exclude
                rp.IgnoreWater = true
                rp.RespectCanCollide = true
                local skip = { boat, player.Character }
                for _, n in ipairs({ "Boats", "Characters", "Enemies", "SeaBeasts" }) do
                    local f = workspace:FindFirstChild(n)
                    if f then skip[#skip + 1] = f end
                end
                rp.FilterDescendantsInstances = skip
                local function obstacleTop()
                    local from, top = boat:GetPivot().Position, nil
                    local side = Vector3.new(-dir.Z, 0, dir.X)
                    for ahead = 0, 400, 40 do
                        for _, off in ipairs({ -30, 0, 30 }) do
                            local at = from + dir * ahead + side * off
                            local hit = workspace:Raycast(Vector3.new(at.X, y + 500, at.Z), Vector3.new(0, -497, 0), rp)
                            if hit and (not top or hit.Position.Y > top) then top = hit.Position.Y end
                        end
                    end
                    return top
                end

                local goalY, scanAt = y, 0
                while jobs[key] and boat.Parent and hum.SeatPart == seat and hum.Health > 0 and not unloaded
                    and not stop() do
                    local dt = math.min(task.wait(), 0.1)
                    if os.clock() - scanAt > 0.2 then
                        scanAt = os.clock()
                        local top = obstacleTop()
                        goalY = top and math.max(y, top + 50) or y -- có vật cản: bay cao; thoáng: hạ sát biển
                    end
                    local cf = boat:GetPivot()
                    local rise = math.clamp(goalY - cf.Position.Y, -80 * dt, 150 * dt)
                    -- chưa đủ cao thì lên thẳng trước, qua khỏi độ cao vật cản mới đi tới
                    local step = goalY - cf.Position.Y > 20 and Vector3.zero or dir * 120 * dt
                    boat:PivotTo(cf + Vector3.new(step.X, rise, step.Z))
                    seat.AssemblyLinearVelocity = Vector3.zero
                    travelled = travelled + step.Magnitude
                    if travelled > 2500 then dir, travelled = -dir, 0 end
                end
                -- dừng giữa chừng khi đang ở trên cao (gặp Sea Beast, tắt lệnh): hạ thuyền về mặt biển nếu bên dưới thoáng
                if boat.Parent and boat:GetPivot().Position.Y - y > 5 then
                    local at = boat:GetPivot()
                    local under = workspace:Raycast(Vector3.new(at.Position.X, y + 500, at.Position.Z), Vector3.new(0, -497, 0), rp)
                    if not under then boat:PivotTo(at + Vector3.new(0, y - at.Position.Y, 0)) end
                end
                for _, p in ipairs(solid) do if p.Parent then p.CanCollide = true end end
                return false
            end

            job(questState.SeaTab, "seabeast", "Auto Sea Beast", function()
                local beast = seaBeast()
                if not beast then return sail("seabeast") end -- chưa thấy: tự mua thuyền, ra biển tìm
                pauseFarm()
                local hum = myHum()
                if hum and hum.Sit then hum.Sit, hum.Jump = false, true task.wait(0.3) end
                local vim = game:GetService("VirtualInputManager")
                local kinds, keys = { "Melee", "Sword", "Fruit" }, { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C }
                local w = 0
                while jobs.seabeast and beast.Parent and seaBeast() == beast and not unloaded do
                    local part = beast:FindFirstChild("HumanoidRootPart")
                    hum = myHum()
                    if not part or not hum or hum.Health <= 0 then break end
                    local height = questState.Resting() and 250 or 60
                    local above = Vector3.new(part.Position.X, math.max(part.Position.Y, 0) + height, part.Position.Z)
                    questState.Tp = { name = "Sea Beast", pos = above, hq = true, noPortal = true }
                    local r = myRoot()
                    if height == 60 and r and (r.Position - above).Magnitude < 40 then
                        w = w % #kinds + 1
                        if equipWeapon(kinds[w]) then
                            task.wait(0.2)
                            for _, key in ipairs(keys) do
                                if not jobs.seabeast or not beast.Parent then break end
                                local cam = workspace.CurrentCamera
                                cam.CFrame = CFrame.lookAt(cam.CFrame.Position, part.Position)
                                vim:SendKeyEvent(true, key, false, game)
                                task.wait(0.15)
                                vim:SendKeyEvent(false, key, false, game)
                                task.wait(0.35)
                            end
                        end
                    end
                    task.wait(0.3)
                end
                questState.Tp = nil
                holdPosition()
                return false
            end, { [2] = true })


            job(questState.SeaTab, "autoboat", "Auto Boat", function() return sail("autoboat") end, { [2] = true })
            end)()

            -- ── Sự kiện: Nhà máy ──
            job(questState.EventTab, "factory", "Auto Farm Factory", function()
                local core = findBoss("Core")
                if not core then return false end
                -- tạm dừng cày cấp để lao vào nhà máy, xong thì cày tiếp
                local farming, started = cfg.AutoFarm, os.clock()
                if farming then
                    cfg.AutoFarm = false
                    questState.Release()
                end
                notifyBanner("Auto Farm Factory", L("Nhà máy đã mở, đang tới đánh lõi", "Factory is open, attacking the core"), Accent, 4)
                while jobs.factory and core.Parent and not unloaded do
                    local hum = core:FindFirstChildOfClass("Humanoid")
                    local root = core:FindFirstChild("HumanoidRootPart")
                    if not hum or hum.Health <= 0 or not root then break end
                    if questState.Resting() then
                        questState.Tp = { name = "Rest", pos = root.Position + Vector3.new(0, 90, 0), hq = true }
                    else
                        hit(core, 10)
                    end
                    task.wait(0.05)
                end
                questState.Tp = nil
                holdPosition()
                if farming and (questState.FarmOffAt or -1) < started then cfg.AutoFarm = true end
                return false
            end)
        end
    end

    -- ───────── Race V2 / V3 (Sea 2) ─────────
    do
        local function goNpc(...)
            local pos, name = questState.FindNpc({ ... })
            if pos then return go(pos, name) end
            return true -- không thấy NPC: vẫn thử gọi máy chủ
        end

        local function comma(n) return (tostring(math.floor(n)):reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", "")) end
        local function needLevel(miss, need)
            local lv = data("Level")
            if lv < need then
                miss[#miss + 1] = L("Thiếu cấp: " .. lv .. "/" .. need, "Level: " .. lv .. "/" .. need)
            end
        end
        local function needBeli(miss, need)
            local beli = data("Beli")
            if beli < need then
                miss[#miss + 1] = L("Thiếu " .. comma(need - beli) .. " Beli (cần " .. comma(need) .. ")",
                    "Missing " .. comma(need - beli) .. " Beli (need " .. comma(need) .. ")")
            end
        end
        -- hỏi NPC; chưa trả lời thì bay tới tận nơi rồi hỏi lại
        local function ask(remote, ...)
            local state = call(remote, "1")
            if state == nil then
                goNpc(...)
                task.wait(1)
                state = call(remote, "1")
            end
            return state
        end

        job(questState.RaceTab, "racev2", "Race V2", function()
            local state = call("Alchemist", "1")
            if state == -2 then return L("Tộc của bạn đã V2 trở lên", "Race is already V2 or higher") end
            local miss = {}
            needLevel(miss, 850)
            needBeli(miss, 500000)
            if #miss > 0 then return table.concat(miss, "\n") end
            local step = call("BartiloQuestProgress", "Bartilo")
            if step == 0 then
                questState.BossPick = nil
                local main = player.PlayerGui:FindFirstChild("Main")
                local quest = main and main:FindFirstChild("Quest")
                local active = false
                if quest and quest.Visible then
                    for _, d in ipairs(quest:GetDescendants()) do
                        if d:IsA("TextLabel") and string.find(d.Text, "Swan", 1, true) then active = true break end
                    end
                end
                if not active then
                    questState.Material = nil
                    goNpc("bartilo")
                    call("StartQuest", "BartiloQuest", 1)
                    task.wait(1)
                end
                questState.Material = { "Colosseum", { "Swan Pirate" } }
                say("Race V2", L("Colosseum 1/3: đánh 50 Swan Pirate", "Colosseum 1/3: kill 50 Swan Pirates"))
                return false
            elseif step == 1 then
                questState.Material = nil
                questState.BossPick = questState.Bosses()["Jeremy"] and "Jeremy" or nil
                say("Race V2", L("Colosseum 2/3: đánh boss Jeremy (chờ hồi sinh nếu chưa có)", "Colosseum 2/3: defeat Jeremy"))
                return false
            elseif step == 2 then
                questState.Material, questState.BossPick = nil, nil
                local plates = mapPart("Dressrosa", "BartiloPlates")
                if not plates then
                    goNpc("bartilo")
                    task.wait(2)
                    plates = mapPart("Dressrosa", "BartiloPlates")
                end
                for n = 1, 8 do
                    local plate = plates and plates:FindFirstChild("Plate" .. n)
                    if plate then
                        go(plate.Position, "Colosseum")
                        touch(plate)
                        task.wait(0.8)
                    end
                end
                if call("BartiloQuestProgress", "Bartilo") == 2 then
                    return L("Colosseum 3/3: chưa giải được các ô, hãy giẫm tay trong dinh thự rồi bật lại",
                        "Colosseum 3/3: step on the plates by hand, then enable again")
                end
                return false
            end
            if state == nil then state = ask("Alchemist", "alchemist") end
            if state == -2 then return L("Tộc của bạn đã V2 trở lên", "Race is already V2 or higher") end
            if state == nil then
                return L("Chưa nhận được nhiệm vụ V2. Hãy làm xong nhiệm vụ Colosseum rồi gặp Alchemist ở Green Zone",
                    "Could not get the V2 quest. Finish the Colosseum quest, then see the Alchemist in Green Zone")
            end
            local f1, f2, f3 = findTool("Flower 1"), findTool("Flower 2"), findTool("Flower 3")
            if state == 0 then
                goNpc("alchemist")
                call("Alchemist", "2")
                task.wait(0.3)
                if call("Alchemist", "1") == 0 then
                    return L("Chưa nhận được nhiệm vụ hoa: bạn chưa làm xong nhiệm vụ Colosseum",
                        "Flower quest not given: finish the Colosseum quest first")
                end
                return false
            end
            if f1 and f2 and f3 then
                questState.Material = nil
                goNpc("alchemist")
                call("Alchemist", "3")
                return false
            end
            for _, f in ipairs({ { "Flower1", f1 }, { "Flower2", f2 } }) do
                local obj = not f[2] and workspace:FindFirstChild(f[1])
                local part = obj and (obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart", true))
                if part and part.Transparency < 1 then
                    questState.Material = nil
                    touch(part)
                    return false
                end
            end
            if not f3 then
                questState.Material = { L("Hoa vàng", "Yellow flower"), { "Swan Pirate" } }
                say("Race V2", L("Đang đánh Swan Pirate lấy hoa vàng", "Killing Swan Pirates for the yellow flower"))
            else
                questState.Material = nil
                say("Race V2", L("Chờ hoa xanh (ban đêm) / hoa đỏ (ban ngày) mọc", "Waiting for the blue (night) / red (day) flower"))
            end
            return false
        end, { [2] = true })

        local killed, seenBoss = {}, {}
        job(questState.RaceTab, "racev3", "Race V3", function()
            local state = call("Wenlocktoad", "1")
            if state == -2 then return L("Tộc của bạn đã V3", "Race is already V3") end
            local miss = {}
            needLevel(miss, 1000)
            local v2 = call("Alchemist", "1")
            if v2 ~= nil and v2 ~= -2 then miss[#miss + 1] = L("Chưa lên tộc V2", "Race V2 not unlocked") end
            needBeli(miss, 2000000)
            if #miss > 0 then return table.concat(miss, "\n") end
            if state == nil then state = ask("Wenlocktoad", "arowe", "wenlocktoad") end
            if state == -2 then return L("Tộc của bạn đã V3", "Race is already V3") end
            if state == nil then
                return L("Chưa nhận được nhiệm vụ V3. Cần có tộc V2 và đã hạ Don Swan, sau đó gặp Arowe",
                    "Could not get the V3 quest. You need Race V2 and a Don Swan kill, then see Arowe")
            end
            if state == 0 then
                killed, seenBoss = {}, {}
                goNpc("arowe", "wenlocktoad")
                call("Wenlocktoad", "2")
                task.wait(0.3)
                if call("Wenlocktoad", "1") == 0 then
                    return L("Arowe chưa giao nhiệm vụ: bạn chưa hạ Don Swan",
                        "Arowe gave no quest: defeat Don Swan first")
                end
                return false
            end
            local d = player:FindFirstChild("Data")
            local rv = d and d:FindFirstChild("Race")
            local race = rv and tostring(rv.Value) or ""
            if race == "Human" then
                local alive = questState.Bosses()
                local target, left = nil, 0
                for _, name in ipairs({ "Diamond", "Jeremy", "Fajita", "Orbitus" }) do
                    if not killed[name] then
                        if alive[name] then
                            seenBoss[name] = true
                            target = target or name
                        elseif seenBoss[name] then
                            killed[name] = true
                        end
                    end
                end
                for _, name in ipairs({ "Diamond", "Jeremy" }) do if not killed[name] then left = left + 1 end end
                if not (killed.Fajita or killed.Orbitus) then left = left + 1 end
                if left == 0 then killed, seenBoss = {}, {} end -- máy chủ chưa tính đủ thì săn lại
                questState.BossPick = target
                if not target then say("Race V3", L("Tộc Người: chờ Diamond / Jeremy / Fajita hồi sinh", "Human: waiting for Diamond / Jeremy / Fajita")) end
            elseif race == "Mink" or race == "Rabbit" then
                questState.JobChest = true
                getgenv().NghungConfig.AutoChest = true
                say("Race V3", L("Tộc Thỏ: đang nhặt 30 rương", "Rabbit: collecting 30 chests"))
            elseif race == "Fishman" or race == "Shark" then
                local function nearBeast()
                    local r, folder = myRoot(), workspace:FindFirstChild("SeaBeasts")
                    local best, dist = nil, 3000
                    for _, m in ipairs(r and folder and folder:GetChildren() or {}) do
                        local part = m:FindFirstChild("HumanoidRootPart")
                        local hp = m:FindFirstChild("Health")
                        local dead = hp and hp:IsA("ValueBase") and hp.Value <= 0
                        if part and not dead and (part.Position - r.Position).Magnitude < dist then
                            best, dist = m, (part.Position - r.Position).Magnitude
                        end
                    end
                    return best
                end
                local beast = nearBeast()
                if not beast then
                    say("Race V3", L("Tộc Cá: hãy lái thuyền ra biển, thấy Sea Beast là script tự đánh", "Fishman: sail out, the script attacks any Sea Beast"))
                    return false
                end
                local vim = game:GetService("VirtualInputManager")
                local keys, k = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C }, 0
                while jobs.racev3 and beast.Parent and nearBeast() == beast and not unloaded do
                    local part = beast:FindFirstChild("HumanoidRootPart")
                    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                    if not part or not hum or hum.Health <= 0 then break end
                    local above = Vector3.new(part.Position.X, math.max(part.Position.Y, 0) + 60, part.Position.Z)
                    questState.Tp = { name = "Sea Beast", pos = above, hq = true }
                    local r = myRoot()
                    if r and (r.Position - above).Magnitude < 40 then
                        equipWeapon(getgenv().NghungConfig.WeaponType)
                        local cam = workspace.CurrentCamera
                        cam.CFrame = CFrame.lookAt(cam.CFrame.Position, part.Position)
                        k = k % #keys + 1
                        pcall(function()
                            vim:SendKeyEvent(true, keys[k], false, game)
                            task.wait(0.1)
                            vim:SendKeyEvent(false, keys[k], false, game)
                        end)
                    end
                    task.wait(0.5)
                end
                questState.Tp = nil
                holdPosition()
            elseif race == "Skypiea" or race == "Angel" then
                local names = {}
                for _, other in ipairs(game:GetService("Players"):GetPlayers()) do
                    local od = other ~= player and other:FindFirstChild("Data")
                    local orace = od and od:FindFirstChild("Race")
                    if orace and orace.Value == "Skypiea" then names[#names + 1] = other.DisplayName end
                end
                say("Race V3", #names > 0
                    and L("Tộc Angel: tự PvP hạ 1 người trong số: ", "Angel: defeat one of these yourself: ") .. table.concat(names, ", ")
                    or L("Tộc Angel: server này không có ai tộc Angel, hãy đổi server", "Angel: no Angel players here, switch server"))
            elseif race == "Cyborg" then
                local fruit
                for _, box in ipairs({ player.Character, player:FindFirstChild("Backpack") }) do
                    for _, t in ipairs(box and box:GetChildren() or {}) do
                        if t:IsA("Tool") and string.find(t.Name, "Fruit", 1, true) then fruit = fruit or t end
                    end
                end
                if not fruit then return L("Cần cầm 1 trái ác quỷ trong túi", "You need a physical fruit in your backpack") end
                local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum:EquipTool(fruit) end
                goNpc("arowe", "wenlocktoad")
            else
                say("Race V3", L("Tộc Ghoul: tự hạ 5 người chơi, xong script sẽ tự trả", "Ghoul: defeat 5 players yourself, the script turns it in"))
            end
            call("Wenlocktoad", "3")
            return false
        end, { [2] = true })
    end

    -- Auto Fighting Style: thiếu gì tự đi farm cái đó (Beli → farm cấp, mastery → farm bằng Melee,
    -- nguyên liệu → săn quái rớt đồ), đủ hết thì tự mua. Chỉ hiện ở sea bán võ đó.
    local function farmOn(on)
        local cfg = getgenv().NghungConfig
        if on then
            cfg.WeaponType = "Melee"
            questState.JobFarm = true
        else
            questState.JobFarm = false
        end
        cfg.AutoFarm = on
        if questState.FarmSet then questState.FarmSet(on) end
    end
    local function num(n) return (tostring(math.floor(n)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")) end
    -- ───────── TTK · Tộc Quỷ · Tộc Người Máy (Sea 2) ─────────
    ;(function()
        if (getCurrentSea()) ~= 2 then return end
        local red = Color3.fromRGB(255, 112, 125)
        local function inventory()
            local inv = {}
            for _, it in ipairs(call("getInventory") or {}) do inv[it.Name] = it end
            return inv
        end
        local function race()
            local d = player:FindFirstChild("Data")
            local v = d and d:FindFirstChild("Race")
            return v and tostring(v.Value) or ""
        end
        local function goNpc(name)
            local pos, npc = questState.FindNpc({ name })
            if pos then go(pos, npc) end
            return pos ~= nil
        end
        local function idle() -- dừng mọi việc cày trước khi làm bước khác
            farmOn(false)
            questState.BossPick, questState.Material = nil, nil
            if questState.JobChest then
                questState.JobChest = false
                getgenv().NghungConfig.AutoChest = false
            end
        end

        -- ── Tam kiếm (TTK) ──
        local dealerAt, visitAt = -999, -999
        questState.Header(tab, "hdr_it_sword")
        job(tab, "ttk", "Auto TTK (Tam Kiếm)", function()
            local inv = inventory()
            if inv["True Triple Katana"] then idle() return "Bạn đã có True Triple Katana" end
            local missing, train = {}, nil
            for _, name in ipairs({ "Shisui", "Saddi", "Wando" }) do
                local it = inv[name]
                if not it then missing[#missing + 1] = name
                elseif (it.Mastery or 0) < 300 then train = train or it end
            end
            if #missing > 0 and data("Beli") >= 2000000 and os.clock() - dealerAt > 15 then
                dealerAt = os.clock()
                if os.clock() - visitAt > 120 and questState.FindNpc({ "legendary sword dealer" }) then
                    visitAt = os.clock()
                    idle()
                    goNpc("legendary sword dealer")
                end
                for _, slot in ipairs({ "1", "2", "3" }) do call("LegendarySwordDealer", slot) end
            end
            if train then
                if not findTool(train.Name) then call("LoadItem", train.Name) task.wait(1) end
                questState.BossPick, questState.Material = nil, nil
                farmOn(true)
                getgenv().NghungConfig.WeaponType = "Sword"
                say("TTK", "Đang cày " .. train.Name .. ": " .. math.floor(train.Mastery or 0) .. "/300")
                return false
            end
            if #missing > 0 then
                if data("Beli") < 2000000 then
                    farmOn(true)
                    say("TTK", "Thiếu Beli (2.000.000 / kiếm): đang cày cấp")
                else
                    idle()
                    say("TTK", "Còn thiếu " .. table.concat(missing, ", ") .. ": chờ Legendary Sword Dealer bán ở server này")
                end
                return false
            end
            if data("Beli") < 2000000 then
                farmOn(true)
                say("TTK", "Đủ mastery, thiếu 2.000.000 Beli: đang cày")
                return false
            end
            idle()
            goNpc("mysterious man")
            call("MysteriousMan", "1")
            call("MysteriousMan", "2")
            task.wait(1.5)
            if inventory()["True Triple Katana"] then return "Đã lấy True Triple Katana" end
            return "Chưa mua được TTK: tới Mysterious Man (đỉnh cây cao nhất Green Zone) rồi bật lại"
        end, { [2] = true })

        local raceTab = questState.RaceTab

        -- ── Tộc Quỷ (Ghoul) ──
        job(raceTab, "ghoul", "Auto Tộc Quỷ (Ghoul)", function()
            if race() == "Ghoul" then idle() return "Bạn đã là tộc Quỷ" end
            local inv = inventory()
            local ecto = inv["Ectoplasm"] and inv["Ectoplasm"].Count or 0
            local torch = findTool("Hellfire Torch") or inv["Hellfire Torch"]
            if ecto < 100 then
                farmOn(false)
                questState.BossPick = nil
                questState.Material = { "Ectoplasm", { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" } }
                say("Ghoul", "Đang cày Ectoplasm: " .. ecto .. "/100")
                return false
            end
            if not torch then
                questState.Material = nil
                if questState.Bosses()["Cursed Captain"] then
                    questState.BossPick = "Cursed Captain"
                    say("Ghoul", "Đang đánh Cursed Captain lấy Hellfire Torch (tỉ lệ rơi thấp)")
                else
                    questState.BossPick = nil
                    say("Ghoul", "Đủ Ectoplasm. Chờ Cursed Captain xuất hiện để lấy Hellfire Torch")
                end
                return false
            end
            idle()
            goNpc("experimic")
            call("Ectoplasm", "BuyCheck", 4)
            call("Ectoplasm", "Change", 4)
            task.wait(1.5)
            if race() == "Ghoul" then return "Đã đổi sang tộc Quỷ" end
            return "Đủ đồ nhưng chưa đổi được: tới Experimic (bếp Cursed Ship) rồi bật lại"
        end, { [2] = true })

        -- ── Tộc Người Máy (Cyborg) ──
        local function setFist(v)
            getgenv().NghungConfig.CyborgFist = v
            pcall(saveConfigNow)
        end
        local function pressButton()
            local button = mapPart("CircleIsland", "RaidSummon", "Button", "Main")
            if not button then
                goNpc("arlthmetic")
                task.wait(1)
                button = mapPart("CircleIsland", "RaidSummon", "Button", "Main")
            end
            if not button then return false end
            go(button.Position, "Cyborg")
            local click = button:FindFirstChildOfClass("ClickDetector")
            if not (click and fireclickdetector) then return false end
            pcall(fireclickdetector, click)
            task.wait(1.5)
            return true
        end
        local function equip(tool)
            local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum:EquipTool(tool) end
        end
        job(raceTab, "cyborg", "Auto Tộc Người Máy (Cyborg)", function()
            if race() == "Cyborg" then idle() return "Bạn đã là tộc Người Máy" end
            local brain, fist = findTool("Core Brain"), findTool("Fist of Darkness")
            if brain then
                if data("Fragments") < 2500 then idle() return "Có Core Brain, thiếu Fragment: " .. data("Fragments") .. "/2500. Đi Raid rồi bật lại" end
                idle()
                equip(brain)
                pressButton()
                call("CyborgTrainer", "Buy")
                task.wait(1.5)
                if race() == "Cyborg" then return "Đã đổi sang tộc Người Máy" end
                return "Đã thử gắn Core Brain nhưng chưa đổi được: gặp NPC trong phòng bí mật rồi bật lại"
            end
            if not getgenv().NghungConfig.CyborgFist then
                if not fist then
                    farmOn(false)
                    questState.JobChest = true
                    getgenv().NghungConfig.AutoChest = true
                    say("Cyborg", "Đang nhặt rương tìm Fist of Darkness")
                    return false
                end
                idle()
                equip(fist)
                if not pressButton() then return "Không bấm được nút ở Circle Island: gắn Fist bằng tay rồi bật mục 'Đã gắn Fist'" end
                if findTool("Fist of Darkness") then return "Fist chưa được nhận: gắn bằng tay rồi bật mục 'Đã gắn Fist'" end
                setFist(true)
                return false
            end
            local result = questState.LawStep("cyborg") -- đánh Order, Core Brain rơi khoảng 5%
            if type(result) == "string" then return result end
            return false
        end, { [2] = true })
        I18N.vi.cyborg_fist, I18N.en.cyborg_fist = "Đã gắn Fist of Darkness", "Fist of Darkness already inserted"
        makeToggle(raceTab, "cyborg_fist", getgenv().NghungConfig.CyborgFist, setFist)
    end)()

    local priceOf = { BuyBlackLeg = 150000, BuyElectro = 500000, BuyFishmanKarate = 750000 }
    local styles = {
        { name = "Superhuman", remote = "BuySuperhuman", sea = 2, beli = 3000000, frag = 0, need = {
            { "Black Leg", "BuyBlackLeg", 300 }, { "Electro", "BuyElectro", 300 },
            { "Water Kung Fu", "BuyFishmanKarate", 300 }, { "Dragon Claw", "BlackbeardReward", 300 } } },
        { name = "Death Step", remote = "BuyDeathStep", sea = 2, beli = 2500000, frag = 5000, need = {
            { "Black Leg", "BuyBlackLeg", 400 } },
            keys = { ["Library Key"] = { boss = "Awakened Ice Admiral" } } },
        { name = "Sharkman Karate", remote = "BuySharkmanKarate", sea = 2, beli = 2500000, frag = 5000, need = {
            { "Water Kung Fu", "BuyFishmanKarate", 400 } },
            keys = { ["Water Key"] = { boss = "Tide Keeper" } } },
        { name = "Electric Claw", remote = "BuyElectricClaw", sea = 3, beli = 3000000, frag = 5000, need = {
            { "Electro", "BuyElectro", 400 } } },
        { name = "Dragon Talon", remote = "BuyDragonTalon", sea = 3, beli = 3000000, frag = 5000, need = {
            { "Dragon Claw", "BlackbeardReward", 400 } },
            keys = { ["Fire Essence"] = { bones = true } } },
        { name = "Sanguine Art", remote = "BuySanguineArt", sea = 3, beli = 5000000, frag = 5000, need = {},
            mats = { ["Dark Fragment"] = 2, ["Demonic Wisp"] = 20, ["Vampire Fang"] = 20 } },
        { name = "Godhuman", remote = "BuyGodhuman", sea = 3, beli = 5000000, frag = 5000, need = {
            { "Superhuman", "BuySuperhuman", 400 }, { "Death Step", "BuyDeathStep", 400 },
            { "Sharkman Karate", "BuySharkmanKarate", 400 }, { "Electric Claw", "BuyElectricClaw", 400 },
            { "Dragon Talon", "BuyDragonTalon", 400 } },
            mats = { ["Fish Tail"] = 20, ["Magma Ore"] = 20, ["Dragon Scale"] = 10, ["Mystic Droplet"] = 10 } },
    }
    local function seasWithMaterial(name)
        local out = {}
        for s, list in pairs(questState.Materials) do
            for _, m in ipairs(list) do
                if m[1] == name or string.find(m[1], name, 1, true) then table.insert(out, "Sea " .. s) break end
            end
        end
        table.sort(out)
        return #out > 0 and table.concat(out, "/") or "?"
    end
    -- sổ võ: võ nào đã có và thông thạo bao nhiêu (lưu file, khỏi đi mua lại để xem)
    local book, bookFile = {}, "BananaOtter_styles_" .. player.UserId .. ".json"
    pcall(function() book = game:GetService("HttpService"):JSONDecode(readfile(bookFile)) end)
    local CANON = { ["Dark Step"] = "Black Leg", Electric = "Electro", ["Dragon Breath"] = "Dragon Claw" }
    local function readBook()
        local changed = false
        for _, box in ipairs({ player.Character, player:FindFirstChild("Backpack") }) do
            for _, t in ipairs(box and box:GetChildren() or {}) do
                if t:IsA("Tool") and t.ToolTip == "Melee" then
                    local name = CANON[t.Name] or t.Name
                    local lv = t:FindFirstChild("Level")
                    local v = lv and lv.Value or 0
                    if not book[name] or v > book[name] then book[name], changed = v, true end
                end
            end
        end
        if changed then
            pcall(function() writefile(bookFile, game:GetService("HttpService"):JSONEncode(book)) end)
        end
    end
    task.spawn(function()
        while not unloaded do
            pcall(readBook)
            task.wait(3)
        end
    end)
    questState.Styles, questState.Book = styles, book

    questState.Header(tab, "hdr_it_mastery")
    -- Auto Mastery: cày tới mốc kế tiếp (300 → 400 → 600) rồi tự dừng
    ;(function()
        for _, kind in ipairs({ "Melee", "Sword", "Gun", "Fruit" }) do
            local key, goal, weapon = "mastery_" .. kind, nil, nil
            local tip = kind == "Fruit" and "Blox Fruit" or kind
            job(tab, key, function() return "Auto Mastery " .. kind end, function()
                local tool
                for _, box in ipairs({ player.Character, player:FindFirstChild("Backpack") }) do
                    for _, t in ipairs(box and box:GetChildren() or {}) do
                        if not tool and t:IsA("Tool") and t.ToolTip == tip then tool = t end
                    end
                end
                if not tool then farmOn(false) return L("Bạn chưa cầm vũ khí loại " .. kind, "You have no " .. kind .. " weapon") end
                local lv = tool:FindFirstChild("Level")
                if not lv then farmOn(false) return L("Không đọc được thông thạo của " .. tool.Name, "Cannot read mastery of " .. tool.Name) end
                if weapon ~= tool.Name or questState.MasteryKey ~= key then
                    weapon = tool.Name
                    goal = lv.Value < 300 and 300 or lv.Value < 400 and 400 or 600
                end
                if lv.Value >= goal then
                    farmOn(false)
                    return tool.Name .. L(" đã đạt ", " reached ") .. lv.Value .. L(" thông thạo", " mastery")
                end
                questState.Mastery, questState.MasteryKey = kind, key
                farmOn(true)
                say("Auto Mastery " .. kind, tool.Name .. ": " .. lv.Value .. "/" .. goal)
                return false
            end)
        end
    end)()
    if getCurrentSea() >= 2 then questState.Header(tab, "hdr_it_style") end
    for _, st in ipairs(styles) do
        local triedAt = -999
        job(tab, st.name, function() return L("Tự lấy võ " .. st.name, "Auto " .. st.name) end, function()
            local other = questState.StyleJob
            if other and other ~= st.name and jobs[other] then
                return L("Đang chạy Auto " .. other .. ". Hãy tắt nó trước khi bật " .. st.name,
                    "Auto " .. other .. " is running. Turn it off before " .. st.name)
            end
            questState.StyleJob = st.name
            readBook()
            if findTool(st.name) then farmOn(false) questState.Material = nil return L("Đã có " .. st.name, "You already have " .. st.name) end
            -- đã từng có võ này: tới thầy đổi lại. Chưa từng: chỉ hỏi máy chủ tại chỗ, không bay
            if book[st.name] then
                farmOn(false)
                questState.Material = nil
                say(st.name, L("Đang đổi lại " .. st.name .. " ở thầy dạy", "Switching back to " .. st.name .. " at its teacher"))
                questState.BuyStyle(st.remote)
                if findTool(st.name) then return L("Đã lấy " .. st.name, "Got " .. st.name) end
                return L("Bạn đã có " .. st.name .. " rồi, đổi lại ở thầy dạy " .. st.name,
                    "You already own " .. st.name .. ", switch back at its teacher")
            end
            if triedAt < 0 then
                triedAt = os.clock()
                say(st.name, L("Đang kiểm tra điều kiện " .. st.name, "Checking requirements for " .. st.name))
                call(st.remote)
                local t = os.clock()
                while not findTool(st.name) and os.clock() - t < 0.35 do task.wait(0.05) end
                if findTool(st.name) then farmOn(false) return L("Đã lấy " .. st.name, "Got " .. st.name) end
            end
            local cfg = getgenv().NghungConfig
            local haveF = data("Fragments")

            -- 1) võ nền: mua nếu chưa có, cày thông thạo nếu chưa đủ
            for _, need in ipairs(st.need) do
                if (book[need[1]] or -1) < need[3] then
                    local tool = findTool(need[1])
                    if not tool then
                        local isClaw = need[2] == "BlackbeardReward"
                        local price, fr = priceOf[need[2]] or 0, isClaw and 1500 or 0
                        if book[need[1]] then price, fr = 0, 0 end -- đã mua rồi thì đổi lại không tốn tiền
                        if data("Beli") < price then
                            questState.Material = nil
                            farmOn(true)
                            say(st.name, (L("Thiếu Beli mua %s (%s/%s): đang cày cấp lấy tiền", "Not enough Beli to buy %s (%s/%s): farming levels for money")):format(need[1], num(data("Beli")), num(price)))
                            return false
                        elseif haveF < fr then
                            farmOn(false)
                            return (L("Thiếu Fragment mua %s (%s/%s): cần đi Raid hoặc Cursed Ship", "Not enough Fragments to buy %s (%s/%s): do a Raid or Cursed Ship")):format(need[1], num(haveF), num(fr))
                        end
                        farmOn(false)
                        questState.Material = nil
                        say(st.name, L("Chưa biết bạn thông thạo " .. need[1] .. " bao nhiêu (cần " .. need[3] .. "): đang tới thầy dạy để đổi sang xem",
                            "Mastery of " .. need[1] .. " unknown (need " .. need[3] .. "): visiting its teacher to check"))
                        local res
                        if isClaw then res = questState.BuyStyle(need[2], "DragonClaw", "2") else res = questState.BuyStyle(need[2]) end
                        if not findTool(need[1]) then
                            farmOn(false)
                            return questState.BuyFail(need[1], price, fr)
                        end
                    else
                        local lv = tool:FindFirstChild("Level")
                        if lv and lv.Value >= need[3] then
                            readBook()
                        else
                            questState.Material = nil
                            farmOn(true)
                            say(st.name, (L("Cày %s: %s/%d thông thạo (đang bật cày cấp)", "Grinding %s mastery: %s/%d (Auto Farm is on)")):format(need[1], lv and tostring(lv.Value) or "?", need[3]))
                            return false
                        end
                    end
                    if (book[need[1]] or -1) < need[3] then return false end
                end
            end

            -- 1b) chìa khoá / vật phẩm đặc biệt (Library Key, Water Key, Fire Essence)
            if st.keys then
                local inv = {}
                for _, it in ipairs(call("getInventory") or {}) do inv[it.Name] = it.Count end
                for name, info in pairs(st.keys) do
                    if (inv[name] or 0) < 1 and not findTool(name) then
                        farmOn(false)
                        questState.Material = nil
                        if info.boss then
                            if questState.Bosses()[info.boss] then
                                questState.BossPick = info.boss
                                say(st.name, (L("Săn %s lấy %s", "Hunting %s for %s")):format(info.boss, name))
                                return false
                            end
                            return (L("Cần %s (rơi từ %s). Server này chưa có boss", "Need %s (dropped by %s). This server has no such boss")):format(name, info.boss)
                        elseif info.bones then
                            if (inv["Bones"] or 0) >= 50 then
                                call("Bones", "Buy", 1, 1)
                                task.wait(1.5)
                                return false
                            end
                            return (L("Cần %s: đổi 50 Bones ở Death King (Sea 3, Haunted Castle). Đang có %d Bones", "Need %s: trade 50 Bones to Death King (Sea 3, Haunted Castle). You have %d Bones")):format(name, inv["Bones"] or 0)
                        end
                    end
                end
            end

            -- 2) nguyên liệu (Godhuman): thiếu cái nào đi săn cái đó ở sea này, sea khác thì báo
            if st.mats then
                local have = {}
                for _, it in ipairs(call("getInventory") or {}) do have[it.Name] = it.Count end
                local elsewhere = {}
                for name, count in pairs(st.mats) do
                    local got = have[name] or 0
                    if got < count then
                        local target
                        for _, m in ipairs(questState.Materials[(getCurrentSea())] or {}) do
                            if m[1] == name or string.find(m[1], name, 1, true) then target = m break end
                        end
                        if target then
                            farmOn(false)
                            questState.BossPick, questState.Material = nil, target
                            say(st.name, (L("Cày %s: %d/%d", "Farming %s: %d/%d")):format(name, got, count))
                            return false
                        end
                        if name == "Dark Fragment" and questState.Bosses()["Darkbeard"] then
                            farmOn(false)
                            questState.Material, questState.BossPick = nil, "Darkbeard"
                            say(st.name, (L("Săn Darkbeard lấy Dark Fragment: %d/%d", "Hunting Darkbeard for Dark Fragment: %d/%d")):format(got, count))
                            return false
                        end
                        table.insert(elsewhere, ("%s %d/%d (%s)"):format(name, got, count, name == "Dark Fragment" and "Darkbeard, Sea 2" or seasWithMaterial(name)))
                    end
                end
                if #elsewhere > 0 then
                    farmOn(false)
                    questState.Material = nil
                    return L("Thiếu nguyên liệu ở sea khác: " .. table.concat(elsewhere, ", ") .. ". Qua đó vào tab Săn boss → Nguyên liệu để cày", "Missing materials in another sea: " .. table.concat(elsewhere, ", ") .. ". Go there and use the Hunt tab → Materials to farm")
                end
            end
            questState.Material = nil

            -- 3) Beli
            local beli = data("Beli")
            if beli < st.beli then
                farmOn(true)
                say(st.name, (L("Thiếu Beli (%s/%s): đang cày cấp lấy tiền", "Not enough Beli (%s/%s): farming levels for money")):format(num(beli), num(st.beli)))
                return false
            end
            farmOn(false)

            -- 4) Fragment (không farm tự động được)
            if haveF < st.frag then
                return (L("Thiếu Fragment (%s/%s): cần đi Raid hoặc Cursed Ship rồi bật lại", "Not enough Fragments (%s/%s): do a Raid or Cursed Ship, then turn this back on")):format(num(haveF), num(st.frag))
            end

            -- 5) đủ hết: mua
            local res = questState.BuyStyle(st.remote)
            if findTool(st.name) then return L("Đã mua " .. st.name, "Bought " .. st.name) end
            local req = {}
            for _, need in ipairs(st.need) do req[#req + 1] = need[1] .. " " .. need[3] .. L(" thông thạo", " mastery") end
            for name in pairs(st.keys or {}) do req[#req + 1] = name end
            for name, count in pairs(st.mats or {}) do req[#req + 1] = count .. " " .. name end
            return questState.BuyFail(st.name, st.beli, st.frag, table.concat(req, ", "))
        end, st.sea == 2 and { [2] = true, [3] = true } or { [3] = true })
    end

    -- Teleport NPC
    local head
    local function paintHead()
        if head then head.Text = L("Dịch chuyển tới NPC", "Teleport to NPC") .. "  ›" end
    end
    head = btn(questState.TpTab, "", function()
        questState.Popup(head, L("Dịch chuyển tới NPC", "Teleport to NPC"), function()
            local out, found = {}, {}
            for _, place in ipairs({ workspace, ReplicatedStorage }) do
                local folder = place:FindFirstChild("NPCs")
                for _, npc in ipairs(folder and folder:GetChildren() or {}) do
                    local r = npc:FindFirstChild("HumanoidRootPart")
                    if r and not found[npc.Name] then
                        found[npc.Name] = true
                        local name, pos = npc.Name, r.Position
                        out[#out + 1] = { name, function()
                            questState.Tp = { name = name, pos = pos + Vector3.new(0, 4, 0) }
                        end }
                    end
                end
            end
            table.sort(out, function(a, b) return a[1] < b[1] end)
            return out
        end)
    end)
    onLang(paintHead)
end

questState.LoadStep(7, 8, "Chỉ số và vòng lặp chính")
questState.Header(statsTab, "hdr_stats")
makeToggle(statsTab, "stats_auto", getgenv().NghungConfig.AutoStats, function(v)
    getgenv().NghungConfig.AutoStats = v
end)
makeCycleBtn(statsTab, "stats_priority", statOptions, indexOf(statOptions, getgenv().NghungConfig.StatPriority, 1), function(val)
    getgenv().NghungConfig.StatPriority = val
    getgenv().NghungConfig.StatList = { val }
end, function(v)
    return T("stat_" .. v)
end)

local sessTimeLbl = makeInfoRow(settingsTab, "sess_time", "00:00:00")
local sessExpLbl = {} -- không hiển thị
local sessLevelLbl = {} -- không hiển thị
local sessFruitLbl = {} -- không hiển thị

makeCycleBtn(settingsTab, "set_uisize", { 1, 2, 3 }, math.clamp(math.floor(tonumber(getgenv().NghungConfig.UiSize) or 2), 1, 3), function(val)
    getgenv().NghungConfig.UiSize = val
    pcall(questState.ApplyUiSize)
    saveConfigNow()
end, function(v)
    return T("ui_size_" .. v)
end)
I18N.vi.set_antiafk, I18N.en.set_antiafk = "Chống AFK (không bị kick khi treo)", "Anti AFK"
BO.setAntiAFK(getgenv().NghungConfig.AntiAFK)
makeToggle(settingsTab, "set_antiafk", getgenv().NghungConfig.AntiAFK, function(v)
    getgenv().NghungConfig.AntiAFK = v
    BO.setAntiAFK(v)
    pcall(saveConfigNow)
end)
makeToggle(settingsTab, "set_notify", getgenv().NghungConfig.Notifications, function(v)
    getgenv().NghungConfig.Notifications = v
    if v then
        notifyBanner(T("set_notify"), T("notify_on"), Accent, 2.5, true)
    end
end)
makeInfoRow(settingsTab, "set_version", "v" .. questState.Version)
makeInfoRow(settingsTab, "set_author", "Nghung Dev")
makeActionBtn(settingsTab, "set_unload", Color3.fromRGB(238, 86, 98), function()
    questState.AskClose()
end)

local function formatCount(n)
    local str = tostring(math.floor(n))
    local formatted = str:reverse():gsub("(%d%d%d)", "%1,"):reverse()
    return (formatted:gsub("^,", ""))
end

task.spawn(function()
    while task.wait(1) and not unloaded do
        local elapsed = math.floor(os.clock() - Session.Start)
        sessTimeLbl.Text = string.format("%02d:%02d:%02d", elapsed // 3600, (elapsed % 3600) // 60, elapsed % 60)

        local data = player:FindFirstChild("Data")
        local expValue = data and data:FindFirstChild("Exp")
        if expValue then
            local exp = tonumber(expValue.Value)
            if exp then
                if Session.LastExp then
                    if exp > Session.LastExp then
                        Session.ExpGained = Session.ExpGained + (exp - Session.LastExp)
                    elseif exp < Session.LastExp then
                        Session.ExpGained = Session.ExpGained + exp
                    end
                end
                Session.LastExp = exp
            end
        end
        if not Session.StartLevel then
            Session.StartLevel = getLevel()
        end
        sessExpLbl.Text = formatCount(Session.ExpGained)
        sessLevelLbl.Text = tostring(math.max(0, getLevel() - Session.StartLevel))
        sessFruitLbl.Text = tostring(Session.Fruits)

        local qc, qr = questState.Cur, questState.Req
        if getgenv().NghungConfig.AutoFarm and questState.Status == "YES" and qc and qr and qr > 0 then
            QuestBarBg.Visible = true
            TweenService:Create(QuestBarFill, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
                Size = UDim2.new(math.clamp(qc / qr, 0, 1), 0, 1, 0)
            }):Play()
        else
            QuestBarBg.Visible = false
            QuestBarFill.Size = UDim2.new(0, 0, 1, 0)
        end
    end
end)

task.spawn(function()
    while task.wait(0.1) and not unloaded do
        pcall(updateFruitEsp)
    end
end)

task.spawn(function()
    while task.wait(10) and not unloaded do
        if getgenv().NghungConfig.AutoStoreFruit then
            storeFruits()
        end
    end
end)

task.spawn(function()
    while task.wait(2) and not unloaded do
        saveConfigNow()
    end
end)

-- ═══════════ TAB STATUS AND SERVER ═══════════
;(function() -- bọc hàm để không vượt giới hạn 200 biến local
    I18N.vi.status_spam, I18N.en.status_spam = "Spam Join", "Spam Join"
    I18N.vi.tab_status, I18N.en.tab_status = "Status And Server", "Status And Server"
    local tab = makeTab("Status", "tab_status")
    local Lighting = game:GetService("Lighting")
    local lp = game:GetService("Players").LocalPlayer

    local function section(text) BO.section(tab, text) end
    local function info(h)
        local row = BO.row(tab, h or 30, false)
        local lbl = BO.label(row, "", 11, Enum.Font.GothamMedium, TextMain)
        lbl.Position = UDim2.new(0, 12, 0, 0)
        lbl.Size = UDim2.new(1, -20, 1, 0)
        lbl.TextTruncate = Enum.TextTruncate.AtEnd
        return lbl
    end
    local function click(text, fn)
        local row = BO.row(tab, 38, false)
        local lbl = BO.label(row, text, 12, Enum.Font.GothamBold, TextMain)
        lbl.Position = UDim2.new(0, 12, 0, 0)
        lbl.Size = UDim2.new(1, -104, 1, 0)
        lbl.TextTruncate = Enum.TextTruncate.AtEnd
        local b = Instance.new("TextButton")
        b.AnchorPoint = Vector2.new(1, 0.5)
        b.Position = UDim2.new(1, -7, 0.5, 0)
        b.Size = UDim2.new(0, 80, 0, 26)
        b.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        b.BorderSizePixel = 0
        b.Text = "Click"
        b.TextColor3 = Color3.fromRGB(24, 20, 8)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 11
        b.Parent = row
        BO.corner(b, 8)
        local shine = Instance.new("UIGradient")
        shine.Color = ColorSequence.new(Color3.fromRGB(230, 196, 104), Color3.fromRGB(178, 140, 60))
        shine.Rotation = 90
        shine.Parent = b
        local busy = false
        b.MouseButton1Click:Connect(function()
            if busy then return end
            busy = true
            local ok, err = pcall(fn)
            busy = false
            if not ok then notifyBanner("Server", tostring(err), Accent, 5) end
        end)
    end

    section("Status")
    local now = info()
    local timer, server, chest, elite, cake = info(), info(), info(), info(), info()
    local isles = {}
    for _, v in ipairs({ { "Mirage Island", "MysticIsland" }, { "Kitsune Island", "KitsuneIsland" },
        { "Prehistoric Island", "PrehistoricIsland" }, { "Frozen Dimension", "FrozenDimension" } }) do
        isles[#isles + 1] = { v[1], v[2], info() }
    end
    local moon = info()

    section("Server")
    local jobBox
    local function join(id)
        id = string.match(tostring(id or ""), "[%w%-]+")
        if not id then notifyBanner("Server", L("Hãy nhập JobId trước", "Enter a JobId first"), Accent, 4) return end
        local remote = ReplicatedStorage:FindFirstChild("__ServerBrowser")
        if remote then
            pcall(function() remote:InvokeServer("teleport", id) end)
        else
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, id, lp)
        end
    end
    local function hop(fewest)
        local remote = ReplicatedStorage:FindFirstChild("__ServerBrowser")
        if not remote then notifyBanner("Server", L("Không thấy danh sách server", "Server list not found"), Accent, 5) return end
        notifyBanner("Server", L("Đang tìm server...", "Looking for a server..."), Accent, 4)
        local found = {}
        for page = 1, 20 do
            local ok, list = pcall(function() return remote:InvokeServer(page) end)
            if ok and type(list) == "table" then
                for id, v in pairs(list) do
                    local count = type(v) == "table" and tonumber(v.Count)
                    if id ~= game.JobId and count and count > 0 and count < 12 then
                        found[#found + 1] = { id = id, count = count }
                    end
                end
            end
            if not fewest and #found > 0 then break end
        end
        if #found == 0 then notifyBanner("Server", L("Không tìm được server phù hợp", "No suitable server"), Accent, 5) return end
        table.sort(found, function(a, b) return a.count < b.count end)
        join(found[fewest and 1 or math.random(#found)].id)
    end

    click("Open Server Browser", function()
        local gui = lp.PlayerGui:FindFirstChild("ServerBrowser")
        if not gui then notifyBanner("Server", L("Game chưa có bảng server", "Server browser not found"), Accent, 5) return end
        if gui:IsA("ScreenGui") then gui.Enabled = true end
        local frame = gui:FindFirstChild("Frame")
        if frame then frame.Visible = true end
    end)
    info().Text = "PlaceId: " .. tostring(game.PlaceId)
    do
        local row = BO.row(tab, 56, false)
        local lbl = BO.label(row, "Input JobId", 12, Enum.Font.GothamBold, TextMain)
        lbl.Position = UDim2.new(0, 12, 0, 4)
        lbl.Size = UDim2.new(1, -20, 0, 20)
        jobBox = Instance.new("TextBox")
        jobBox.Position = UDim2.new(0, 8, 0, 27)
        jobBox.Size = UDim2.new(1, -16, 0, 22)
        jobBox.BackgroundColor3 = BO.C.Field
        jobBox.BorderSizePixel = 0
        jobBox.ClearTextOnFocus = false
        jobBox.Text = ""
        jobBox.PlaceholderText = "Type here"
        jobBox.PlaceholderColor3 = TextSub
        jobBox.TextColor3 = TextMain
        jobBox.Font = Enum.Font.GothamMedium
        jobBox.TextSize = 11
        jobBox.TextTruncate = Enum.TextTruncate.AtEnd
        jobBox.Parent = row
        BO.corner(jobBox, 6)
    end
    local spam = false
    makeToggle(tab, "status_spam", false, function(v)
        spam = v
        if v then
            task.spawn(function()
                while spam and not unloaded do
                    pcall(join, jobBox.Text)
                    task.wait(2)
                end
            end)
        end
    end)
    click("Join JobId", function() join(jobBox.Text) end)
    click("Copy JobId", function()
        if setclipboard then
            setclipboard(game.JobId)
            notifyBanner("Server", L("Đã copy JobId", "JobId copied"), Accent, 3)
        else
            jobBox.Text = game.JobId
        end
    end)
    click("Hop Server", function() hop(false) end)
    click("Hop Server Less People", function() hop(true) end)

    local function clock(t)
        t = math.floor(t)
        return string.format("%dh %dm %ds", math.floor(t / 3600), math.floor(t / 60) % 60, t % 60)
    end
    local function mark(v) return v and "✅" or "❌" end
    local function eliteAlive()
        for _, box in ipairs({ workspace:FindFirstChild("Enemies") or workspace, ReplicatedStorage }) do
            for _, m in ipairs(box:GetChildren()) do
                local hum = m:IsA("Model") and m:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 and (string.find(m.Name, "Diablo", 1, true)
                    or string.find(m.Name, "Deandre", 1, true) or string.find(m.Name, "Urban", 1, true)) then
                    return true
                end
            end
        end
        return false
    end
    local mobs, nextCake = nil, 0
    task.spawn(function()
        while not unloaded and tab.Parent do
            pcall(function()
                local up = workspace.DistributedGameTime
                now.Text = string.match(StatusBar.Text, "^%s*(.-)%s*$")
                timer.Text = "Timer: " .. clock(os.clock() - Session.Start)
                server.Text = "Server Timer: " .. clock(up)
                chest.Text = "Next Time Spawn Fist of Darkness or God's Chalice: ~" .. clock(14400 - up % 14400)
                elite.Text = "Elite Hunter: " .. mark(eliteAlive())
                cake.Text = "Cake Prince: " .. (mobs and (mobs .. " Mobs") or (getCurrentSea() == 3 and "..." or "Sea 3"))
                local origin = workspace:FindFirstChild("_WorldOrigin")
                local places = origin and origin:FindFirstChild("Locations")
                local map = workspace:FindFirstChild("Map")
                for _, v in ipairs(isles) do
                    v[3].Text = v[1] .. ": " .. mark((places and places:FindFirstChild(v[1]))
                        or (map and map:FindFirstChild(v[2])))
                end
                local phase = tonumber(Lighting:GetAttribute("MoonPhase"))
                local name = not phase and "?" or phase == 5 and "Full Moon" or phase == 4 and "Next Night" or "Bad Moon"
                moon.Text = "Moon Phase: " .. name .. " | " .. math.floor(Lighting.ClockTime)
            end)
            if getCurrentSea() == 3 and os.clock() >= nextCake then
                nextCake = os.clock() + 20
                pcall(function()
                    local res = getCommF():InvokeServer("CakePrinceSpawner", true)
                    mobs = string.match(tostring(res), "%d+")
                end)
            end
            task.wait(1)
        end
    end)
end)()

questState.SelectTab("Shop")

-- ═══════════ TAB NHÂN VẬT + CÀI ĐẶT FARM ═══════════
;(function()
    I18N.vi.tab_char, I18N.en.tab_char = "Nhân vật", "Character"
    I18N.vi.tab_fset, I18N.en.tab_fset = "Cài đặt farm", "Farm Settings"
    local cfg = getgenv().NghungConfig
    local UIS = game:GetService("UserInputService")
    local tab = makeTab("Character", "tab_char")
    local farm = makeTab("FarmSettings", "tab_fset")
    local paints = {} -- vẽ lại theo cấu hình (đồng bộ với tab cũ)
    local starters = {} -- vòng lặp của từng công tắc

    local function note(vi, en)
        notifyBanner("Banana Otter", L(vi, en), Accent, 4)
    end
    local function txt(vi, en) return function() return L(vi, en) end end
    local function save() pcall(saveConfigNow) end
    local function myParts()
        local c = player.Character
        return c, c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
    end

    -- chạy step khi cfg[key] bật; tắt công tắc thì vòng lặp thoát hẳn
    local gens = {}
    local function loop(key, interval, step, onStop)
        starters[key] = function()
            gens[key] = (gens[key] or 0) + 1
            local mine = gens[key]
            if not cfg[key] then return end
            task.spawn(function()
                while cfg[key] and gens[key] == mine and not unloaded do
                    pcall(step)
                    task.wait(interval)
                end
                if gens[key] == mine and onStop then pcall(onStop) end
            end)
        end
    end

    local function section(page, vi, en)
        local _, lbl = BO.section(page, "")
        onLang(function() lbl.Text = L(vi, en) end)
    end
    local function row(page, title, h, clickable)
        local r = BO.row(page, h or 36, clickable)
        local lbl = BO.label(r, "", 12, Enum.Font.GothamBold, TextMain)
        lbl.Position = UDim2.new(0, 12, 0, 0)
        lbl.Size = UDim2.new(1, -104, 0, h or 36)
        lbl.TextWrapped = true
        onLang(function() lbl.Text = title() end)
        return r, lbl
    end
    local function click(page, title, fn)
        local r = row(page, title, 38)
        local b = Instance.new("TextButton")
        b.AnchorPoint = Vector2.new(1, 0.5)
        b.Position = UDim2.new(1, -7, 0.5, 0)
        b.Size = UDim2.new(0, 80, 0, 26)
        b.BackgroundColor3 = Color3.fromRGB(255, 205, 40)
        b.BorderSizePixel = 0
        b.Text = "Click"
        b.TextColor3 = Color3.fromRGB(24, 20, 8)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 11
        b.Parent = r
        BO.corner(b, 8)
        b.MouseButton1Click:Connect(function() task.spawn(pcall, fn) end)
    end
    local function unsupported(page, title)
        local r = row(page, title, 44)
        local s = BO.label(r, "", 10, Enum.Font.Gotham, TextSub, Enum.TextXAlignment.Right)
        s.AnchorPoint = Vector2.new(1, 0)
        s.Position = UDim2.new(1, -8, 0, 0)
        s.Size = UDim2.new(0, 84, 1, 0)
        s.TextWrapped = true
        onLang(function() s.Text = L("Chưa hỗ trợ", "Not supported") end)
    end
    -- get/set: nguồn trạng thái; desc: dòng mô tả nhỏ
    local function toggle(page, title, get, set, desc)
        local r, lbl = row(page, title, desc and 56 or 36, true)
        if desc then
            lbl.Size = UDim2.new(1, -56, 0, 26)
            local d = BO.label(r, "", 10, Enum.Font.Gotham, TextSub)
            d.Position = UDim2.new(0, 12, 0, 26)
            d.Size = UDim2.new(1, -56, 0, 26)
            d.TextWrapped = true
            onLang(function() d.Text = desc() end)
        end
        local paint = BO.switch(r, get())
        paints[#paints + 1] = function() paint(get()) end
        r.MouseButton1Click:Connect(function()
            set(not get())
            paint(get())
        end)
    end
    local function flag(page, vi, en, key, desc, after)
        toggle(page, txt(vi, en), function() return cfg[key] and true or false end, function(v)
            cfg[key] = v
            save()
            if starters[key] then starters[key]() end
            if after then after(v) end
        end, desc)
    end
    local function select(page, title, value, entries, multi)
        local head = Instance.new("TextButton")
        BO.listButton(head)
        head.Font = Enum.Font.GothamBold
        head.TextXAlignment = Enum.TextXAlignment.Left
        head.Parent = page
        local function paint() head.Text = title() .. " " .. tostring(value()) .. "  ›" end
        paints[#paints + 1] = paint
        onLang(paint)
        head.MouseButton1Click:Connect(function()
            questState.Popup(head, title(), function()
                local out = {}
                for _, e in ipairs(entries()) do
                    local pick = e[2]
                    out[#out + 1] = { e[1], function()
                        pick()
                        paint()
                        if multi then head.Text = string.gsub(head.Text, "  ›$", "  v") end
                    end, chosen = e.chosen, keep = multi, redraw = multi }
                end
                return out
            end)
        end)
        return head
    end
    local function slider(page, title, key, lo, hi)
        local r = BO.row(page, 52, false)
        local lbl = BO.label(r, "", 12, Enum.Font.GothamBold, TextMain)
        lbl.Position = UDim2.new(0, 12, 0, 4)
        lbl.Size = UDim2.new(1, -76, 0, 22)
        lbl.TextTruncate = Enum.TextTruncate.AtEnd
        onLang(function() lbl.Text = title() end)
        local chip = BO.chip(r)
        chip.Position = UDim2.new(1, -8, 0, 15)
        local bar = Instance.new("TextButton")
        bar.Text = ""
        bar.AutoButtonColor = false
        bar.Position = UDim2.new(0, 12, 0, 32)
        bar.Size = UDim2.new(1, -24, 0, 12)
        bar.BackgroundColor3 = BO.C.Line
        bar.BorderSizePixel = 0
        bar.Parent = r
        BO.corner(bar, 6)
        local fill = Instance.new("Frame")
        fill.BackgroundColor3 = Color3.fromRGB(255, 205, 40)
        fill.BorderSizePixel = 0
        fill.Parent = bar
        BO.corner(fill, 6)
        local function paint()
            local v = math.clamp(tonumber(cfg[key]) or lo, lo, hi)
            chip.Text = tostring(v)
            fill.Size = UDim2.new((v - lo) / (hi - lo), 0, 1, 0)
        end
        paints[#paints + 1] = paint
        paint()
        local function setFrom(x)
            local a = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
            cfg[key] = math.floor(lo + (hi - lo) * a + 0.5)
            paint()
        end
        bar.InputBegan:Connect(function(input)
            local t = input.UserInputType
            if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then return end
            page.ScrollingEnabled = false
            setFrom(input.Position.X)
            local move, stop
            move = UIS.InputChanged:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseMovement or i == input then setFrom(i.Position.X) end
            end)
            stop = UIS.InputEnded:Connect(function(i)
                if i == input or i.UserInputType == Enum.UserInputType.MouseButton1 then
                    move:Disconnect()
                    stop:Disconnect()
                    page.ScrollingEnabled = true
                    save()
                end
            end)
        end)
    end

    questState.RefreshBinds = function()
        for _, f in ipairs(paints) do pcall(f) end
        local p = questState.Paint or {}
        for label, key in pairs({ combat_autoclick = "AutoClick", farm_bring = "BringMob",
            race_auto_v3 = "AutoV3", race_auto_v4 = "AutoV4", stats_auto = "AutoStats" }) do
            if p[label] then p[label](cfg[key]) end
        end
        for _, f in ipairs(questState.Binds or {}) do pcall(f) end
    end

    -- ───── bay tới mục tiêu (NPC / đảo): mỗi lúc chỉ một ─────
    local going -- { id, find }
    local goGen = 0
    local function stopGo()
        going = nil
        goGen = goGen + 1
        if questState.Tp and questState.Tp.go then
            questState.Tp = nil
            questState.Release()
        end
    end
    local function goToggle(vi, en, id, find)
        toggle(tab, txt(vi, en), function() return going == id end, function(v)
            stopGo()
            if not v then return end
            going = id
            local mine = goGen
            task.spawn(function()
                local warned = false
                while goGen == mine and not unloaded do
                    local pos, name = find()
                    local _, root = myParts()
                    if not pos then
                        if not warned then warned = true note("Chưa thấy mục tiêu trong server.", "Target not found in this server.") end
                    elseif root and (root.Position - pos).Magnitude > 20 and not (questState.Tp and questState.Tp.flee) then
                        questState.Tp = { name = name, pos = pos, go = true }
                    end
                    task.wait(0.5)
                end
            end)
            questState.RefreshBinds()
        end)
    end

    local function npcList()
        local out, seen = {}, {}
        for _, place in ipairs({ workspace, ReplicatedStorage }) do
            local folder = place:FindFirstChild("NPCs")
            for _, npc in ipairs(folder and folder:GetChildren() or {}) do
                local r = npc:FindFirstChild("HumanoidRootPart")
                if r and not seen[npc.Name] then
                    seen[npc.Name] = true
                    out[#out + 1] = { name = npc.Name, pos = r.Position + Vector3.new(0, 4, 0) }
                end
            end
        end
        table.sort(out, function(a, b) return a.name < b.name end)
        return out
    end
    local function islandList()
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local folder = origin and origin:FindFirstChild("Locations")
        local out, seen = {}, {}
        for _, isl in ipairs(folder and folder:GetChildren() or {}) do
            if isl:IsA("BasePart") and isl.Name ~= "Sea" then
                local name = questState.IslandName(isl, folder)
                if not seen[name] then
                    seen[name] = true
                    out[#out + 1] = { name = name, pos = isl.Position + Vector3.new(0, 60, 0) }
                end
            end
        end
        table.sort(out, function(a, b) return a.name < b.name end)
        return out
    end
    local function special(mapName, locName)
        local map = workspace:FindFirstChild("Map")
        local obj = map and map:FindFirstChild(mapName)
        if not obj then
            local origin = workspace:FindFirstChild("_WorldOrigin")
            local folder = origin and origin:FindFirstChild("Locations")
            obj = folder and folder:FindFirstChild(locName)
        end
        if not obj then return nil end
        local pos = obj:IsA("BasePart") and obj.Position or obj:GetPivot().Position
        return pos + Vector3.new(0, 200, 0), locName
    end

    -- ═════ TAB NHÂN VẬT ═════
    section(tab, "Nhân vật", "Character")
    select(tab, function() return "Language (rejoin to apply):" end,
        function() return cfg.Language == "en" and "English" or "Tiếng Việt" end,
        function()
            local function set(v) cfg.Language = v save() applyLanguage() end
            return { { "Tiếng Việt", function() set("vi") end, chosen = cfg.Language == "vi" },
                { "English", function() set("en") end, chosen = cfg.Language == "en" } }
        end)

    local function stopFly() -- dừng MỌI chức năng đang điều khiển đường bay
        stopGo()
        questState.CancelGen = (questState.CancelGen or 0) + 1
        questState.FarmOffAt = os.clock() -- không cho chức năng khác tự bật lại farm
        for _, f in ipairs(questState.Stoppers or {}) do pcall(f) end
        cfg.AutoFarm, cfg.AutoChest, cfg.FindFruit = false, false, false
        questState.JobFarm, questState.JobChest, questState.FarmStopper = false, false, nil
        questState.AutoBoss, questState.BossPick, questState.Material, questState.Nearest = false, nil, nil, nil
        pcall(function() questState.Hidden.SetFlags(false) end)
        local paint = questState.Paint or {}
        for _, key in ipairs({ "farm_auto", "farm_chest", "fruit_find" }) do
            if paint[key] then paint[key](false) end
        end
        questState.Tp = nil
        questState.Release()
        holdPosition()
        questState.RefreshBinds()
    end
    click(tab, txt("Dừng bay", "Stop flying"), stopFly)

    -- viên nhỏ nền tối viền vàng, kéo đi chỗ khác được
    local stopBtn = Instance.new("TextButton")
    stopBtn.AnchorPoint = Vector2.new(0.5, 0.5)
    stopBtn.Position = UDim2.new(0.72, 0, 0.16, 0)
    stopBtn.Size = UDim2.new(0, 84, 0, 28)
    stopBtn.BackgroundColor3 = Color3.fromRGB(16, 18, 26)
    stopBtn.BackgroundTransparency = 0.2
    stopBtn.BorderSizePixel = 0
    stopBtn.AutoButtonColor = false
    stopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    stopBtn.Font = Enum.Font.GothamBold
    stopBtn.TextSize = 11
    stopBtn.Active = true
    stopBtn.Draggable = true
    stopBtn.Visible = cfg.StopBtn and true or false
    stopBtn.Parent = ScreenGui
    BO.corner(stopBtn, 14)
    BO.stroke(stopBtn, Color3.fromRGB(255, 205, 40), 1.5)
    onLang(function() stopBtn.Text = L("■  Dừng bay", "■  Stop") end)
    local pressedAt
    stopBtn.MouseButton1Down:Connect(function() pressedAt = stopBtn.AbsolutePosition end)
    stopBtn.MouseButton1Click:Connect(function()
        if pressedAt and (stopBtn.AbsolutePosition - pressedAt).Magnitude > 6 then return end -- vừa kéo, không phải bấm
        stopFly()
        stopBtn.Text = L("✓  Đã dừng", "✓  Stopped")
        task.delay(1, function() stopBtn.Text = L("■  Dừng bay", "■  Stop") end)
    end)
    paints[#paints + 1] = function() stopBtn.Visible = cfg.StopBtn and true or false end
    click(tab, txt("Hiện/ẩn nút dừng bay", "Show/hide stop-flying button"), function()
        cfg.StopBtn = not cfg.StopBtn
        stopBtn.Visible = cfg.StopBtn
        save()
    end)
    unsupported(tab, txt("Sửa nút giao diện game", "Edit game UI buttons"))

    local PROFILE = "BananaOtter_Profile.json"
    click(tab, txt("Nạp cài đặt từ file", "Load settings from file"), function()
        if not (isfile and readfile and isfile(PROFILE)) then
            return note("Chưa có file cài đặt đã lưu.", "No saved settings file yet.")
        end
        local data = game:GetService("HttpService"):JSONDecode(readfile(PROFILE))
        for _, key in ipairs(SAVE_KEYS) do
            if data[key] ~= nil and type(data[key]) == type(cfg[key]) then cfg[key] = data[key] end
        end
        -- AutoFarm giữ nguyên công tắc: bật/tắt ở tab Cày cấp
        if questState.FarmSet then questState.FarmSet(cfg.AutoFarm) end
        for _, start in pairs(starters) do start() end
        save()
        applyLanguage()
        questState.RefreshBinds()
        note("Đã nạp cài đặt.", "Settings loaded.")
    end)
    click(tab, txt("Lưu cài đặt ra file", "Save settings to file"), function()
        if not writefile then return note("Executor không hỗ trợ ghi file.", "Your executor cannot write files.") end
        local snap = {}
        for _, key in ipairs(SAVE_KEYS) do snap[key] = cfg[key] end
        writefile(PROFILE, game:GetService("HttpService"):JSONEncode(snap))
        note("Đã lưu cài đặt ra file.", "Settings saved to file.")
    end)

    local invBtnHead
    invBtnHead = select(tab, txt("Hiện vật phẩm", "Show inventory items"), function() return "" end, function()
        local commF = getCommF()
        local list = commF and commF:InvokeServer("getInventory")
        local out = {}
        for _, it in ipairs(type(list) == "table" and list or {}) do
            out[#out + 1] = { tostring(it.Name) .. (it.Count and (" x" .. it.Count) or ""), function() end }
        end
        table.sort(out, function(a, b) return a[1] < b[1] end)
        if #out == 0 then out[1] = { L("Không có dữ liệu", "No data"), function() end } end
        return out
    end)
    click(tab, txt("Mở cửa hàng Trái Ác Quỷ", "Open Devil Fruit shop"), function()
        if not questState.OpenFruitShop then return note("Chưa hỗ trợ.", "Not supported.") end
        questState.SelectTab("Shop")
        questState.OpenFruitShop()
    end)
    unsupported(tab, txt("Mở cửa hàng Trái ở Mirage", "Open Mirage fruit shop"))
    unsupported(tab, txt("Mở danh hiệu", "Open titles"))
    unsupported(tab, txt("Mở màu Haki", "Open Haki colors"))

    local STATS = { "Defense", "Demon Fruit", "Gun", "Melee", "Sword" }
    local function hasStat(s) return table.find(cfg.StatList, s) ~= nil end
    if #cfg.StatList == 0 then cfg.StatList = { cfg.StatPriority } end
    select(tab, function() return "Select Stats:" end,
        function() return table.concat(cfg.StatList, ", ") end,
        function()
            local out = {}
            for _, s in ipairs(STATS) do
                out[#out + 1] = { s, function()
                    local i = table.find(cfg.StatList, s)
                    if not i then table.insert(cfg.StatList, s)
                    elseif #cfg.StatList > 1 then table.remove(cfg.StatList, i) end
                    cfg.StatPriority = cfg.StatList[1]
                    save()
                end, chosen = hasStat(s) }
            end
            return out
        end, true)
    flag(tab, "Tự cộng chỉ số", "Auto add stats", "AutoStats", nil, function() questState.RefreshBinds() end)

    local function setTeam(name)
        local commF = getCommF()
        if commF then task.spawn(pcall, function() commF:InvokeServer("SetTeam", name) end) end
    end
    local function teamEntries(remember)
        return function()
            local out = {}
            for _, t in ipairs({ "Pirates", "Marines" }) do
                out[#out + 1] = { t, function()
                    if remember then cfg.Team = t save() end
                    setTeam(t)
                end }
            end
            return out
        end
    end
    select(tab, function() return "Select Team:" end, function() return cfg.Team end, teamEntries(true))
    select(tab, function() return "Change Team:" end,
        function() return player.Team and player.Team.Name or "" end, teamEntries(false))
    if cfg.Team ~= "" and not player.Team then setTeam(cfg.Team) end

    local noclipWas = false
    loop("Noclip", 0.05, function()
        local char = player.Character
        for _, p in ipairs(char and char:GetDescendants() or {}) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
        noclipWas = true
    end, function()
        if not noclipWas then return end
        noclipWas = false
        local char = player.Character
        for _, n in ipairs({ "HumanoidRootPart", "UpperTorso", "LowerTorso", "Torso", "Head" }) do
            local p = char and char:FindFirstChild(n)
            if p then p.CanCollide = true end
        end
    end)
    flag(tab, "Đi xuyên vật thể", "Noclip", "Noclip")

    local npcPick, islandPick
    local function picker(title, list, get, set)
        select(tab, title, function() local v = get() return v and v.name or "" end, function()
            local out = {}
            for _, item in ipairs(list()) do
                out[#out + 1] = { item.name, function() set(item) end }
            end
            return out
        end)
    end
    picker(function() return "Select Npc:" end, npcList, function() return npcPick end, function(v) npcPick = v end)
    goToggle("Đến NPC", "Go to NPC", "npc", function()
        if npcPick then return npcPick.pos, npcPick.name end
    end)
    picker(function() return "Select Island:" end, islandList, function() return islandPick end, function(v) islandPick = v end)
    goToggle("Đến đảo", "Go to island", "island", function()
        if islandPick then return islandPick.pos, islandPick.name end
    end)
    goToggle("Đến Mirage", "Go to Mirage", "mirage", function() return special("MysticIsland", "Mirage Island") end)
    goToggle("Đến Đảo Tiền Sử", "Go to Prehistoric Island", "prehistoric", function()
        return special("PrehistoricIsland", "Prehistoric Island")
    end)

    -- ═════ TAB CÀI ĐẶT FARM ═════
    section(farm, "Cài đặt farm", "Farm settings")
    local WEAPONS = { "Melee", "Sword", "Gun", "Fruit" }
    select(farm, function() return "Select Weapon:" end, function() return T("weapon_" .. cfg.WeaponType) end, function()
        local out = {}
        for _, w in ipairs(WEAPONS) do
            out[#out + 1] = { T("weapon_" .. w), function() cfg.WeaponType = w save() questState.RefreshBinds() end,
                chosen = cfg.WeaponType == w }
        end
        return out
    end)

    local vimKeys = { "Z", "X", "C", "V" }
    local keyAt = 0
    loop("FruitSkills", 0.6, function()
        if not (cfg.AutoFarm or questState.Hunting) then return end
        local char, root = myParts()
        local tool = char and char:FindFirstChildOfClass("Tool")
        if not (root and tool and tool.ToolTip == "Blox Fruit") then return end
        local folder = workspace:FindFirstChild("Enemies")
        for _, mob in ipairs(folder and folder:GetChildren() or {}) do
            local r = mob:FindFirstChild("HumanoidRootPart")
            local h = mob:FindFirstChildOfClass("Humanoid")
            if r and h and h.Health > 0 and (r.Position - root.Position).Magnitude < 60 then
                keyAt = keyAt % #vimKeys + 1
                local vim = game:GetService("VirtualInputManager")
                local key = Enum.KeyCode[vimKeys[keyAt]]
                vim:SendKeyEvent(true, key, false, game)
                task.wait(0.1)
                vim:SendKeyEvent(false, key, false, game)
                return
            end
        end
    end)
    flag(farm, "Dùng kỹ năng + M1 (Trái Ác Quỷ)", "Use skills + M1 (Devil Fruit)", "FruitSkills")
    flag(farm, "Đánh thêm bằng Trái Ác Quỷ", "Extra attack with Devil Fruit", "FruitExtra")
    flag(farm, "Đánh không hoạt ảnh", "Attack without animation", "NoAnim")
    flag(farm, "Kill Aura chỉ ở núi lửa", "Kill Aura at volcano only", "AuraVolcano")
    slider(farm, txt("Thời gian chờ đánh", "Attack delay"), "AttackDelay", 5, 50)
    flag(farm, "Tự đánh M1", "Auto M1", "AutoClick", nil, function() questState.RefreshBinds() end)
    unsupported(farm, txt("Kill Aura bằng Dragonstorm", "Dragonstorm Kill Aura"))
    unsupported(farm, txt("Kill Aura Dragonstorm nhanh (RỦI RO)", "Fast Dragonstorm Kill Aura (RISKY)"))
    flag(farm, "Tự bật Buso", "Auto Buso", "AutoBuso")
    loop("AutoKen", 5, function()
        local _, _, hum = myParts()
        if hum and hum.Health > 0 then ReplicatedStorage.Remotes.CommE:FireServer("Ken", true) end
    end)
    flag(farm, "Tự bật Ken Haki", "Auto Ken Haki", "AutoKen")
    flag(farm, "Tự bật V4", "Auto V4", "AutoV4", nil, function() questState.RefreshBinds() end)
    flag(farm, "Tự bật kỹ năng tộc V3", "Auto Race V3 ability", "AutoV3", nil, function() questState.RefreshBinds() end)

    -- bay lên cao (né / ít máu / đang cầm trái)
    local fleeSpot, fleeBy = nil, {}
    local function flee(who, on)
        fleeBy[who] = on or nil
        if next(fleeBy) then
            local _, root = myParts()
            if not root then return end
            fleeSpot = fleeSpot or (root.Position + Vector3.new(0, cfg.TpHeightY, 0))
            questState.Tp = { name = L("Chỗ an toàn", "Safe spot"), pos = fleeSpot, hq = true, noPortal = true, flee = true }
        elseif fleeSpot then
            fleeSpot = nil
            if questState.Tp and questState.Tp.flee then questState.Tp = nil end
            questState.PinAt = nil
        end
    end

    local dodgeUntil = 0
    loop("AutoDodge", 0.15, function()
        local _, root = myParts()
        local folder = workspace:FindFirstChild("Enemies")
        for _, mob in ipairs(root and folder and folder:GetChildren() or {}) do
            local r = mob:FindFirstChild("HumanoidRootPart")
            local h = mob:FindFirstChildOfClass("Humanoid")
            local anim = h and h:FindFirstChildOfClass("Animator")
            if r and anim and h.Health > 0 and (r.Position - root.Position).Magnitude < 40 then
                for _, tr in ipairs(anim:GetPlayingAnimationTracks()) do
                    if string.sub(tr.Priority.Name, 1, 6) == "Action" then dodgeUntil = os.clock() + 1 end
                end
            end
        end
        if os.clock() < dodgeUntil then
            if not next(fleeBy) then
                questState.Tp = { name = "Dodge", pos = root.Position + Vector3.new(0, fleeSpot and 0 or 40, 0), hq = true, noPortal = true, dodge = true }
                dodgeUntil = 0
            end
        end
    end, function()
        if questState.Tp and questState.Tp.dodge then questState.Tp = nil end
    end)
    flag(farm, "Tự né kỹ năng của quái", "Auto dodge mob skills", "AutoDodge")

    local lowNow = false
    loop("LowHpFly", 0.3, function()
        local _, _, hum = myParts()
        if not hum or hum.Health <= 0 then lowNow = false flee("hp", false) return end
        local pct = hum.Health / math.max(hum.MaxHealth, 1) * 100
        if pct <= cfg.LowHpPct then lowNow = true
        elseif pct >= math.min(cfg.LowHpPct + 20, 99) then lowNow = false end
        flee("hp", lowNow)
    end, function() lowNow = false flee("hp", false) end)
    flag(farm, "Bay lên cao khi ít máu", "Fly up when low health", "LowHpFly")
    slider(farm, txt("% máu người chơi", "Player health %"), "LowHpPct", 10, 90)
    slider(farm, txt("Độ cao dịch chuyển Y", "Teleport height Y"), "TpHeightY", 100, 2000)
    loop("SafeItem", 0.5, function()
        local char = player.Character
        local holding = false
        for _, t in ipairs(char and char:GetChildren() or {}) do
            if t:IsA("Tool") and string.find(t.Name, "Fruit", 1, true) and t.ToolTip ~= "Blox Fruit" then holding = true end
        end
        flee("item", holding)
    end, function() flee("item", false) end)
    flag(farm, "Bay đến chỗ an toàn khi có vật phẩm", "Fly to safety when holding an item", "SafeItem")

    flag(farm, "Dùng Portal dịch chuyển", "Use Portal to travel", "UsePortal")
    flag(farm, "Use Castle Gates", "Use Castle Gates", "CastleGates",
        txt("Dùng cổng Lâu Đài Biển để đi nhanh hơn", "Use the Sea Castle gates to move faster"))
    unsupported(farm, txt("Dùng dịch chuyển về nhà", "Use home teleport"))
    slider(farm, txt("Số quái cần gom", "Mobs to gather"), "BringCount", 1, 10)
    flag(farm, "Gom quái", "Bring mobs", "BringMob", nil, function() questState.RefreshBinds() end)
    local hint = BO.label(farm, "", 11, Enum.Font.Gotham, TextSub, Enum.TextXAlignment.Center)
    hint.Size = UDim2.new(1, -4, 0, 34)
    hint.TextWrapped = true
    onLang(function()
        hint.Text = L("Tốc độ bay cố định 190 (tự giảm khi bị kéo về).", "Flight speed fixed at 190 (slows automatically when pulled back).")
    end)
    flag(farm, "Bay nhanh (rủi ro)", "Fast flight (risky)", "FastFly")
    slider(farm, txt("Tốc độ bay nhanh", "Fast flight speed"), "FastFlySpeed", 200, 500)

    -- ── Đổi máy chủ ──
    section(farm, "Đổi máy chủ", "Server hop")
    local function servers()
        local remote = ReplicatedStorage:FindFirstChild("__ServerBrowser")
        local out = {}
        if not remote then return out, nil end
        for page = 1, 5 do
            local ok, list = pcall(function() return remote:InvokeServer(page) end)
            if ok and type(list) == "table" then
                for id, v in pairs(list) do
                    if type(v) == "table" then out[#out + 1] = { id = id, count = tonumber(v.Count), region = v.Region } end
                end
            end
        end
        return out, remote
    end
    select(farm, function() return "Select Region to Hop:" end, function() return cfg.HopRegion end, function()
        local seen, out = { Any = true }, {}
        for _, s in ipairs((servers())) do
            if type(s.region) == "string" then seen[s.region] = true end
        end
        for name in pairs(seen) do
            out[#out + 1] = { name, function() cfg.HopRegion = name save() end, chosen = cfg.HopRegion == name }
        end
        table.sort(out, function(a, b) return a[1] < b[1] end)
        return out
    end)
    slider(farm, txt("Thời gian đổi máy chủ", "Server hop delay"), "HopDelay", 5, 120)
    local function hopNow()
        if cfg.HopRegion == "Any" then
            game:GetService("TeleportService"):Teleport(game.PlaceId, player)
            return
        end
        local list, remote = servers()
        local good = {}
        for _, s in ipairs(list) do
            if s.region == cfg.HopRegion and s.id ~= game.JobId and s.count and s.count < 12 then good[#good + 1] = s end
        end
        if remote and #good > 0 then
            remote:InvokeServer("teleport", good[math.random(#good)].id)
        else
            note("Không tìm được server ở khu vực đã chọn.", "No server found in that region.")
        end
    end
    local hopAt
    loop("RandomHop", 0.5, function()
        hopAt = hopAt or (os.clock() + cfg.HopDelay)
        if os.clock() >= hopAt then
            hopAt = nil
            hopNow()
        end
    end, function() hopAt = nil end)
    flag(farm, "Đổi máy chủ ngẫu nhiên (không dùng Web API)", "Random server hop (no Web API)", "RandomHop",
        nil, function() hopAt = nil end)
    unsupported(farm, function() return "Random Hop For" end)

    section(farm, "Farm Tyrant", "Farm Tyrant")
    unsupported(farm, txt("Dùng Cannon phá bình", "Use Cannon to break jars"))
    section(farm, "Sea Beast (Tộc V2-V3 / Yoru V3)", "Sea Beast (Race V2-V3 / Yoru V3)")
    unsupported(farm, txt("Bỏ qua Ship Raid ở Biển 2", "Skip Ship Raid in Sea 2"))

    for _, start in pairs(starters) do start() end
end)()

task.spawn(function()
    while task.wait(0.8) do
        if getgenv().NghungConfig.AutoStats then
            local pts = getStatPoints()
            local commF = getCommF()
            if pts > 0 and commF then
                pcall(function()
                    local c = getgenv().NghungConfig
                    local list = #c.StatList > 0 and c.StatList or { c.StatPriority }
                    local each = math.max(1, math.floor(math.min(pts, c.StatAmount) / #list))
                    for _, stat in ipairs(list) do commF:InvokeServer("AddPoint", stat, each) end
                end)
            end
        end
    end
end)

task.spawn(function()
    while task.wait(12) do
        if getgenv().NghungConfig.AutoRandomFruit and os.clock() >= (questState.RfNextAt or 0) then
            local ok, msg = tryRandomFruit()
            if ok then
                StatusBar.Text = T("status_autorf", msg)
                notifyBanner(T("fruit_random"), msg, Accent, 4.5)
            else
                questState.RfNextAt = math.max(questState.RfNextAt or 0, os.clock() + 300)
            end
        end
    end
end)

-- ═══════════ DÒ TOẠ ĐỘ THẬT CỦA NPC / MOB (chống lệch toạ độ cứng của đảo) ═══════════
-- Thứ tự tin cậy:
--   NPC : vị trí đã học (nhận nhiệm vụ thành công) → NPC thật trong workspace.NPCs gần toạ độ cứng → toạ độ cứng
--   Mob : điểm hồi sinh thật (_WorldOrigin.EnemySpawns) → toạ độ cứng
-- Nếu toạ độ mob cứng sai (tới nơi mà không thấy mob) thì "geoBad": bay tới NPC nhiệm vụ rồi dò mob quanh đó.
questState.Geo = { bad = {}, cache = {}, pick = {}, fail = {} }
getgenv().BO_LearnedNPC = getgenv().BO_LearnedNPC or {}
do
    local G = questState.Geo
    local learned = getgenv().BO_LearnedNPC

    local function cleanName(n)
        n = string.lower(n)
        n = string.gsub(n, "%s*%[.-%]%s*", "")
        n = string.gsub(n, "%s*%(.-%)%s*", "")
        n = string.gsub(n, "%s*%d+$", "")
        n = string.gsub(n, "^%s+", "")
        n = string.gsub(n, "%s+$", "")
        return n
    end

    local function modelPos(m)
        if m:IsA("BasePart") then return m.Position end
        local part = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Head") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
        return part and part.Position or nil
    end

    getgenv().BO_LearnedMob = getgenv().BO_LearnedMob or {}
    local learnedMob = getgenv().BO_LearnedMob

    -- khớp tên: chính xác trước; nếu không có điểm nào khớp thì khớp "chứa nguyên từ"
    local function nameHit(want, raw, loose)
        local n = cleanName(raw)
        if not loose then return want[n] == true end
        if #n < 4 then return false end
        for w in pairs(want) do
            if #w >= 4 and string.find(" " .. n .. " ", " " .. w .. " ", 1, true) then return true end
        end
        return false
    end

    local function collectLive(want, loose)
        local list = {}
        local en = workspace:FindFirstChild("Enemies")
        for _, m in ipairs(en and en:GetChildren() or {}) do
            local hum = m:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and nameHit(want, m.Name, loose) then
                local pos = modelPos(m)
                if pos and pos.Y > -500 then list[#list + 1] = pos end
            end
        end
        return list
    end

    local function collectSpawns(want, loose)
        local list = {}
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local folder = origin and origin:FindFirstChild("EnemySpawns")
        for _, sp in ipairs(folder and folder:GetChildren() or {}) do
            if nameHit(want, sp.Name, loose) then
                local pos = modelPos(sp)
                if pos then list[#list + 1] = pos end
            end
        end
        return list
    end

    -- thứ tự neo: quái đang sống thật → điểm hồi sinh (EnemySpawns); mỗi nguồn chọn cụm GẦN NPC/đảo nhiệm vụ nhất
    local function spawnCluster(patterns, refPos, npcPos)
        local want = {}
        for _, pat in ipairs(patterns) do want[cleanName(pat)] = true end
        local list, src = collectLive(want, false), "live"
        if #list == 0 then list, src = collectSpawns(want, false), "spawn" end
        if #list == 0 then list, src = collectLive(want, true), "live" end
        if #list == 0 then list, src = collectSpawns(want, true), "spawn" end
        if #list == 0 then return nil end
        local ref = npcPos -- NPC đã học là chuẩn nhất
        if not ref then
            local ch = player.Character
            local r = ch and ch:FindFirstChild("HumanoidRootPart")
            local nearest = math.huge
            for _, pos in ipairs(list) do nearest = math.min(nearest, (pos - refPos).Magnitude) end
            ref = (nearest <= 2500) and refPos or (r and r.Position or refPos) -- toạ độ cứng lệch xa thì lấy theo người chơi
        end
        local seed, best = nil, math.huge
        for _, pos in ipairs(list) do
            local d = (pos - ref).Magnitude
            if d < best then seed, best = pos, d end
        end
        local sum, n = Vector3.zero, 0
        for _, pos in ipairs(list) do
            if (pos - seed).Magnitude <= 350 then
                sum += pos
                n += 1
            end
        end
        return sum / n, src
    end

    -- không biết quái ở đâu: ghé NPC nhiệm vụ trước, rồi toạ độ cũ, rồi lần lượt các đảo gần đó (mỗi chỗ 12 giây để quái kịp hồi sinh)
    function G.sweepPos(origin, extra)
        local pts = { origin }
        if extra then pts[#pts + 1] = extra end
        local o = workspace:FindFirstChild("_WorldOrigin")
        local f = o and o:FindFirstChild("Locations")
        local isl = {}
        for _, l in ipairs(f and f:GetChildren() or {}) do
            if l:IsA("BasePart") and l.Name ~= "Sea" and math.abs(l.Position.Y - origin.Y) < 800 then
                local flat = Vector3.new(l.Position.X, origin.Y, l.Position.Z) -- giữ độ cao của NPC, tránh bay sát mặt biển dưới đảo
                local dist = (flat - origin).Magnitude
                if dist > 300 and dist <= 1500 then isl[#isl + 1] = flat end -- chỉ đảo kề bên, không bay ra biển xa
            end
        end
        table.sort(isl, function(a, b) return (a - origin).Magnitude < (b - origin).Magnitude end)
        for i = 1, math.min(#isl, 3) do pts[#pts + 1] = isl[i] end
        if G.sweepOrigin ~= origin then
            G.sweepOrigin, G.sweepI, G.sweepAt = origin, 1, os.clock()
        end
        if os.clock() - G.sweepAt > 12 then
            G.sweepAt = os.clock()
            G.sweepI = G.sweepI % #pts + 1
        end
        return pts[math.min(G.sweepI, #pts)]
    end

    local function npcCandidates(q)
        local out = {}
        local function add(pos)
            for _, o in ipairs(out) do
                if (o - pos).Magnitude < 8 then return end
            end
            out[#out + 1] = pos
        end
        local folder = workspace:FindFirstChild("NPCs")
        if q.Exact then
            learned[q.QuestName] = nil
            local found = false
            if q.NPCName then
                local want, best, bestD = string.lower(q.NPCName), nil, 600
                for _, place in ipairs({ workspace, ReplicatedStorage }) do
                    local f = place:FindFirstChild("NPCs")
                    for _, m in ipairs(f and f:GetChildren() or {}) do
                        local p = string.find(string.lower(m.Name), want, 1, true) and modelPos(m)
                        if p and (p - q.NPCPos).Magnitude < bestD then best, bestD = p, (p - q.NPCPos).Magnitude end
                    end
                end
                if best then add(best) found = true end
            end
            if not found and os.clock() - (G.streamAt or -100) > 5 then
                G.streamAt = os.clock()
                task.spawn(function() pcall(function() player:RequestStreamAroundAsync(q.NPCPos) end) end)
            end
            add(q.NPCPos)
            if q.NPCAlt then add(q.NPCAlt) end
            return out, true
        end
        if q.NPCName then
            -- NPC có tên cố định: chỉ đứng đúng NPC đó, không dùng vị trí "đã học" cũ (có thể là NPC khác)
            learned[q.QuestName] = nil
            local want, best, bestD = string.lower(q.NPCName), nil, math.huge
            for _, m in ipairs(folder and folder:GetChildren() or {}) do
                local p = modelPos(m)
                if p and string.find(string.lower(m.Name), want, 1, true) then
                    local d = (p - q.NPCPos).Magnitude
                    if d < bestD then best, bestD = p, d end
                end
            end
            if best then add(best) end
            add(q.NPCPos) -- chưa load NPC (StreamingEnabled) thì bay tới khu vực này trước
            return out, best ~= nil
        end
        if learned[q.QuestName] then add(learned[q.QuestName]) end
        if folder then
            local kw = string.gsub(string.lower(q.QuestName), "quest.*$", "")
            kw = string.gsub(kw, "%d+$", "")
            local scored = {}
            for _, m in ipairs(folder:GetChildren()) do
                local pos = modelPos(m)
                if pos then
                    local d = (pos - (q.MobRef or q.NPCPos)).Magnitude
                    local byName = (#kw >= 3 and string.find(string.lower(m.Name), kw, 1, true)) and 1 or 0
                    scored[#scored + 1] = { pos = pos, d = d, nm = byName }
                end
            end
            table.sort(scored, function(a, b)
                if a.nm ~= b.nm then return a.nm > b.nm end
                return a.d < b.d
            end)
            for i = 1, math.min(#scored, 8) do add(scored[i].pos) end
        end
        add(q.NPCPos)
        return out
    end

    -- trả về { key, npc, npcCount, mob, mobSrc }
    function G.resolve(q)
        local key = q.QuestName .. tostring(q.QuestIndex)
        local now = os.clock()
        local c = G.cache[key]
        if c and now - c.t < 4 then return c end
        if q.NPCName then learned[q.QuestName] = nil end
        local mob, src = spawnCluster(q.Enemies, q.MobPos, learned[q.QuestName])
        if not mob then
            if learnedMob[key] then mob, src = learnedMob[key], "learned"
            else mob, src = q.MobPos, "static" end
        end
        q.MobRef = mob -- NPC thật nằm gần chỗ quái thật, không phải gần toạ độ cứng cũ
        local cands, npcFound = npcCandidates(q)
        local idx = ((G.pick[q.QuestName] or 1) - 1) % #cands + 1
        local npc = cands[idx]
        c = { t = now, key = key, npc = npc, npcCount = #cands, mob = mob, mobSrc = src, npcFound = npcFound }
        G.cache[key] = c
        return c
    end

    -- gọi sau mỗi lần StartQuest: thử lần lượt NPC khác nếu nhận mãi không được
    function G.onAcceptTry(q, geo)
        questState.PendingLearn, questState.PendingLearnPos = q.QuestName, geo.npc
        local n = (G.fail[q.QuestName] or 0) + 1
        G.fail[q.QuestName] = n
        if n >= 2 and geo.npcCount > 1 then
            G.fail[q.QuestName] = 0
            G.pick[q.QuestName] = (G.pick[q.QuestName] or 1) + 1
            G.cache = {}
        end
    end

    -- gọi khi nhiệm vụ đã nhận thành công: nhớ vị trí NPC thật
    function G.onAccepted(q)
        -- lần đầu nhận nhiệm vụ ở mỗi Sea: tự xuất toàn bộ toạ độ (đảo, NPC, điểm quái, rương) ra file + clipboard
        local dumped = getgenv().BO_GeoDumped
        if not dumped then dumped = {} getgenv().BO_GeoDumped = dumped end
        -- (đã tắt tự xuất toạ độ: chỉ xuất khi bạn bấm nút "Xuất toạ độ game")
        if questState.PendingLearn == q.QuestName and questState.PendingLearnPos and not q.NPCName then
            learned[q.QuestName] = questState.PendingLearnPos
            G.fail[q.QuestName] = 0
            questState.PendingLearn, questState.PendingLearnPos = nil, nil
        end
    end

    -- xuất toạ độ thật của game (điểm hồi sinh quái, NPC, đảo, rương) để cập nhật bảng toạ độ cứng
    function questState.GeoDump(q)
        local lines = {}
        local function add(t) lines[#lines + 1] = t end
        local function vec(p) return string.format("Vector3.new(%d, %d, %d)", math.floor(p.X + 0.5), math.floor(p.Y + 0.5), math.floor(p.Z + 0.5)) end
        local ch = player.Character
        local r = ch and ch:FindFirstChild("HumanoidRootPart")
        add("-- Banana Otter geo dump | PlaceId " .. tostring(game.PlaceId) .. " | " .. tostring(game.JobId))
        if r then add("-- PLAYER " .. vec(r.Position)) end

        local origin = workspace:FindFirstChild("_WorldOrigin")
        local sp = origin and origin:FindFirstChild("EnemySpawns")
        local groups, order = {}, {}
        for _, x in ipairs(sp and sp:GetChildren() or {}) do
            local pos = modelPos(x)
            if pos then
                local n = cleanName(x.Name)
                if not groups[n] then groups[n] = {} order[#order + 1] = n end
                table.insert(groups[n], pos)
            end
        end
        table.sort(order)
        add("-- MOB SPAWN CLUSTERS (tên | tâm cụm | số điểm)")
        for _, n in ipairs(order) do
            local list = groups[n]
            while #list > 0 do
                local seed = list[1]
                local sum, cnt, rest = Vector3.zero, 0, {}
                for _, pos in ipairs(list) do
                    if (pos - seed).Magnitude <= 350 then
                        sum += pos
                        cnt += 1
                    else
                        rest[#rest + 1] = pos
                    end
                end
                add(string.format("MOB | %s | %s | %d", n, vec(sum / cnt), cnt))
                list = rest
            end
        end

        add("-- NPC")
        local npcs = workspace:FindFirstChild("NPCs")
        for _, m in ipairs(npcs and npcs:GetChildren() or {}) do
            local pos = modelPos(m)
            if pos then add(string.format("NPC | %s | %s", m.Name, vec(pos))) end
        end

        add("-- ISLAND (dán thẳng vào bảng IslandsData)")
        local loc = origin and origin:FindFirstChild("Locations")
        for _, isl in ipairs(loc and loc:GetChildren() or {}) do
            if isl:IsA("BasePart") then add(string.format('{ Name = "%s", Pos = %s },', isl.Name, vec(isl.Position))) end
        end

        add("-- CHEST")
        local cn = 0
        for _, o in ipairs(workspace:GetDescendants()) do
            if o:IsA("BasePart") and string.match(o.Name, "^Chest%d") then
                cn += 1
                if cn <= 60 then add(string.format("CHEST | %s | %s", o.Name, vec(o.Position))) end
            end
        end

        add("-- QUEST đang nhận")
        local lv = player:FindFirstChild("Data") and player.Data:FindFirstChild("Level")
        if lv then add("-- Level " .. tostring(lv.Value)) end
        if q then
            local npc = learned[q.QuestName]
            add(string.format("QUEST | %s | idx %s | NPC thật %s | NPC cũ %s | mob cũ %s", q.QuestName, tostring(q.QuestIndex),
                npc and vec(npc) or "?", vec(q.NPCPos), vec(q.MobPos)))
            local want = {}
            for _, pat in ipairs(q.Enemies) do want[cleanName(pat)] = true end
            local live = collectLive(want, false)
            for i = 1, math.min(#live, 10) do add("QUEST_MOB_LIVE | " .. vec(live[i])) end
        end

        local txt = table.concat(lines, "\n")
        if writefile then
            pcall(writefile, "BananaOtter_Geo_dump.txt", txt)
            pcall(writefile, "BananaOtter_Geo_" .. tostring(game.PlaceId) .. ".txt", txt) -- mỗi Sea một file
        end
        if setclipboard then pcall(setclipboard, txt) end
        print(txt)
    end
end

local activeMobList = {}
local primaryMob = nil
local farmCenter = nil
local patrolIdx, patrolRestUntil = 1, 0
do
    local extra = { "Thunder God", "Wysper", "Ice Admiral", "Magma Admiral", "Fishman Lord", "Warden", "Chief Warden", "Swan", "Vice Admiral", "Gorilla King", "Bobby", "Yeti", "Cyborg", "Saber Expert", "The Saw", "Greybeard", "Mob Leader", "Don Swan", "Cursed Captain", "Darkbeard", "Order",
        "Soul Reaper", "rip_indra", "Dough King", "Cake Prince", "Longma", "Awakened Ice Admiral", "Tide Keeper" }
    local quests
    local function questModule()
        if quests == nil then
            local ok, m = pcall(function() return require(ReplicatedStorage.Quests) end)
            quests = (ok and type(m) == "table") and m or false
        end
        return quests or {}
    end
    local function clean(n) return (string.gsub(n, "%s*%[.*", "")) end

    local function bossNames()
        local set = {}
        for _, n in ipairs(extra) do set[n] = true end
        for _, list in pairs(questModule()) do
            for _, info in pairs(list) do
                for mob, count in pairs(type(info) == "table" and info.Task or {}) do
                    if count == 1 then set[mob] = true end
                end
            end
        end
        return set
    end

    -- boss đang sống trong server: { tên = model }
    function questState.Bosses()
        local names, found = bossNames(), {}
        local enemies = workspace:FindFirstChild("Enemies")
        for _, box in ipairs({ enemies or workspace, ReplicatedStorage }) do
            for _, m in ipairs(box:GetChildren()) do
                local hum = m:IsA("Model") and m:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 and m:FindFirstChild("HumanoidRootPart")
                    and (names[clean(m.Name)] or string.find(m.Name, "[Boss]", 1, true)
                        or (questState.Hidden and questState.Hidden.IsBoss and questState.Hidden.IsBoss(m.Name))) then
                    found[clean(m.Name)] = found[clean(m.Name)] or m
                    if m:IsDescendantOf(workspace) then
                        getgenv().BO_LearnedBoss = getgenv().BO_LearnedBoss or {}
                        getgenv().BO_LearnedBoss[clean(m.Name)] = m.HumanoidRootPart.Position
                    end
                end
            end
        end
        return found
    end

    -- đủ cấp và boss của đảo đang sống thì đổi sang nhiệm vụ boss
    function questState.BossQuest(q, level)
        local list = q and questModule()[q.QuestName]
        if not list then return q end
        local alive = questState.Bosses()
        -- boss vừa bị hạ: bỏ qua bản còn sót lại để quay về nhiệm vụ quái thường
        questState.BossDead = questState.BossDead or {}
        local last = questState.LastBoss
        if last then
            local hum = last.model:FindFirstChildOfClass("Humanoid")
            if not last.model.Parent or not hum or hum.Health <= 0 then
                questState.BossDead[last.name] = { at = os.clock(), model = last.model }
                questState.LastBoss = nil
            end
        end
        for name, d in pairs(questState.BossDead) do
            local m = alive[name]
            if m and m:IsDescendantOf(workspace) then
                questState.BossDead[name] = nil -- boss hồi sinh: đánh tiếp
            elseif m and (m == d.model or os.clock() - d.at < 120) then
                alive[name] = nil
            end
        end
        for index, info in pairs(list) do
            for mob, count in pairs(info.Task or {}) do
                if count == 1 and level >= (info.LevelReq or math.huge) and alive[mob]
                    and not (mob == "Ice Admiral" and level < 700) then
                    questState.LastBoss = { name = mob, model = alive[mob] }
                    return { QuestName = q.QuestName, QuestIndex = index, Enemies = { mob },
                             NPCPos = q.NPCPos, NPCName = q.NPCName, Exact = q.Exact, MobPos = q.MobPos, Boss = alive[mob] }
                end
            end
        end
        return q
    end

    questState.Materials = {
        [1] = { { "Leather / Scrap Metal", { "Pirate", "Brute" } }, { "Magma Ore", { "Military Soldier", "Military Spy" } },
                { "Fish Tail", { "Fishman Warrior", "Fishman Commando" } }, { "Angel Wings", { "God's Guard", "Shanda", "Royal Squad", "Royal Soldier" } } },
        [2] = { { "Radioactive Material", { "Factory Staff" } }, { "Mystic Droplet", { "Sea Soldier", "Water Fighter" } },
                { "Magma Ore", { "Magma Ninja", "Lava Pirate" } }, { "Vampire Fang", { "Vampire" } },
                { "Ectoplasm", { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" } } },
        [3] = { { "Fish Tail", { "Fishman Raider", "Fishman Captain" } }, { "Dragon Scale", { "Dragon Crew Warrior", "Dragon Crew Archer" } },
                { "Mini Tusk", { "Mythological Pirate" } }, { "Gunpowder", { "Pistol Billionaire" } },
                { "Conjured Cocoa", { "Cocoa Warrior", "Chocolate Bar Battler" } }, { "Demonic Wisp", { "Demonic Soul" } },
                { "Scrap Metal", { "Jungle Pirate", "Forest Pirate" } } },
    }

    -- chỗ boss hồi sinh: EnemySpawns → chỗ đã thấy boss thật → toạ độ dự phòng
    local BOSS_FALLBACK = {
    }
    function questState.BossSpawn(name)
        local want, pts = string.lower(clean(name)), {}
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local folder = origin and origin:FindFirstChild("EnemySpawns")
        for _, sp in ipairs(folder and folder:GetChildren() or {}) do
            if string.lower(clean(sp.Name)) == want then
                local ok, cf = pcall(function() return sp:GetPivot() end)
                if ok then pts[#pts + 1] = cf.Position end
            end
        end
        local learnedB = getgenv().BO_LearnedBoss and getgenv().BO_LearnedBoss[clean(name)]
        if learnedB then pts[#pts + 1] = learnedB end
        if BOSS_FALLBACK[name] then pts[#pts + 1] = BOSS_FALLBACK[name] end
        if #pts == 0 then return nil end
        return pts[(math.floor(os.clock() / 15) % #pts) + 1] -- nhiều điểm thì đổi chỗ mỗi 15 giây
    end

    -- ═══ BAY BAO QUÁT: đi qua mọi điểm quái sinh của khu ═══
    local seen, cache, walk = {}, {}, {}
    local function cname(n)
        return (string.lower(n):gsub("%s*%[.-%]", ""):gsub("%s*%(.-%)", ""):gsub("%s*%d+$", ""))
    end
    local function addPoint(list, p)
        for _, o in ipairs(list) do
            if (o - p).Magnitude < 70 then return end
        end
        list[#list + 1] = p
    end

    -- trả về: danh sách điểm, có điểm thật hay không, bán kính tính từ anchor
    function questState.Coverage(names, anchor, key)
        local c = cache[key]
        if c and os.clock() - c.at < 2 and (c.anchor - anchor).Magnitude < 50 then
            return c.points, c.real, c.radius
        end
        local want = {}
        for _, n in ipairs(names) do want[cname(n)] = true end
        seen[key] = seen[key] or {}
        local points = {}
        local origin = workspace:FindFirstChild("_WorldOrigin")
        for _, folder in ipairs({ origin and origin:FindFirstChild("EnemySpawns") or false,
                                  workspace:FindFirstChild("Enemies") or false }) do
            for _, m in ipairs(folder and folder:GetChildren() or {}) do
                if want[cname(m.Name)] then
                    local pos = m:IsA("BasePart") and m.Position or (m:IsA("Model") and m:GetPivot().Position)
                    if pos and pos.Y > -500 and (pos - anchor).Magnitude < 2000 then
                        if folder.Name == "Enemies" then addPoint(seen[key], pos) else addPoint(points, pos) end
                    end
                end
            end
        end
        for _, p in ipairs(seen[key]) do
            if (p - anchor).Magnitude < 2000 then addPoint(points, p) end
        end
        if #points == 0 then -- toạ độ cũ lệch: lấy điểm sinh thật ở bất cứ đâu
            for _, m in ipairs(origin and origin:FindFirstChild("EnemySpawns") and origin.EnemySpawns:GetChildren() or {}) do
                if want[cname(m.Name)] and (m:IsA("BasePart") or m:IsA("Model")) then
                    addPoint(points, m:IsA("BasePart") and m.Position or m:GetPivot().Position)
                end
            end
        end
        local real = #points > 0
        if #points < 3 then -- ít điểm quá: thêm vòng 6 hướng cho phủ hết khu
            local center = points[1] or anchor
            addPoint(points, center)
            for i = 0, 5 do
                local a = i * math.pi / 3
                addPoint(points, center + Vector3.new(math.cos(a) * 130, 0, math.sin(a) * 130))
            end
        end
        local radius = 0
        for _, p in ipairs(points) do radius = math.max(radius, (p - anchor).Magnitude) end
        cache[key] = { at = os.clock(), anchor = anchor, points = points, real = real, radius = radius }
        return points, real, radius
    end

    -- điểm cần bay tới tiếp theo (gần nhất chưa ghé); nil = đang dừng nghỉ ở một điểm
    function questState.ResetWalk()
        for k in pairs(walk) do walk[k] = nil end
    end
    function questState.CoverNext(points, key, myPos, height)
        local now = os.clock()
        local w = walk[key]
        if not w then w = { visited = {}, rest = 0 } walk[key] = w end
        local up = Vector3.new(0, height, 0)
        if w.cur then
            local d = (myPos - (w.cur + up)).Magnitude
            if d > 150 then w.since = now end
            if d < 12 or now - w.since > 15 then
                table.insert(w.visited, w.cur)
                w.cur, w.rest = nil, now + 0.6
            end
        end
        if now < w.rest then return nil end
        if not w.cur then
            local function pick()
                local best, bd
                for _, p in ipairs(points) do
                    local done = false
                    for _, v in ipairs(w.visited) do
                        if (v - p).Magnitude < 35 then done = true break end
                    end
                    local d = (p + up - myPos).Magnitude
                    if not done and (not bd or d < bd) then best, bd = p, d end
                end
                return best
            end
            w.cur = pick()
            if not w.cur then -- đã đi hết một vòng: làm vòng mới
                w.visited = { w.last }
                w.cur = pick() or points[1]
            end
            w.last, w.since = w.cur, now
        end
        return w.cur + up
    end

    -- chỗ quái sinh ra, lấy từ bảng nhiệm vụ của script
    function questState.SpawnOf(names, seaNum)
        for level = 1, 2800, 5 do
            local d = getQuestData(level, seaNum)
            if d and table.find(names, d.Enemies[1]) then return d.MobPos end
        end
        return nil
    end
end

-- ═══════════ HIDDEN QUEST · Nhiệm vụ ẩn (Update 30) · chỉ chạy ở Sea 1 ═══════════
-- Bay: dùng chung questState.Tp của hub. Đánh boss: đi qua questState.BossPick → huntStep (có Fast Attack, noclip).
do
  local __okHQ, __errHQ = pcall(function() -- hàm riêng: tránh vượt giới hạn 200 biến local của chunk chính
    local HQ = questState.Hidden
    local StarterGui = game:GetService("StarterGui")
    local SEA1_ID = 2753915549
    local Plrs = game:GetService("Players")

    local function onSea1() return (getCurrentSea()) == 1 end
    local function lower(s) return string.lower(tostring(s or "")) end
    local function hrp()
        local c = player.Character
        return c and c:FindFirstChild("HumanoidRootPart")
    end
    local function status(text)
        HQ.StatusText = text
        if HQ.StatusLbl then HQ.StatusLbl.Text = text end
    end
    -- còn việc để làm thì mới cho bay (goTo tự huỷ khi tất cả tắt)
    local function active()
        return onSea1() and (HQ.Chain or HQ.Master or HQ.Scan or HQ.Executing ~= nil)
    end

    function HQ.SeaNotice()
        local now = os.clock()
        if HQ.LastSeaNotice and now - HQ.LastSeaNotice < 3 then return end
        HQ.LastSeaNotice = now
        local msg = L("Sea này chưa hỗ trợ nhiệm vụ ẩn mới! Vui lòng quay về Sea 1 để sử dụng.", "This sea does not support the new hidden quest yet! Please return to Sea 1 to use it.")
        notifyBanner("Banana Otter", msg, Color3.fromRGB(255, 112, 125), 8, true)
        status(T("hid_st_sea"))
    end

    -- boss thức tỉnh: tên chứa "awakened" (+ danh sách HQ.ExtraBoss do bạn tự thêm, viết thường)
    function HQ.IsBoss(name)
        local l = lower(name)
        if string.find(l, "awakened", 1, true) then return true end
        for _, extra in ipairs(HQ.ExtraBoss) do
            if string.find(l, lower(extra), 1, true) then return true end
        end
        return false
    end

    ------------------------------------------------------------------ bay
    local function goTo(pos, name)
        questState.Tp = { name = name, pos = pos, hq = true }
        local t0 = os.clock()
        while os.clock() - t0 < 90 do
            local tp = questState.Tp
            if not tp or not tp.hq or tp.pos ~= pos then break end
            if HQ.Picked or HQ.Pending or not active() then break end
            task.wait(0.25)
        end
        local tp = questState.Tp
        if tp and tp.hq and tp.pos == pos then
            questState.Tp = nil
            holdPosition()
        end
        local r = hrp()
        return r ~= nil and (r.Position - pos).Magnitude < 40
    end

    ------------------------------------------------------------------ tương tác
    -- từ khoá nguy hiểm: shop, đổi Sea, thuyền, raid… tuyệt đối không bấm tự động
    local BAD = { "dealer", "shop", "buy", "raid", "sell", "trade", "fruit", "travel", "teleport",
        "portal", "boat", "sail", "detective", "captain", "wanted", "poster", "bounty" }
    local function isBad(...)
        for i = 1, select("#", ...) do
            local l = lower((select(i, ...)))
            for _, w in ipairs(BAD) do
                if string.find(l, w, 1, true) then return true end
            end
        end
        return false
    end

    local function firePrompt(pp)
        pcall(function() pp.HoldDuration = 0 end)
        pcall(function() pp.RequiresLineOfSight = false end)
        if fireproximityprompt then
            pcall(fireproximityprompt, pp)
        else
            pcall(function()
                pp:InputHoldBegin()
                task.wait(0.05)
                pp:InputHoldEnd()
            end)
        end
    end

    local function findNpcModel(patterns)
        for _, place in ipairs({ workspace, ReplicatedStorage }) do
            local folder = place:FindFirstChild("NPCs")
            for _, npc in ipairs(folder and folder:GetChildren() or {}) do
                local l = lower(npc.Name)
                for _, p in ipairs(patterns) do
                    if string.find(l, p, 1, true) then
                        local r = npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart
                        if r then return npc, r.Position end
                    end
                end
            end
        end
        return nil
    end

    local function dumpNpc(npc)
        local parts = {}
        for _, d in ipairs(npc:GetDescendants()) do
            if #parts >= 40 then break end
            parts[#parts + 1] = d.ClassName .. ":" .. d.Name
        end
        warn("[BananaOtter][HiddenQuest] " .. npc.Name .. " không có ProximityPrompt/ClickDetector. Cấu trúc: " .. table.concat(parts, ", "))
    end

    -- nói chuyện NPC: bắn mọi ProximityPrompt / ClickDetector dưới model. Trả số lần bắn.
    local function talkTo(npc, times)
        if isBad(npc.Name) then return 0 end -- vd. Experienced Captain: có thể đổi Sea nên chỉ bay tới, không bấm
        local n = 0
        local body = npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart
        local me = hrp()
        if body and me and (me.Position - body.Position).Magnitude < 60 then
            local stand = body.Position + body.CFrame.LookVector * 4 -- ngay trước mặt, không đứng trên đầu
            stopTween()
            questState.WaterOk = os.clock() + 6
            me.CFrame = CFrame.lookAt(stand, body.Position)
            questState.Pin(stand, 5)
            task.wait(0.5)
            if not npc:FindFirstChildWhichIsA("ProximityPrompt", true) and not npc:FindFirstChildWhichIsA("ClickDetector", true) then
                pcall(function() -- NPC chỉ nói chuyện khi chạm vào: quay cam rồi chạm đúng NPC
                    local cam = workspace.CurrentCamera
                    cam.CFrame = CFrame.lookAt(stand + body.CFrame.LookVector * 4 + Vector3.new(0, 3, 0), body.Position)
                    task.wait(0.2)
                    local at = cam:WorldToScreenPoint(body.Position)
                    local inset = game:GetService("GuiService"):GetGuiInset()
                    local vim = game:GetService("VirtualInputManager")
                    vim:SendMouseButtonEvent(at.X, at.Y + inset.Y, 0, true, game, 0)
                    task.wait(0.08)
                    vim:SendMouseButtonEvent(at.X, at.Y + inset.Y, 0, false, game, 0)
                end)
                task.wait(0.8)
            end
        end
        for _ = 1, times do
            if not active() or HQ.Picked then break end
            for _, d in ipairs(npc:GetDescendants()) do
                if d.ClassName == "ProximityPrompt" then
                    firePrompt(d)
                    n += 1
                elseif d.ClassName == "ClickDetector" and fireclickdetector then
                    pcall(fireclickdetector, d)
                    n += 1
                end
            end
            if n == 0 then break end -- NPC không có gì để bấm: đi luôn
            task.wait(0.5)
        end
        if n == 0 and not HQ["Dumped" .. npc.Name] then
            HQ["Dumped" .. npc.Name] = true
            dumpNpc(npc)
        end
        return n
    end

    ------------------------------------------------------------------ quét vật thể ẩn
    local PRIORITY = { "grappl", "snowball", "snow", "magnet", "lever", "switch", "rope", "rune", "monolith", "cactus", "red", "green", "blue" }
    local COOLDOWN = math.huge -- mỗi vật chỉ bấm / nhặt 1 lần, không lấy chìa lặp lại
    local fired = setmetatable({}, { __mode = "k" })

    local function posOf(inst)
        local p = inst.Parent
        if not p then return nil end
        if p:IsA("BasePart") then return p.Position end
        if p:IsA("Attachment") then return p.WorldPosition end
        if p:IsA("Model") then
            local ok, cf = pcall(function() return p:GetPivot() end)
            if ok then return cf.Position end
        end
        local part = inst:FindFirstAncestorWhichIsA("BasePart")
        return part and part.Position or nil
    end

    local function gather(radius)
        local root = hrp()
        if not root then return {} end
        local out, now = {}, os.clock()
        local enemies, npcs = workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("NPCs")
        for _, d in ipairs(workspace:GetDescendants()) do
            local cn = d.ClassName
            local isTool = cn == "Tool" and string.find(lower(d.Name), "grappl", 1, true) ~= nil
            if cn == "ProximityPrompt" or cn == "ClickDetector" or isTool then
                local pos
                if isTool then
                    local h = d:FindFirstChild("Handle")
                    pos = h and h.Position
                else
                    pos = posOf(d)
                end
                local last = fired[d]
                local owned = isTool and ((player.Backpack:FindFirstChild(d.Name)) or (player.Character and player.Character:FindFirstChild(d.Name)))
                if pos and not owned and (pos - root.Position).Magnitude <= radius and not (last and now - last < COOLDOWN)
                    and not (enemies and d:IsDescendantOf(enemies)) and not (npcs and d:IsDescendantOf(npcs)) then
                    local model = d:FindFirstAncestorOfClass("Model")
                    local living = model and model:FindFirstChildOfClass("Humanoid") ~= nil
                    local label = (cn == "Tool") and d.Name or (d.Parent and d.Parent.Name or d.Name)
                    local txt = (cn == "ProximityPrompt") and (d.ActionText .. " " .. d.ObjectText) or ""
                    if not living and not isBad(label, txt, model and model.Name or "") and (cn ~= "ProximityPrompt" or d.Enabled) then
                        local pri = #PRIORITY + 1
                        local key = lower(label .. " " .. txt)
                        for i, w in ipairs(PRIORITY) do
                            if string.find(key, "%f[%a]" .. w) then pri = i break end
                        end
                        if pri <= #PRIORITY then -- chỉ lấy vật thể có tên đúng từ khoá, không bấm lung tung
                        out[#out + 1] = { inst = d, cn = cn, pos = pos, label = label, pri = pri, dist = (pos - root.Position).Magnitude }
                        end
                    end
                end
            end
        end
        table.sort(out, function(a, b)
            if a.pri ~= b.pri then return a.pri < b.pri end
            return a.dist < b.dist
        end)
        return out
    end

    local function useEntry(e)
        local d = e.inst
        if not d.Parent then return false end
        local root = hrp()
        if not root then return false end
        if (root.Position - e.pos).Magnitude > 7 then
            if not goTo(e.pos + Vector3.new(0, 3, 0), e.label) then return false end
        end
        fired[d] = os.clock()
        HQ.GraceUntil = os.clock() + 3 -- vừa bấm/triệu hồi: đứng chờ boss xuất hiện, đừng bay đi ngay
        if e.cn == "ProximityPrompt" then
            for _ = 1, 2 do
                firePrompt(d)
                task.wait(0.35)
            end
        elseif e.cn == "ClickDetector" then
            if fireclickdetector then pcall(fireclickdetector, d) end
            task.wait(0.35)
        else -- Tool (Grappling Hook): nhặt bằng chạm
            local h = d:FindFirstChild("Handle")
            local r = hrp()
            if h and r and firetouchinterest then
                pcall(function()
                    firetouchinterest(r, h, 0)
                    task.wait(0.1)
                    firetouchinterest(r, h, 1)
                end)
            end
            task.wait(0.4)
        end
        HQ.Count += 1
        notifyBanner(T("hid_found_title"), e.label, Accent, 2.5)
        return true
    end

    function HQ.ScanStep()
        if os.clock() - (HQ.LastScan or 0) < 3 then return -1 end -- quét cả map khá nặng: tối đa 1 lần / 3 giây
        HQ.LastScan = os.clock()
        local list = gather(HQ.Radius)
        for i = 1, math.min(#list, 8) do
            if HQ.Picked or HQ.Pending or not active() then break end
            if i > 1 and os.clock() < (HQ.GraceUntil or 0) then break end
            useEntry(list[i])
        end
        return #list
    end

    -- ghi lại mọi prompt / click / tool / NPC / quái trong 150 stud để gửi cho dev viết logic từng nhiệm vụ
    function HQ.Dump()
        local root = hrp()
        if not root then return end
        local lines = { ("[HQ dump] PlaceId=%d pos=%d,%d,%d"):format(game.PlaceId, root.Position.X, root.Position.Y, root.Position.Z) }
        local function add(kind, inst, pos, extra)
            lines[#lines + 1] = ("%s | %s%s | d=%d"):format(kind, inst:GetFullName(), extra or "", (pos - root.Position).Magnitude)
        end
        for _, d in ipairs(workspace:GetDescendants()) do
            local cn = d.ClassName
            if cn == "ProximityPrompt" or cn == "ClickDetector" or cn == "Tool" then
                local pos
                if cn == "Tool" then
                    local h = d:FindFirstChild("Handle")
                    pos = h and h.Position
                else
                    pos = posOf(d)
                end
                if pos and (pos - root.Position).Magnitude <= 150 then
                    local ex = (cn == "ProximityPrompt") and (" | action=" .. d.ActionText .. " | object=" .. d.ObjectText) or ""
                    add(cn, d, pos, ex)
                end
            end
        end
        for _, folderName in ipairs({ "NPCs", "Enemies" }) do
            local folder = workspace:FindFirstChild(folderName)
            for _, m in ipairs(folder and folder:GetChildren() or {}) do
                local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
                if r and (r.Position - root.Position).Magnitude <= 200 then add(folderName, m, r.Position) end
            end
        end
        for _, d in ipairs(playerGui:GetDescendants()) do
            if (d:IsA("TextButton") or d:IsA("TextLabel")) and d.Visible and d.Text ~= "" and #d.Text < 200
                and not d:IsDescendantOf(ScreenGui) then
                lines[#lines + 1] = ("GUI_%s | %s | text=%s"):format(d.ClassName, d:GetFullName(), string.gsub(d.Text, "\n", " "))
            end
        end
        local txt = table.concat(lines, "\n")
        if writefile then pcall(writefile, "BananaOtter_HQ_dump.txt", txt) end
        if setclipboard then pcall(setclipboard, txt) end
        print(txt)
    end

    ------------------------------------------------------------------ boss thức tỉnh
    local function ensureHaki()
        local ch = player.Character
        if getgenv().NghungConfig.AutoBuso and ch and not ch:FindFirstChild("HasBuso") then
            local cf = getCommF()
            if cf then pcall(function() cf:InvokeServer("Buso") end) end
        end
    end
    local function cleanName(n) return (string.gsub(n, "%s*%[.*", "")) end

    -- tên quái thường (lấy từ bảng nhiệm vụ cả 3 Sea): quái nào KHÔNG nằm trong đây mà to máu thì coi là boss triệu hồi
    local regular
    local function isRegularName(raw)
        if not regular then
            regular = {}
            for _, sea in ipairs({ 1, 2, 3 }) do
                for level = 1, 2800, 5 do
                    local ok, d = pcall(getQuestData, level, sea)
                    if ok and d then
                        for _, nm in ipairs(d.Enemies) do regular[lower(nm)] = true end
                    end
                end
            end
        end
        return regular[lower(cleanName(raw))] == true
    end

    local function findHiddenBoss()
        local en = workspace:FindFirstChild("Enemies")
        for _, m in ipairs(en and en:GetChildren() or {}) do
            local hum = m:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and m:FindFirstChild("HumanoidRootPart") and HQ.IsBoss(m.Name) then
                return m
            end
        end
        -- dự phòng: boss vừa triệu hồi nhưng tên không chứa "awakened"
        local root = hrp()
        local grace = os.clock() < (HQ.GraceUntil or 0)
        for _, m in ipairs(en and en:GetChildren() or {}) do
            local hum = m:FindFirstChildOfClass("Humanoid")
            local r = m:FindFirstChild("HumanoidRootPart")
            if hum and r and hum.Health > 0 and hum.MaxHealth >= 3000 and not isRegularName(m.Name)
                and (grace or (root and (r.Position - root.Position).Magnitude <= 700)) then
                return m
            end
        end
        return nil
    end

    local function releaseBoss()
        if questState.BossPick == HQ.Picked then
            questState.BossPick = nil
            holdPosition()
        end
        if HQ.Retreat and questState.Tp and questState.Tp.hq then questState.Tp = nil end
        HQ.Retreat = false
        HQ.Picked = nil
        HQ.PickedModel = nil
    end

    task.spawn(function()
        while task.wait(0.8) do
            if not onSea1() then continue end
            if HQ.Boss or HQ.Chain then
                local boss = findHiddenBoss()
                if boss then
                    local name = cleanName(boss.Name)
                    if HQ.Picked ~= name then
                        HQ.Picked = name
                        notifyBanner(T("hid_boss_title"), T("hid_boss_body", name), Accent, 4)
                        status(T("hid_st_boss", name))
                    end
                    HQ.PickedModel = boss
                    ensureHaki()
                    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                    local r = hrp()
                    if hum and r and hum.MaxHealth > 0 then
                        local ratio = hum.Health / hum.MaxHealth
                        if not HQ.Retreat and ratio < 0.3 then -- máu thấp: bay lên cao chờ hồi rồi đánh tiếp
                            HQ.Retreat = true
                            HQ.RetreatAt = os.clock()
                            HQ.SafePos = r.Position + Vector3.new(0, 350, 0)
                            if questState.BossPick == HQ.Picked then questState.BossPick = nil end
                        elseif HQ.Retreat and (ratio > 0.7 or os.clock() - (HQ.RetreatAt or 0) > 15) then -- không bỏ boss quá 15 giây
                            HQ.Retreat = false
                            if questState.Tp and questState.Tp.hq then questState.Tp = nil end
                        end
                    end
                    if HQ.Retreat then
                        if not questState.Tp then questState.Tp = { name = "Safe", pos = HQ.SafePos, hq = true } end
                    else
                        questState.BossPick, questState.Material = name, nil -- luôn ghi đè: tránh kẹt tên boss cũ khiến không đánh
                        if questState.Tp and questState.Tp.hq then questState.Tp = nil end
                    end
                elseif HQ.Picked then
                    local name = HQ.Picked
                    releaseBoss()
                    notifyBanner(T("hid_boss_title"), T("hid_boss_done", name), Accent, 4)
                    status(T("hid_st_idle"))
                end
            elseif HQ.Picked then
                releaseBoss()
            end
        end
    end)

    ------------------------------------------------------------------ Secret Master + gợi ý
    -- KHÔNG bắt buộc thứ tự. live = câu thông báo của game: đảo nào vừa có việc thì làm trước
    local ROUTE = {
        { label = "Middle Town",      islands = { "middle" },      npcs = { "secret master" },            words = { "middle", "secret master" } },
        { label = "Jungle",           islands = { "jungle" },      npcs = { "adventurer" },               words = { "jungle", "monkey", "banana", "grappling" },
          live = { "overflowing with bananas", "chuối" } },
        { label = "Pirate Village",   islands = { "pirate" },      npcs = { "pirate adventurer" },        words = { "pirate village", "tavern" },
          live = { "broken out at the tavern", "quán rượu", "curious smell" } },
        { label = "Desert",           islands = { "desert" },      npcs = { "desert merchant", "hasan" }, words = { "desert", "hasan", "merchant", "silver chest" } },
        { label = "Frozen Village",   islands = { "frozen" },      npcs = { "villager" },                 words = { "frozen", "snow", "yeti", "villager" },
          live = { "snow heavily", "tuyết rơi", "dark energy awakens", "năng lượng hắc ám" } },
        { label = "Marine Fortress",  islands = { "fortress" },    npcs = { "pilot" },                    words = { "marine", "fortress", "pilot", "vice admiral" },
          live = { "pirate sails", "buồm", "alarm has sounded", "báo động" } },
        { label = "Lower Skylands",   islands = { "sky" }, sky = "low",  npcs = {},                       words = { "sky", "cloud", "lower" },
          live = { "invaded the sky", "xâm chiếm", "secret cloud", "đám mây bí mật" } },
        { label = "Prison",           islands = { "prison" },      npcs = {},                             words = { "prison", "lever", "dangerous" },
          live = { "cell creaks", "buồng giam" } },
        { label = "Colosseum",        islands = { "colosseum" },   npcs = {},                             words = { "colosseum", "crowd", "arena" },
          live = { "roar of excitement", "đấu trường" } },
        { label = "Magma Village",    islands = { "magma" },       npcs = {},                             words = { "magma", "volcano" },
          live = { "loud drilling", "máy khoan", "rumbling echoes" } },
        { label = "Underwater City",  islands = { "underwater", "fishman" }, npcs = {},                   words = { "underwater", "fishman" },
          live = { "water is stirring" } },
        { label = "Upper Skylands",   islands = { "sky" }, sky = "high", npcs = {},                       words = { "temple", "upper" },
          live = { "storm brews", "cơn bão", "bell shimmers" } },
        { label = "Fountain City",    islands = { "fountain" },    npcs = {},                             words = { "fountain", "sewer", "cyborg" },
          live = { "full moon", "trăng tròn", "junkyard" } },
    }

    local function islandPos(patterns, sky)
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local folder = origin and origin:FindFirstChild("Locations")
        local best
        for _, isl in ipairs(folder and folder:GetChildren() or {}) do
            if isl:IsA("BasePart") then
                local l = lower(isl.Name)
                for _, p in ipairs(patterns) do
                    if string.find(l, p, 1, true) then
                        local y = isl.Position.Y
                        if not best or (sky == "low" and y < best.Y) or (sky == "high" and y > best.Y) then best = isl.Position end
                        break
                    end
                end
            end
        end
        return best and best + Vector3.new(0, 60, 0)
    end

    -- đảo tiếp theo: đảo chưa ghé mà GẦN nhất (ai gần làm trước)
    local function nextStop()
        local root = hrp()
        local best, bestD
        for i, stop in ipairs(ROUTE) do
            if not (HQ.Visited and HQ.Visited[i]) and (not HQ.HasWork or HQ.HasWork(stop.label)) then
                local pos = islandPos(stop.islands, stop.sky)
                local d = (root and pos) and (pos - root.Position).Magnitude or math.huge
                if not best or d < bestD then best, bestD = i, d end
            end
        end
        return best
    end

    local function hearLive(raw)
        if not HQ.Chain or not onSea1() then return end
        local low = lower(string.gsub(tostring(raw or ""), "<[^>]->", ""))
        for i, stop in ipairs(ROUTE) do
            for _, key in ipairs(stop.live or {}) do
                if string.find(low, key, 1, true) then
                    HQ.Heard = HQ.Heard or {}
                    if (not HQ.HasWork or HQ.HasWork(stop.label)) and os.clock() - (HQ.Heard[i] or -999) > 300 then
                        HQ.Heard[i], HQ.NextStop = os.clock(), i
                    end
                    return
                end
            end
        end
    end
    pcall(function()
        game:GetService("TextChatService").MessageReceived:Connect(function(msg)
            if not msg.TextSource then hearLive(msg.Text) end
        end)
    end)
    playerGui.DescendantAdded:Connect(function(obj)
        if obj:IsA("TextLabel") and string.find(obj:GetFullName(), "Notification", 1, true) then
            task.delay(0.2, function() pcall(function() hearLive(obj.Text) end) end)
        end
    end)

    local function textSnapshot()
        local s = {}
        for _, d in ipairs(playerGui:GetDescendants()) do
            if d.ClassName == "TextLabel" and d.Text ~= "" and not d:IsDescendantOf(ScreenGui) then s[d] = d.Text end
        end
        return s
    end
    local function readHint(before)
        local best
        for _, d in ipairs(playerGui:GetDescendants()) do
            if d.ClassName == "TextLabel" and d.Visible and #d.Text >= 15
                and not d:IsDescendantOf(ScreenGui) and before[d] ~= d.Text then
                local t = string.gsub(d.Text, "<[^>]+>", "")
                if not best or #t > #best then best = t end
            end
        end
        return best
    end

    -- bấm lựa chọn trong hộp thoại NPC (vd. "Tell me a secret, please!" / "Rumor"). Khớp theo từ khoá, có tiếng Việt;
    -- thêm từ khoá riêng: getgenv().BO_HQWords = { "từ khoá viết thường", ... }
    HQ.OptionWords = { "tell me a secret", "helpful secret", "rumor", "rumour", "bí mật", "tin đồn", "lời đồn", "kể cho tôi" }
    local function pressGui(btn)
        local fired = false
        if getconnections then
            for _, sig in ipairs({ "MouseButton1Click", "Activated", "MouseButton1Down", "MouseButton1Up" }) do
                local ok, conns = pcall(function() return getconnections(btn[sig]) end)
                if ok and conns then
                    for _, c in ipairs(conns) do
                        if pcall(function() c:Fire() end) then fired = true end
                    end
                end
            end
        end
        if not fired and firesignal then
            if pcall(firesignal, btn.MouseButton1Click) then fired = true end
            if pcall(firesignal, btn.Activated) then fired = true end
        end
        return fired
    end
    local function clickOption(extra)
        local words = {}
        for _, w in ipairs(HQ.OptionWords) do words[#words + 1] = w end
        for _, w in ipairs(getgenv().BO_HQWords or {}) do words[#words + 1] = lower(w) end
        for _, w in ipairs(extra or {}) do words[#words + 1] = lower(w) end
        for _, d in ipairs(playerGui:GetDescendants()) do
            if (d:IsA("TextButton") or d:IsA("TextLabel")) and d.Visible and d.Text ~= "" and not d:IsDescendantOf(ScreenGui) then
                local btn = d:IsA("GuiButton") and d or d:FindFirstAncestorWhichIsA("GuiButton")
                local l = lower(string.gsub(d.Text, "<[^>]+>", ""))
                for _, w in ipairs(words) do
                    if btn and btn.Visible and string.find(l, w, 1, true) and not isBad(l) then
                        if not pressGui(btn) then
                            pcall(function()
                                local vim = game:GetService("VirtualInputManager")
                                local mid = btn.AbsolutePosition + btn.AbsoluteSize / 2
                                local inset = game:GetService("GuiService"):GetGuiInset()
                                vim:SendMouseButtonEvent(mid.X, mid.Y + inset.Y, 0, true, game, 0)
                                task.wait(0.08)
                                vim:SendMouseButtonEvent(mid.X, mid.Y + inset.Y, 0, false, game, 0)
                            end)
                        end
                        return true, d.Text
                    end
                end
            end
        end
        return false
    end

    -- Electric (Update 30): Mad Scientist đòi 1 Lightning Bolt, lấy bằng cách đập mây sét đang nhấp nháy ở Skylands
    -- mây đen / xám đậm (nhấp nháy) lẫn trong các quầng mây Lower Skylands
    local cloudCache = { at = -100, list = {}, tried = setmetatable({}, { __mode = "k" }) }
    local function isDarkCloud(o)
        if not o:IsA("BasePart") or o.Transparency > 0.9 then return false end
        local n, pn = lower(o.Name), o.Parent and lower(o.Parent.Name) or ""
        if not (string.find(n, "cloud", 1, true) or string.find(pn, "cloud", 1, true)) then return false end
        if o.Position.Y > 3000 then return false end -- chỉ tầng dưới
        if string.find(n, "storm", 1, true) or string.find(n, "lightning", 1, true) then return true end
        local c = o.Color
        return (c.R + c.G + c.B) / 3 < 0.45 and math.max(c.R, c.G, c.B) - math.min(c.R, c.G, c.B) < 0.3
    end
    local function findStormCloud()
        local root = hrp()
        if not root then return nil end
        if os.clock() - cloudCache.at > 2 then
            cloudCache.at = os.clock()
            pcall(function()
                for _, o in ipairs(workspace:GetDescendants()) do
                    -- mây nhấp nháy: đã thấy tối một lần thì nhớ luôn
                    if isDarkCloud(o) and not table.find(cloudCache.list, o) then
                        table.insert(cloudCache.list, o)
                    end
                end
            end)
        end
        local best, bd
        for _, part in ipairs(cloudCache.list) do
            if part.Parent and (cloudCache.tried[part] or 0) < os.clock() then
                local d = (part.Position - root.Position).Magnitude
                if not bd or d < bd then best, bd = part, d end
            end
        end
        return best
    end

    -- đường tuần: vòng theo rìa các đảo tầng dưới, từ bến tàu (Mad Scientist) đi dần lên
    local function lowerSkyRoute(dock)
        local anchors = { dock }
        local function add(p)
            if p.Y > 1500 then return end
            for _, a in ipairs(anchors) do
                if (a - p).Magnitude < 250 then return end
            end
            anchors[#anchors + 1] = p
        end
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local spawns = origin and origin:FindFirstChild("EnemySpawns")
        for _, m in ipairs(spawns and spawns:GetChildren() or {}) do
            local n = lower(m.Name)
            if string.find(n, "sky bandit", 1, true) or string.find(n, "dark master", 1, true) then
                add(m:IsA("BasePart") and m.Position or m:GetPivot().Position)
            end
        end
        local locs = origin and origin:FindFirstChild("Locations")
        for _, l in ipairs(locs and locs:GetChildren() or {}) do
            if l:IsA("BasePart") and string.find(lower(l.Name), "sky", 1, true) then add(l.Position) end
        end
        add(Vector3.new(-5024, 794, -640))
        table.sort(anchors, function(a, b) return a.Y < b.Y end)
        local points = {}
        for _, a in ipairs(anchors) do
            for k = 0, 7 do
                local ang = k * math.pi / 4
                points[#points + 1] = a + Vector3.new(math.cos(ang) * 220, 25, math.sin(ang) * 220)
            end
        end
        return points
    end

    -- cầm võ, vào giữa đám mây rồi đấm
    local function punchCloud(cloud)
        local tool = equipWeapon("Melee")
        if not tool then return end
        local root = hrp()
        if not root then return end
        local dir = cloud.Position - root.Position
        dir = dir.Magnitude > 0.5 and dir.Unit or Vector3.new(0, -1, 0)
        pcall(function() tool:Activate() end)
        pcall(function()
            local click = tool:FindFirstChild("LeftClickRemote")
            if click then click:FireServer(dir, 1) end
        end)
        pcall(function()
            local net = ReplicatedStorage.Modules.Net
            net["RE/RegisterAttack"]:FireServer(0)
            net["RE/RegisterHit"]:FireServer(cloud, {})
        end)
        pcall(function() -- click thật ở vùng trống bên phải (không trúng menu / nút chiêu)
            local vim = game:GetService("VirtualInputManager")
            local vp = workspace.CurrentCamera.ViewportSize
            vim:SendMouseButtonEvent(vp.X * 0.8, vp.Y * 0.25, 0, true, game, 0)
            task.wait(0.05)
            vim:SendMouseButtonEvent(vp.X * 0.8, vp.Y * 0.25, 0, false, game, 0)
        end)
    end

    function questState.ElectricBolt()
        if questState.BoltBusy then return end
        questState.BoltBusy = true
        local ok, err = pcall(function()
            local function bolts()
                local n = 0
                for _, holder in ipairs({ player:FindFirstChild("Backpack"), player.Character }) do
                    for _, t in ipairs(holder and holder:GetChildren() or {}) do
                        if string.find(lower(t.Name), "lightning bolt", 1, true) then return 1 end
                    end
                end
                local ok2, inv = pcall(function() return getCommF():InvokeServer("getInventory") end)
                if ok2 and type(inv) == "table" then
                    for _, it in ipairs(inv) do
                        if it.Name == "Lightning Bolt" then n = it.Count or 1 end
                    end
                end
                return n
            end
            local function talk()
                local pos = questState.FindNpc({ "mad scientist" }) or Vector3.new(-5024, 794, -640)
                if not questState.GoTo(pos, "Mad Scientist") then return false end
                task.wait(0.8)
                local npc = findNpcModel({ "mad scientist" })
                if not npc then return false end
                for _, d in ipairs(npc:GetDescendants()) do
                    if d.ClassName == "ProximityPrompt" then firePrompt(d)
                    elseif d.ClassName == "ClickDetector" and fireclickdetector then pcall(fireclickdetector, d) end
                end
                task.wait(1)
                clickOption({ "get you one", "i'll get you one", "lightning", "tia sét", "sẽ lấy" })
                task.wait(0.8)
                return true
            end

            if bolts() < 1 then
                notifyBanner("Electric", L("Nhận việc Lightning Bolt từ Mad Scientist", "Took the Lightning Bolt job from Mad Scientist"), Accent, 4)
                talk()
                questState.BoltStop = false
                local dock = questState.FindNpc({ "mad scientist" }) or Vector3.new(-5024, 794, -640)
                notifyBanner("Electric", L("Đang bay dọc rìa đảo tìm mây đen", "Patrolling island edges for the dark cloud"), Accent, 5)
                local points, idx, t0 = lowerSkyRoute(dock), 1, os.clock()
                while bolts() < 1 and os.clock() - t0 < 90 and not unloaded and not questState.BoltStop do
                    local cloud = findStormCloud()
                    if cloud then
                        questState.Tp = nil
                        local t1 = os.clock()
                        while cloud.Parent and os.clock() - t1 < 30 and bolts() < 1 and not questState.BoltStop do
                            questState.BoltPos = cloud.Position -- vào giữa tâm đám mây
                            local r = hrp()
                            if r and (r.Position - cloud.Position).Magnitude < 10 then
                                local t2 = os.clock()
                                while cloud.Parent and os.clock() - t2 < 8 and bolts() < 1 and not questState.BoltStop do
                                    punchCloud(cloud)
                                    task.wait(0.35)
                                end
                                break
                            end
                            task.wait(0.2)
                        end
                        questState.BoltPos = nil
                        cloudCache.tried[cloud] = os.clock() + 60
                    else
                        -- vừa bay vừa dò, thấy mây đen là rẽ vào ngay
                        local p = points[idx]
                        local r = hrp()
                        if r and (r.Position - p).Magnitude < 35 then
                            idx = idx % #points + 1
                            if idx == 1 then points = lowerSkyRoute(dock) end
                        else
                            questState.Tp = { name = "Lower Skylands", pos = p }
                        end
                    end
                    task.wait(0.3)
                end
                questState.Tp, questState.BoltPos = nil, nil
            end
            if bolts() >= 1 then
                notifyBanner("Electric", L("Đã có Lightning Bolt, đưa cho Mad Scientist", "Got the Lightning Bolt, giving it to Mad Scientist"), Accent, 4)
                talk()
            else
                notifyBanner("Electric", L("Chưa lấy được Lightning Bolt. Đứng gần mây sét ở Skylands, bấm 'Dò & lưu vật thể quanh đây' rồi gửi cho dev", "Couldn't get the Lightning Bolt. Stand near a lightning cloud in Skylands, press 'Scan & save nearby objects', then send the result to the dev"), Color3.fromRGB(255, 112, 125), 8)
            end
        end)
        questState.BoltBusy, questState.BoltPos = false, nil
        if not ok then warn("[BananaOtter][Electric] " .. tostring(err)) end
    end

    local function askSecretMaster()
        local npc, pos = findNpcModel({ "secret master" })
        local target = npc and questState.NpcPos(npc) or islandPos({ "middle" })
        if not target then status("Secret Master ✗") return false end
        status(T("hid_st_ask"))
        if not goTo(target, "Secret Master") then return false end
        task.wait(0.8)
        npc = findNpcModel({ "secret master" }) or npc
        if not npc then status("Secret Master ✗") return false end
        local before = textSnapshot()
        local hint
        for attempt = 1, 3 do
            talkTo(npc, 1)
            task.wait(0.9)
            local clicked = clickOption()
            if clicked then task.wait(1.2) end
            hint = readHint(before)
            if hint then break end
            npc = findNpcModel({ "secret master" }) or npc
        end
        if hint then
            HQ.Hint = hint
            notifyBanner(T("hid_hint_title"), string.sub(hint, 1, 140), Accent, 9)
            local lh = lower(hint)
            for i, stop in ipairs(ROUTE) do
                for _, w in ipairs(stop.words) do
                    if string.find(lh, w, 1, true) then HQ.NextStop = i break end
                end
                if HQ.NextStop then break end
            end
        end
        HQ.AskedAt = os.clock()
        return true
    end

    ------------------------------------------------------------------ DESERT: cứu Hasan · 8 bia đá · xương rồng
    local function free() return active() and HQ.Chain and not HQ.Picked end

    local function partIn(o)
        if o:IsA("BasePart") then return o end
        if o:IsA("Model") then return o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true) end
        return nil
    end

    -- vật thể quanh một điểm thoả điều kiện (bỏ người chơi / quái / NPC)
    local function around(center, radius, pred)
        local out = {}
        local skip = { workspace:FindFirstChild("Characters"), workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("NPCs") }
        for _, o in ipairs(workspace:GetDescendants()) do
            if o:IsA("BasePart") or o:IsA("Model") then
                local part = partIn(o)
                if part and (part.Position - center).Magnitude <= radius then
                    local bad = false
                    for _, f in pairs(skip) do
                        if o:IsDescendantOf(f) then bad = true break end
                    end
                    if not bad and pred(o, part, lower(o.Name)) then out[#out + 1] = { obj = o, part = part, pos = part.Position } end
                end
            end
        end
        return out
    end

    local function has(n, words)
        for _, w in ipairs(words) do
            if string.find(n, w, 1, true) then return true end
        end
        return false
    end

    -- bia đá đen có hoa văn xanh: nhận theo tên, không được thì theo màu; phải đứng thành cụm ≥ 6
    local function findTablets(center)
        local function cluster(list)
            local kept = {}
            for _, e in ipairs(list) do
                local dup = false
                for _, k in ipairs(kept) do
                    if (k.pos - e.pos).Magnitude < 9 then dup = true break end
                end
                if not dup then kept[#kept + 1] = e end
            end
            local best = {}
            for _, a in ipairs(kept) do
                local group = {}
                for _, b in ipairs(kept) do
                    if (a.pos - b.pos).Magnitude < 110 then group[#group + 1] = b end
                end
                if #group > #best then best = group end
            end
            return (#best >= 6 and #best <= 16) and best or {}
        end
        local list = cluster(around(center, 900, function(_, _, n)
            return has(n, { "rune", "monolith", "tablet", "obelisk" })
        end))
        if #list > 0 then return list end
        local function cyan(c) return c.B > 0.6 and c.G > 0.6 and c.R < 0.5 end
        local function dark(c) return c.R < 0.3 and c.G < 0.3 and c.B < 0.35 end
        return cluster(around(center, 900, function(o, part)
            if o ~= part or not dark(part.Color) or math.max(part.Size.X, part.Size.Y, part.Size.Z) < 5 then return false end
            if part:FindFirstChildWhichIsA("Decal") or part:FindFirstChildWhichIsA("SurfaceGui") then return true end
            local m = part.Parent
            if m and m:IsA("Model") then
                for _, d in ipairs(m:GetChildren()) do
                    if d:IsA("BasePart") and cyan(d.Color) then return true end
                end
            end
            return false
        end))
    end

    -- đứng sát vật, quay mặt vào rồi đấm thường
    local function hit(e, times, from)
        if not e.part.Parent then return end
        local out = from and Vector3.new(from.X - e.pos.X, 0, from.Z - e.pos.Z) or Vector3.new(1, 0, 0)
        out = out.Magnitude > 1 and out.Unit or Vector3.new(1, 0, 0)
        local stand = e.pos + out * (math.min(e.part.Size.X, e.part.Size.Z) / 2 + 3)
        questState.WaterOk = os.clock() + 8 -- sa mạc thấp: cho phép đứng dưới mức 12
        if not goTo(stand, "Desert") then return end
        for _ = 1, times do
            if not free() or not e.part.Parent then break end
            local r = hrp()
            if not r then break end
            r.CFrame = CFrame.lookAt(stand, Vector3.new(e.pos.X, stand.Y, e.pos.Z))
            questState.Pin(stand, 2)
            questState.WaterOk = os.clock() + 4
            punchCloud(e.part)
            task.wait(0.35)
        end
    end

    local YES = { "help", "accept", "sure", "i'll", "giúp", "đồng ý", "chấp nhận", "được thôi", "nhận" }
    local function chat(patterns)
        local npc = findNpcModel(patterns)
        local r = npc and (npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart)
        if not r then return false end
        questState.WaterOk = os.clock() + 8
        if not goTo(r.Position + Vector3.new(0, 3, 4), npc.Name) then return false end
        for _ = 1, 3 do
            if not free() then break end
            talkTo(npc, 1)
            if not clickOption(YES) then break end
            task.wait(0.8)
        end
        return true
    end

    local function killSkeletons(center)
        local quiet, t0 = os.clock(), os.clock()
        while free() and os.clock() - t0 < 90 and os.clock() - quiet < 6 do
            local folder, target = workspace:FindFirstChild("Enemies"), nil
            for _, m in ipairs(folder and folder:GetChildren() or {}) do
                local r = m:FindFirstChild("HumanoidRootPart")
                if r and isRealAliveMob(m) and (r.Position - center).Magnitude < 80 then target = m break end
            end
            if target then
                quiet = os.clock()
                questState.WaterOk = os.clock() + 4
                local pos = target.HumanoidRootPart.Position + Vector3.new(0, 6, 0)
                questState.Tp = { name = target.Name, pos = pos, hq = true }
                local me = hrp()
                if me and (me.Position - pos).Magnitude < 15 then doFastAttack({ target }, target) end
            end
            task.wait(0.2)
        end
        if questState.Tp and questState.Tp.hq then questState.Tp = nil end
    end

    local function runDesert(center)
        local function finish(title, before)
            task.wait(3)
            HQ.Mark(title, getLevel() > before and 1 or 2)
        end

        if not HQ.State["Cứu Hasan"] and free() then -- 1) giẫm rương bạc trước Kim Tự Tháp → đánh xương → nói chuyện Hasan
            status("Desert: cứu Hasan")
            local level = getLevel()
            local chests = around(center, 900, function(_, _, n)
                return string.find(n, "silver", 1, true) ~= nil and string.find(n, "chest", 1, true) ~= nil
            end)
            if chests[1] then
                local c = chests[1]
                questState.WaterOk = os.clock() + 8
                if goTo(c.pos + Vector3.new(0, 3, 0), "Silver Chest") then
                    local r = hrp()
                    if r then
                        r.CFrame = CFrame.new(c.pos + Vector3.new(0, 1.5, 0))
                        if firetouchinterest then
                            pcall(firetouchinterest, r, c.part, 0)
                            pcall(firetouchinterest, r, c.part, 1)
                        end
                    end
                    task.wait(2)
                end
            end
            local npc = findNpcModel({ "hasan" })
            local r = npc and (npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart)
            if r then
                questState.WaterOk = os.clock() + 8
                if goTo(r.Position + Vector3.new(0, 5, 0), "Hasan") then
                    killSkeletons(r.Position)
                    if chat({ "hasan" }) and chat({ "desert merchant" }) then finish("Cứu Hasan", level) end
                end
            end
        end

        if not HQ.State["8 bia đá"] and free() then -- 2) đấm sạch cát trên 8 bia đá → nhận thưởng ở Desert Adventurer
            status("Desert: đấm 8 bia đá")
            local level = getLevel()
            local tablets = findTablets(center)
            if #tablets > 0 then
                local mid = Vector3.zero
                for _, e in ipairs(tablets) do mid += e.pos end
                mid /= #tablets
                for _, e in ipairs(tablets) do
                    if not free() then break end
                    hit(e, 8, mid)
                end
                if free() then
                    task.wait(8) -- chờ đoạn phim
                    chat({ "desert adventurer", "adventurer" })
                    finish("8 bia đá", level) -- đã đấm rồi thì không đấm lại nữa
                end
            else
                notifyBanner("Desert", "Không tìm thấy 8 bia đá. Gửi file BananaOtter_HQ_dump.txt để mình chỉnh.", Color3.fromRGB(255, 112, 125), 8)
            end
        end

        if not HQ.State["Xương rồng"] and free() then -- 3) xương rồng ra hoa: đấm lấy 10 cánh
            local cacti = around(center, 700, function(o, _, n)
                if not string.find(n, "cactus", 1, true) then return false end
                for _, d in ipairs(o:GetDescendants()) do
                    if has(lower(d.Name), { "flower", "bloom", "petal" }) then return true end
                end
                return false
            end)
            if #cacti > 0 then
                status("Desert: xương rồng")
                local level = getLevel()
                chat({ "desert merchant" })
                for i = 1, math.min(#cacti, 14) do
                    if not free() then break end
                    hit(cacti[i], 4)
                end
                if free() and chat({ "desert merchant" }) then finish("Xương rồng", level) end
            end
        end
    end

    -- ghi tên vật thể quanh đảo vào file (mỗi đảo 1 lần) để chỉnh đúng tên trong game
    local dumped = {}
    local function dumpArea(label)
        if dumped[label] or not appendfile then return end
        dumped[label] = true
        pcall(function()
            local r = hrp()
            if not r then return end
            local lines, seen = { "=== " .. label .. " ===" }, {}
            for _, o in ipairs(workspace:GetDescendants()) do
                if #lines > 500 then break end
                local part = (o:IsA("BasePart") or o:IsA("Model")) and partIn(o)
                if part and (part.Position - r.Position).Magnitude < 300 then
                    local key = o.ClassName .. " " .. o:GetFullName()
                    if not seen[key] then
                        seen[key] = true
                        local p = part.Position
                        lines[#lines + 1] = ("%s | %d,%d,%d"):format(key, p.X, p.Y, p.Z)
                    end
                end
            end
            appendfile("BananaOtter_HQ_dump.txt", table.concat(lines, "\n") .. "\n")
        end)
    end

    ------------------------------------------------------------------ SEA 1: tự làm theo từng đảo
    -- hit = đấm vật · use = bấm / chạm · kill = đánh quái · talk = nói chuyện NPC · stand = đứng vào chỗ đó
    -- Bước đầu (hit / use / stand) không thấy vật thì bỏ qua nhiệm vụ đó, lần sau thử lại
    local ISLAND = {
        ["Jungle"] = {
            { "Khỉ trộm mũ", { "hit", { "footprint" }, times = 6 }, { "kill", { "monkey thief", "thief" } }, { "talk", { "adventurer" } } },
            { "Gorilla King thức tỉnh", { "hit", { "bananatree", "banana tree" }, times = 14, max = 2 } },
        },
        ["Pirate Village"] = {
            { "Cối xay gió", { "hit", { "rope" }, weapon = "Sword", times = 5, max = 8 }, { "talk", { "pirate adventurer" } } },
            { "Loạn quán rượu", { "hit", { "taverndoor", "tavern door" }, times = 6, max = 2 }, { "kill", { "tavern pirate" } },
              { "talk", { "tavern" } }, { "talk", { "pirate adventurer" } } },
        },
        ["Frozen Village"] = {
            { "Phá băng cứu thầy", { "hit", { "iceblock", "ice block", "breakableice" }, times = 10, max = 2 }, { "talk", { "ability teacher" } } },
            { "Yeti thức tỉnh", { "hit", { "greenice", "green ice", "yeticrystal" }, times = 8, max = 3 } },
        },
        ["Marine Fortress"] = {
            { "Kéo cờ", { "use", { "rope" }, max = 2 }, { "talk", { "parlus" } }, { "stand", { "flagpole", "flag pole" }, seconds = 25 } },
        },
        ["Lower Skylands"] = {
            { "Lâu đài bị chiếm", { "hit", { "hatch" }, times = 8, max = 1 }, { "kill" }, { "talk", { "angel guard" } } },
            { "Mây bí mật", { "hit", { "secretcloud", "secret cloud", "goldcloud", "golden cloud" }, times = 3, max = 1, skill = true },
              { "kill" }, { "use", { "chest" }, max = 3 } },
        },
        ["Upper Skylands"] = {
            { "Sky Warlord thức tỉnh", { "hit", { "lightningcloud", "lightning cloud", "stormcloud", "storm cloud" }, times = 5, max = 6 } },
        },
        ["Prison"] = {
            { "Chặn tù vượt ngục", { "hit", { "prisoner" }, times = 4, max = 3, npc = true }, { "talk", { "jail keeper" } } },
            { "Chìa khoá và áo khoác", { "use", { "cellblockkey", "cell block key" }, max = 1 }, { "use", { "celldoor", "cell door", "keydoor" }, max = 2 },
              { "kill", { "megalo" } }, { "use", { "coat" }, max = 1 } },
            { "Warden thức tỉnh", { "levers" } },
        },
        ["Colosseum"] = {
            { "4 bức tượng", { "hit", { "statue" }, times = 3, max = 4, every = true }, { "talk", { "gladiator", "colosseum" } } },
            { "Đấu sĩ 3 đợt", { "talk", { "emperor" } }, { "kill" } },
        },
        ["Magma Village"] = {
            { "Tổ magma", { "hit", { "lavageyser", "lava geyser", "geyser" }, times = 8, max = 1 }, { "kill" }, { "talk", { "mayor" } } },
            { "Phá máy khoan", { "hit", { "drill" }, times = 15, max = 1 }, { "use", { "elevator" }, max = 2 } },
            { "Magma General thức tỉnh", { "hit", { "geyser", "vent" }, times = 5, max = 5 } },
        },
        ["Underwater City"] = {
            { "Cưỡi bong bóng", { "use", { "bubble" }, max = 1 }, { "use", { "darkchest", "dark chest" }, max = 1 }, { "kill" } },
            { "Fishman Lord thức tỉnh", { "use", { "clam" }, max = 20 }, { "talk", { "neptune" } } },
        },
        ["Fountain City"] = {
            { "Cống ngầm", { "use", { "manhole", "sewer" }, max = 2 }, { "kill" } },
            { "Cyborg thức tỉnh", { "hit", { "wire" }, times = 5, max = 8 } },
        },
    }
    -- mini-game phải tự bấm (script chưa làm được)
    local MANUAL = {
        ["Middle Town"] = "Janus, canh buồm, bản đồ kho báu",
        ["Jungle"] = "bắn móc nối zipline",
        ["Pirate Village"] = "nấu vạc (Chef)",
        ["Frozen Village"] = "lăn người tuyết",
        ["Marine Fortress"] = "bắn pháo, phá toà nhà Vice Admiral",
        ["Lower Skylands"] = "nhập mã hầm kho báu",
        ["Upper Skylands"] = "đền cổ, rung chuông",
        ["Colosseum"] = "bắn 18 bia",
        ["Underwater City"] = "xoay pha lê",
        ["Fountain City"] = "xoay ống nước",
    }

    local function mobsNear(names, center, radius)
        local folder = workspace:FindFirstChild("Enemies")
        for _, m in ipairs(folder and folder:GetChildren() or {}) do
            local r = m:FindFirstChild("HumanoidRootPart")
            if r and isRealAliveMob(m) and (r.Position - center).Magnitude < radius
                and (not names or has(lower(m.Name), names)) then return m end
        end
        return nil
    end

    local function fight(names, center, radius)
        local quiet, t0, any = os.clock(), os.clock(), false
        while free() and os.clock() - t0 < 120 and os.clock() - quiet < 6 do
            local target = mobsNear(names, center, radius)
            if target then
                quiet, any = os.clock(), true
                questState.WaterOk = os.clock() + 4
                local pos = target.HumanoidRootPart.Position + Vector3.new(0, 6, 0)
                questState.Tp = { name = target.Name, pos = pos, hq = true }
                local me = hrp()
                if me and (me.Position - pos).Magnitude < 15 then doFastAttack({ target }, target) end
            end
            task.wait(0.2)
        end
        if questState.Tp and questState.Tp.hq then questState.Tp = nil end
        return any
    end

    local function goBeside(pos, name)
        questState.WaterOk = os.clock() + 8
        if not goTo(pos, name) then return false end
        questState.Pin(pos, 2)
        return true
    end

    local function strike(part, weapon, skill)
        if not weapon then punchCloud(part) else
            local tool = equipWeapon(weapon)
            local root = hrp()
            if not tool or not root then return end
            local dir = part.Position - root.Position
            dir = dir.Magnitude > 0.5 and dir.Unit or Vector3.new(0, -1, 0)
            pcall(function() tool:Activate() end)
            pcall(function() tool.LeftClickRemote:FireServer(dir, 1) end)
            pcall(function()
                local net = ReplicatedStorage.Modules.Net
                net["RE/RegisterAttack"]:FireServer(0)
                net["RE/RegisterHit"]:FireServer(part, {})
            end)
        end
        if skill then
            pcall(function()
                local vim = game:GetService("VirtualInputManager")
                vim:SendKeyEvent(true, Enum.KeyCode.Z, false, game)
                task.wait(0.1)
                vim:SendKeyEvent(false, Enum.KeyCode.Z, false, game)
            end)
        end
    end

    local function beat(e, step)
        local side = math.min(e.part.Size.X, e.part.Size.Z, 12) / 2 + 3
        local stand = e.pos + Vector3.new(side, 0, 0)
        if not goBeside(stand, "Secret") then return end
        local weapons = step.every and { "Melee", "Sword", "Blox Fruit", "Gun" } or { step.weapon or false }
        for _, w in ipairs(weapons) do
            if w == "Blox Fruit" then w = "Fruit" end
            for _ = 1, step.times or 4 do
                if not free() or not e.part.Parent then return end
                local r = hrp()
                if not r then return end
                r.CFrame = CFrame.lookAt(stand, Vector3.new(e.pos.X, stand.Y, e.pos.Z))
                questState.Pin(stand, 2)
                strike(e.part, w or nil, step.skill or step.every)
                task.wait(0.35)
            end
        end
    end

    local function press(e)
        if not goBeside(e.pos + Vector3.new(0, 3, 0), "Secret") then return end
        for _, d in ipairs(e.obj:GetDescendants()) do
            if d:IsA("ProximityPrompt") then firePrompt(d)
            elseif d:IsA("ClickDetector") and fireclickdetector then pcall(fireclickdetector, d) end
        end
        local r = hrp()
        if r then
            r.CFrame = CFrame.new(e.pos + Vector3.new(0, 1.5, 0))
            if firetouchinterest then
                pcall(firetouchinterest, r, e.part, 0)
                pcall(firetouchinterest, r, e.part, 1)
            end
        end
        task.wait(0.8)
    end

    local function targets(step, center)
        local found = around(center, 900, function(_, _, n) return has(n, step[2]) end)
        if step.npc then -- mục tiêu là nhân vật (tù nhân...)
            for _, folderName in ipairs({ "Enemies", "NPCs" }) do
                local folder = workspace:FindFirstChild(folderName)
                for _, m in ipairs(folder and folder:GetChildren() or {}) do
                    local r = m:FindFirstChild("HumanoidRootPart")
                    if r and has(lower(m.Name), step[2]) and (r.Position - center).Magnitude < 900 then
                        found[#found + 1] = { obj = m, part = r, pos = r.Position }
                    end
                end
            end
        end
        local out = {} -- bỏ các mảnh trùng chỗ
        for _, e in ipairs(found) do
            local dup = false
            for _, k in ipairs(out) do
                if (k.pos - e.pos).Magnitude < 6 then dup = true break end
            end
            if not dup then out[#out + 1] = e end
            if #out >= (step.max or 6) then break end
        end
        return out
    end

    -- Warden: gạt đỏ → xanh dương → xanh lá → xanh dương
    local function levers(center)
        local list = around(center, 900, function(o, _, n) return o:IsA("Model") and string.find(n, "lever", 1, true) ~= nil end)
        local function colored(kind)
            for _, e in ipairs(list) do
                for _, d in ipairs(e.obj:GetDescendants()) do
                    if d:IsA("BasePart") then
                        local c = d.Color
                        if (kind == "r" and c.R > 0.5 and c.G < 0.35 and c.B < 0.35)
                            or (kind == "g" and c.G > 0.45 and c.R < 0.4 and c.B < 0.45)
                            or (kind == "b" and c.B > 0.5 and c.R < 0.35) then return e end
                    end
                end
            end
            return nil
        end
        if not (colored("r") and colored("g") and colored("b")) then return false end
        for _, kind in ipairs({ "r", "b", "g", "b" }) do
            if not free() then return false end
            press(colored(kind))
        end
        return true
    end

    local function runIsland(label, center)
        for _, quest in ipairs(ISLAND[label] or {}) do
            local title = quest[1]
            if not free() then return end
            if not HQ.State[title] then
                local ok, level = true, getLevel()
                for i = 2, #quest do
                    local step = quest[i]
                    local kind = step[1]
                    if not free() then return end
                    status(label .. ": " .. title)
                    if kind == "talk" then
                        chat(step[2])
                    elseif kind == "kill" then
                        local me = hrp()
                        fight(step[2], me and me.Position or center, step[2] and 500 or 120)
                    elseif kind == "levers" then
                        ok = levers(center)
                    else
                        local list = targets(step, center)
                        if #list == 0 and i == 2 and not (quest[2][1] == "talk") then ok = false break end
                        for _, e in ipairs(list) do
                            if not free() then return end
                            if kind == "hit" then
                                beat(e, step)
                            elseif kind == "use" then
                                press(e)
                            elseif kind == "stand" then
                                if goBeside(e.pos + Vector3.new(0, 4, 0), title) then
                                    local t = os.clock()
                                    while free() and os.clock() - t < step.seconds do
                                        questState.Pin(e.pos + Vector3.new(0, 4, 0), 2)
                                        task.wait(0.5)
                                    end
                                end
                                break
                            end
                        end
                    end
                end
                if ok and free() then
                    task.wait(3)
                    HQ.Mark(title, getLevel() > level and 1 or 2)
                elseif not ok then
                    HQ.Missed[title] = true
                end
            end
        end
        if label == "Lower Skylands" and free() and not HQ.State["Tia sét"] and questState.ElectricBolt then
            status(label .. ": tia sét cho Mad Scientist")
            local level = getLevel()
            questState.ElectricBolt()
            if free() then
                task.wait(3)
                HQ.Mark("Tia sét", getLevel() > level and 1 or 2)
            end
        end
    end

    function HQ.HasWork(label)
        if label == "Desert" then
            return not (HQ.State["Cứu Hasan"] and HQ.State["8 bia đá"] and HQ.State["Xương rồng"])
        end
        if label == "Lower Skylands" and not HQ.State["Tia sét"] then return true end
        for _, quest in ipairs(ISLAND[label] or {}) do
            if not HQ.State[quest[1]] then return true end
        end
        return false
    end

    -- hết vòng: báo 1 lần những gì chưa làm được
    local function report()
        local lines = {}
        local missed = {}
        for title in pairs(HQ.Missed or {}) do
            if not HQ.State[title] then missed[#missed + 1] = title end
        end
        if #missed > 0 then lines[#lines + 1] = "Chưa thấy vật: " .. table.concat(missed, ", ") end
        local manual = {}
        for island, text in pairs(MANUAL) do manual[#manual + 1] = island .. " (" .. text .. ")" end
        lines[#lines + 1] = "Tự làm tay: " .. table.concat(manual, "; ")
        notifyBanner("Nhiệm vụ ẩn còn thiếu", table.concat(lines, "\n"), Color3.fromRGB(255, 112, 125), 20)
    end

    local function visitStop(stop, dwell)
        status(T("hid_st_go", stop.label))
        local npc, npos = nil, nil
        if #stop.npcs > 0 then npc, npos = findNpcModel(stop.npcs) end
        local target = npc and questState.NpcPos(npc) or islandPos(stop.islands, stop.sky)
        if not target then status(stop.label .. " ✗") return end
        if not goTo(target, stop.label) then return end
        questState.Pin(target, 2)
        dumpArea(stop.label)
        if stop.label == "Desert" then
            local ok, err = pcall(runDesert, target)
            if not ok then warn("[BananaOtter][Desert] " .. tostring(err)) end
        else
            HQ.Missed = HQ.Missed or {}
            local ok, err = pcall(runIsland, stop.label, target)
            if not ok then warn("[BananaOtter][" .. stop.label .. "] " .. tostring(err)) end
        end
        if #stop.npcs > 0 and active() and not HQ.Picked then
            local n2 = findNpcModel(stop.npcs)
            if n2 and talkTo(n2, 5) > 0 then -- 5 lần = fix thiếu level ẩn, làm luôn trong chuỗi
                task.wait(0.6)
                clickOption({ "rumor", "tin đồn" })
            end
        end
        local t0 = os.clock()
        while os.clock() - t0 < dwell and active() and not HQ.Picked and not HQ.Pending and not HQ.NextStop do
            if os.clock() < (HQ.GraceUntil or 0) then
                status(L("Đang chờ boss xuất hiện...", "Waiting for the boss to appear..."))
                t0 = t0 + 0.5
            elseif HQ.Scan then
                HQ.ScanStep()
            end
            task.wait(0.5)
        end
    end

    ------------------------------------------------------------------ Fix thiếu level ẩn (tương tác 5 lần)
    local FIX_NPCS = { "secret master", "adventurer", "pilot", "villager", "desert merchant", "hasan" }
    local function runFix()
        local root = hrp()
        if not root then return end
        local best, bestPos, bestD
        for _, place in ipairs({ workspace, ReplicatedStorage }) do
            local folder = place:FindFirstChild("NPCs")
            for _, npc in ipairs(folder and folder:GetChildren() or {}) do
                local l = lower(npc.Name)
                for _, p in ipairs(FIX_NPCS) do
                    if string.find(l, p, 1, true) then
                        local r = npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart
                        if r then
                            local d = (r.Position - root.Position).Magnitude
                            if not bestD or d < bestD then best, bestPos, bestD = npc, r.Position, d end
                        end
                    end
                end
            end
        end
        if not best then
            notifyBanner(T("hid_fix_title"), T("hid_fix_none"), Color3.fromRGB(255, 112, 125), 5)
            return
        end
        local name = best.Name
        if bestD > 15 then
            if not goTo(bestPos + Vector3.new(0, 4, 0), name) then return end
            task.wait(0.8)
        end
        local npc = findNpcModel({ lower(name) }) or best
        for i = 1, 5 do
            if not active() then return end
            status(T("hid_st_fix", i, name))
            talkTo(npc, 1)
            task.wait(0.4)
        end
        notifyBanner(T("hid_fix_title"), T("hid_fix_done", name), Accent, 4)
    end

    ------------------------------------------------------------------ vòng chạy chính (một luồng duy nhất điều khiển bay)
    task.spawn(function()
        while task.wait(0.4) do
            if not onSea1() then
                if HQ.Chain or HQ.Master or HQ.Scan or HQ.Pending then
                    HQ.Pending = nil
                    HQ.SetFlags(false)
                end
                continue
            end
            if HQ.Pending and not HQ.Picked then
                local job = HQ.Pending
                HQ.Pending, HQ.Executing = nil, job
                pcall(function()
                    if job == "fix" then runFix() else askSecretMaster() end
                end)
                HQ.Executing = nil
                status(T("hid_st_idle"))
                continue
            end
            if HQ.Picked then continue end -- đang đánh boss: đứng yên cho huntStep lo
            if os.clock() < (HQ.GraceUntil or 0) then -- vừa triệu hồi / nhận nhiệm vụ: chờ boss, không bay sang điểm khác
                holdPosition()
                status(L("Đang chờ boss xuất hiện...", "Waiting for the boss to appear..."))
                continue
            end

            local ok, err = pcall(function()
                if HQ.Chain then
                    local idx = HQ.NextStop or nextStop()
                    if not idx then -- không còn đảo nào có việc: dừng, không bay qua bay lại
                        HQ.Visited = nil
                        HQ.SetFlags(false)
                        report()
                        return
                    end
                    HQ.NextStop = nil
                    visitStop(ROUTE[idx], 3)
                    HQ.Visited = HQ.Visited or {}
                    HQ.Visited[idx] = true
                    local n = 0
                    for _ in pairs(HQ.Visited) do n += 1 end
                elseif HQ.Master then
                    if os.clock() - (HQ.AskedAt or 0) > 120 then askSecretMaster() end
                elseif HQ.Scan then
                    if HQ.ScanStep() == 0 then status(T("hid_st_idle")) end
                end
            end)
            if not ok then warn("[BananaOtter][HiddenQuest] " .. tostring(err)) end
        end
    end)
  end)
  if not __okHQ then warn("[BananaOtter][HiddenQuest] " .. tostring(__errHQ)) end
end

-- ═══════════ ĐI TRÊN NƯỚC ═══════════
-- 3 lớp, lớp nào có dữ liệu thì dùng:
--   1) Nâng tấm Map["WaterBase-Plane"] lên (Size.Y = 112, CanCollide = true) → đứng được ngay trên mặt nước.
--   2) Đọc độ cao nước từ Terrain (Water voxel) hoặc từ chính tấm nền, rồi đặt 1 tấm nền vô hình ngay dưới chân.
--   3) Nước không phải Terrain: nhớ độ cao lúc nhân vật bơi rồi đỡ chân ở độ cao đó.
do
  local __okWL, __errWL = pcall(function()
    local Terrain = workspace.Terrain
    local platform, lockedY = nil, nil
    local surfaceY, acc = nil, 1
    local planeRec = nil

    local function findPlane()
        local map = workspace:FindFirstChild("Map")
        local p = map and map:FindFirstChild("WaterBase-Plane")
        if p and p:IsA("BasePart") then return p end
        return nil
    end

    local function applyPlane()
        local p = findPlane()
        if not p then return nil end
        if not planeRec or planeRec.part ~= p then
            planeRec = { part = p, sizeY = p.Size.Y, collide = p.CanCollide }
        end
        if p.Size.Y < 112 then p.Size = Vector3.new(p.Size.X, 112, p.Size.Z) end
        if not p.CanCollide then p.CanCollide = true end
        return p
    end

    local function restorePlane()
        if planeRec then
            local rec = planeRec
            planeRec = nil
            if rec.part and rec.part.Parent then
                pcall(function()
                    rec.part.Size = Vector3.new(rec.part.Size.X, rec.sizeY, rec.part.Size.Z)
                    rec.part.CanCollide = rec.collide
                end)
            end
        end
    end

    local function getPlatform()
        if platform and platform.Parent then return platform end
        local p = Instance.new("Part")
        p.Name = "BO_WaterWalk"
        p.Anchored = true
        p.CanCollide = true
        p.CanTouch = false
        p.CanQuery = false
        p.CastShadow = false
        p.Transparency = 0.35 -- nhìn thấy được: mặt nước thành tấm xanh đặc để biết tính năng đang chạy
        p.Color = Color3.fromRGB(0, 140, 255)
        p.Material = Enum.Material.SmoothPlastic
        p.Size = Vector3.new(90, 1, 90)
        p.CFrame = CFrame.new(0, -5000, 0)
        p.Parent = workspace
        platform = p
        return p
    end

    local function dropPlatform()
        if platform then pcall(function() platform:Destroy() end) end
        platform, lockedY, surfaceY = nil, nil, nil
    end

    -- bắn tia xuống có tính cả nước Terrain (IgnoreWater = false): cách chắc nhất để biết mặt nước ở đâu
    local function rayWaterY(char, pos)
        local ok, res = pcall(function()
            local rp = RaycastParams.new()
            rp.IgnoreWater = false
            rp.FilterType = Enum.RaycastFilterType.Exclude
            rp.FilterDescendantsInstances = platform and { char, platform } or { char }
            local r = workspace:Raycast(pos + Vector3.new(0, 40, 0), Vector3.new(0, -400, 0), rp)
            if r and r.Material == Enum.Material.Water then return r.Position.Y end
            return nil
        end)
        if ok then return res end
        return nil
    end

    local lastMethod = nil
    local function report(m)
        if m ~= lastMethod then
            lastMethod = m
            print("[BananaOtter][WaterWalk] nguồn độ cao nước: " .. tostring(m))
        end
    end

    -- độ cao mặt nước (Terrain) quanh nhân vật; nil nếu không có nước
    local function waterSurfaceY(pos)
        local ok, res = pcall(function()
            local a = Vector3.new(pos.X - 2, pos.Y - 48, pos.Z - 2)
            local b = Vector3.new(pos.X + 2, pos.Y + 16, pos.Z + 2)
            local region = Region3.new(a, b):ExpandToGrid(4)
            local mats, occ = Terrain:ReadVoxels(region, 4)
            local size = mats.Size
            local bottom = region.CFrame.Position.Y - region.Size.Y / 2
            for y = size.Y, 1, -1 do
                for x = 1, size.X do
                    for z = 1, size.Z do
                        local o = occ[x][y][z]
                        if mats[x][y][z] == Enum.Material.Water and o > 0.05 then
                            return bottom + (y - 1) * 4 + o * 4
                        end
                    end
                end
            end
            return nil
        end)
        if ok then return res end
        return nil
    end

    RunService.Heartbeat:Connect(function(dt)
        if not questState.WalkWater then
            if platform then dropPlatform() end
            if planeRec then restorePlane() end
            return
        end
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return end
        local pos = root.Position

        acc += dt
        if acc >= 0.15 then
            acc = 0
            local plane = applyPlane() -- game có thể reset lại kích thước nên áp lại liên tục
            local y = rayWaterY(char, pos)
            if y then
                lockedY = nil
                report("raycast")
            else
                y = waterSurfaceY(pos)
                if y then report("terrain") end
            end
            if y then
                lockedY = nil
            elseif plane then
                report("WaterBase-Plane")
                y = plane.Position.Y + plane.Size.Y / 2
                lockedY = nil
            elseif lockedY then
                -- nước không phải Terrain: giữ độ cao đã khoá lúc đang bơi
                if math.abs(pos.Y - lockedY) > 10 then lockedY = nil else y = lockedY end
            end
            if not y and (hum:GetState() == Enum.HumanoidStateType.Swimming or hum.FloorMaterial == Enum.Material.Water) then
                local legs = (hum.HipHeight > 0) and hum.HipHeight or 2
                lockedY = pos.Y - legs - root.Size.Y / 2 + 1
                y = lockedY
            end
            if not y then report("không tìm thấy nước") end
            surfaceY = y
        end

        -- chỉ đỡ chân khi đang sát/dưới mặt nước (bay cao phía trên thì thôi)
        if surfaceY and pos.Y <= surfaceY + 7 then
            getPlatform().CFrame = CFrame.new(pos.X, surfaceY - 0.5, pos.Z)
        elseif platform then
            platform.CFrame = CFrame.new(0, -5000, 0)
        end
    end)
  end)
  if not __okWL then warn("[BananaOtter][WaterWalk] " .. tostring(__errWL)) end
end

-- ═══════════ XOÁ LAVA (KHÔNG MẤT MÁU) ═══════════
-- Giữ nguyên va chạm (vẫn đứng được trên lava) nhưng tắt CanTouch để lava không "chạm" được nhân vật.
-- Quét cả workspace (không chỉ Map) và nhận cả part nằm trong Model/Folder tên lava, vì Sea 1 đã được làm lại ở Update 30.
do
  local __okLV, __errLV = pcall(function()
    local orig = setmetatable({}, { __mode = "k" })
    local seen = setmetatable({}, { __mode = "k" })
    local active = false
    local WORDS = { "lava", "magma", "molten", "volcan" }
    local function nameHas(n)
        n = string.lower(n)
        for _, w in ipairs(WORDS) do
            if string.find(n, w, 1, true) then return true end
        end
        return false
    end
    local function skipRoot(d)
        for _, nm in ipairs({ "Enemies", "Characters", "NPCs" }) do
            local f = workspace:FindFirstChild(nm)
            if f and d:IsDescendantOf(f) then return true end
        end
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr.Character and d:IsDescendantOf(plr.Character) then return true end
        end
        return false
    end
    local function isLava(d)
        if not d:IsA("BasePart") then return false end
        if skipRoot(d) then return false end
        if d.Material == Enum.Material.CrackedLava or nameHas(d.Name) then return true end
        local p = d.Parent
        for _ = 1, 3 do
            if not p or p == workspace then break end
            if nameHas(p.Name) then return not p:FindFirstChildOfClass("Humanoid") end
            p = p.Parent
        end
        return false
    end
    local function patch(d)
        if seen[d] then return end
        seen[d] = true
        if isLava(d) then
            if orig[d] == nil then orig[d] = d.CanTouch end
            d.CanTouch = false
            d.CanQuery = false
            for _, c in ipairs(d:GetChildren()) do
                if c:IsA("TouchTransmitter") then pcall(function() c:Destroy() end) end
            end
        end
    end
    local function scan()
        local n = 0
        for _, d in ipairs(workspace:GetDescendants()) do
            if not questState.NoLava then return end
            pcall(patch, d)
            n += 1
            if n % 500 == 0 then task.wait() end
        end
    end
    workspace.DescendantAdded:Connect(function(d)
        if questState.NoLava then task.defer(pcall, patch, d) end
    end)
    local lastScan = 0
    task.spawn(function()
        while task.wait(3) do
            if questState.NoLava then
                if not active then
                    active = true
                    lastScan = 0
                    seen = setmetatable({}, { __mode = "k" })
                end
                if os.clock() - lastScan > 15 then
                    scan()
                    lastScan = os.clock()
                end
            elseif active then
                active = false
                for d, v in pairs(orig) do
                    if d.Parent then pcall(function() d.CanTouch = v end) end
                    orig[d] = nil
                end
            end
        end
    end)
  end)
  if not __okLV then warn("[BananaOtter][Lava] " .. tostring(__errLV)) end
end

local function huntStep(seaNum)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return false end
    local target, mobList, label, spot
    local boss
    if questState.AutoBoss or questState.BossPick then
        local alive = questState.Bosses()
        boss = questState.BossPick and alive[questState.BossPick]
        if not boss and questState.BossPick and questState.Hidden and questState.Hidden.PickedModel
            and isRealAliveMob(questState.Hidden.PickedModel) then
            boss = questState.Hidden.PickedModel -- boss nhiệm vụ ẩn tên lạ không có trong danh sách boss
        end
        if not boss and questState.AutoBoss then
            for name, m in pairs(alive) do
                if not (name == "Ice Admiral" and getLevel() < 700) then boss = m break end
            end
        end
    end
    if boss and not boss:IsDescendantOf(workspace) then boss = nil end -- mẫu trong ReplicatedStorage / chưa load: bay tới chỗ spawn
    if boss then
        target, mobList, label = boss, { boss }, boss.Name
    elseif questState.Material then
        local m = questState.Material
        local enemies = workspace:FindFirstChild("Enemies")
        local best = math.huge
        mobList, label = {}, m[1]
        for _, mob in ipairs(enemies and enemies:GetChildren() or {}) do
            local hum = mob:FindFirstChildOfClass("Humanoid")
            local r = mob:FindFirstChild("HumanoidRootPart")
            if hum and r and hum.Health > 0 and table.find(m[2], (string.gsub(mob.Name, "%s*%[.*", ""))) then
                table.insert(mobList, mob)
                local d = (r.Position - root.Position).Magnitude
                if d < best then target, best = mob, d end
            end
        end
        spot = questState.SpawnOf(m[2], seaNum)
        if not target and spot then
            local key = "mat|" .. m[1]
            local points = questState.Coverage(m[2], spot, key)
            local nextPos = questState.CoverNext(points, key, root.Position, 30)
            spot = nextPos and (nextPos - Vector3.new(0, 30, 0)) or (root.Position - Vector3.new(0, 30, 0))
        end
    elseif questState.Nearest then
        local enemies = workspace:FindFirstChild("Enemies")
        local best = 1500
        mobList, label = {}, L("Cày quái gần nhất", "Farm Nearest")
        for _, mob in ipairs(enemies and enemies:GetChildren() or {}) do
            local hum = mob:FindFirstChildOfClass("Humanoid")
            local r = mob:FindFirstChild("HumanoidRootPart")
            if hum and r and hum.Health > 0 and (r.Position - questState.Nearest).Magnitude < 1500 then
                table.insert(mobList, mob)
                local d = (r.Position - root.Position).Magnitude
                if d < best then target, best = mob, d end
            end
        end
        spot = questState.Nearest
    elseif questState.BossPick then
        spot = questState.BossSpawn(questState.BossPick)
        label = questState.BossPick
        if not spot then return false end
    else
        return false -- không có gì để săn: để farm cấp chạy tiếp
    end
    if target and questState.Resting() then
        moveTo(target.HumanoidRootPart.Position + Vector3.new(0, 100, 0), seaNum)
        return true, nil, {}, label
    end
    if target then
        local pos = target.HumanoidRootPart.Position
        if not boss then
            bringMobs(mobList, pos)
            questState.Gather = { list = mobList, center = pos, t = os.clock() }
        end
        moveTo(pos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0), seaNum)
        equipWeapon(getgenv().NghungConfig.WeaponType)
    elseif spot then
        moveTo(spot + Vector3.new(0, 30, 0), seaNum)
    else
        holdPosition()
    end
    return true, target, mobList, label
end
local chest = { list = {}, skip = {}, scanAt = 0, target = nil, since = 0, island = 1, islandAt = 0 }

local function chestStep(seaNum)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local now = os.clock()
    if now - chest.scanAt > 5 then
        chest.scanAt = now
        chest.list = {}
        for _, o in ipairs(workspace:GetDescendants()) do
            if o:IsA("BasePart") and string.match(o.Name, "^Chest%d") then
                table.insert(chest.list, o)
            end
        end
    end
    local function usable(c)
        return c and c:IsDescendantOf(workspace) and c.CanTouch and not c:GetAttribute("IsDisabled")
            and (chest.skip[c] or 0) < now
    end
    if not usable(chest.target) then
        chest.target = nil
        local bestD = math.huge
        for _, c in ipairs(chest.list) do
            if usable(c) then
                local d = (c.Position - root.Position).Magnitude
                if d < bestD then chest.target, bestD = c, d end
            end
        end
        chest.since = 0
    end
    local c = chest.target
    if c then
        if (root.Position - c.Position).Magnitude < 8 then
            if chest.since == 0 then chest.since = now end
            root.CFrame = c.CFrame
            if firetouchinterest then
                pcall(firetouchinterest, root, c, 0)
                pcall(firetouchinterest, root, c, 1)
            end
            if now - chest.since > 1.5 then chest.skip[c] = now + 300 end
        else
            moveTo(c.Position, seaNum)
        end
        return
    end
    -- quanh đây hết rương: bay sang đảo kế tiếp để game tải rương ở đó
    local origin = workspace:FindFirstChild("_WorldOrigin")
    local folder = origin and origin:FindFirstChild("Locations")
    local islands = folder and folder:GetChildren() or {}
    if #islands == 0 then return end
    table.sort(islands, function(a, b) return a.Name < b.Name end)
    local isl = islands[(chest.island - 1) % #islands + 1]
    if not isl:IsA("BasePart") then chest.island += 1 return end
    local goal = isl.Position + Vector3.new(0, 60, 0)
    if (root.Position - goal).Magnitude < 150 then
        if chest.islandAt == 0 then chest.islandAt = now end
        if now - chest.islandAt > 6 then
            chest.island += 1
            chest.islandAt = 0
        end
        holdPosition()
    else
        moveTo(goal, seaNum)
    end
end
local farmQuestName = nil

task.spawn(function()
    while task.wait(0.05) do
        local g = questState.Gather
        if g and os.clock() - g.t < 0.4 and (getgenv().NghungConfig.AutoFarm or questState.Hunting) then
            pcall(bringMobs, g.list, g.center)
        end
        if (getgenv().NghungConfig.AutoFarm or questState.Hunting) and getgenv().NghungConfig.FastAttack and #activeMobList > 0 then
            doFastAttack(activeMobList, primaryMob)
        end
    end
end)

-- Auto Click: cầm gì đánh nấy vào quái xung quanh
task.spawn(function()
    local kinds = { Melee = true, Sword = true, Gun = true, ["Blox Fruit"] = true }
    local center -- điểm gom giữ cố định tới khi quanh đó hết quái
    while task.wait(0.05) do
        local cfg = getgenv().NghungConfig
        local busy = (cfg.AutoFarm or questState.Hunting) and cfg.FastAttack and #activeMobList > 0
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local tool = char and char:FindFirstChildOfClass("Tool")
        local volcanoOk = true
            if cfg.AuraVolcano then
                local map = workspace:FindFirstChild("Map")
                local isle = map and map:FindFirstChild("PrehistoricIsland")
                volcanoOk = root ~= nil and isle ~= nil and (isle:GetPivot().Position - root.Position).Magnitude < 1500
            end
            if cfg.AutoClick and volcanoOk and not busy and root then
            local list, best, bestD = {}, nil, cfg.ReachRadius
            local folder = workspace:FindFirstChild("Enemies")
            for _, mob in ipairs(folder and folder:GetChildren() or {}) do
                if isRealAliveMob(mob) and not questState.IsBad(mob) then
                    local d = (mob.HumanoidRootPart.Position - root.Position).Magnitude
                    if d <= cfg.ReachRadius then
                        table.insert(list, mob)
                        if d <= bestD then best, bestD = mob, d end
                    end
                end
            end
            if best then
                if not tool or not kinds[tool.ToolTip] then tool = equipWeapon(cfg.WeaponType) end
                if not center or (center - root.Position).Magnitude > cfg.ReachRadius then
                    center = best.HumanoidRootPart.Position
                end
                local near = {}
                for _, mob in ipairs(folder:GetChildren()) do
                    if isRealAliveMob(mob) and not questState.IsBad(mob) and not string.find(mob.Name, "Boss", 1, true) then
                        near[#near + 1] = mob
                    end
                end
                pcall(bringMobs, near, center)
                if tool then pcall(doFastAttack, list, best, tool) end
            else
                center = nil
            end
        end
    end
end)

local lastFruitSpawnScan = 0
local cachedFruit, cachedFruitPos, cachedFruitNames = nil, nil, {}
local lastNotifiedFruitSig = ""

workspace.ChildAdded:Connect(function(obj)
    if getgenv().NghungConfig.FindFruit and string.find(string.lower(obj.Name), "fruit", 1, true) then
        lastFruitSpawnScan = 0
    end
end)

task.spawn(function()
    while task.wait(0.12) do
        local seaNum, seaName = getCurrentSea()
        local level = getLevel()

        if (os.clock() - lastFruitSpawnScan) > 0.6 then
            lastFruitSpawnScan = os.clock()
            cachedFruit, cachedFruitPos, cachedFruitNames = findSpawnedFruits()
            local lockedFruit = FruitState.Target
            if lockedFruit and isFruitUsable(lockedFruit) and not FruitBlacklist[lockedFruit] then
                cachedFruit = lockedFruit
                cachedFruitPos = getFruitAnchorPos(lockedFruit)
            end
        end

        local fruitListText = (#cachedFruitNames > 0) and T("fruit_list", table.concat(cachedFruitNames, ", ")) or ""

        if getgenv().NghungConfig.FindFruit and cachedFruit then
            local fruitName = cleanFruitName(cachedFruit.Name)
            local result = collectFruit(cachedFruit, seaNum)
            if result == "ok" then
                activeMobList = {}
                primaryMob = nil
                StatusBar.Text = T("fruit_collecting", seaName, fruitName, fruitListText)
                continue
            end
            holdPosition()
            if result == "collected" then
                Session.Fruits = Session.Fruits + 1
                notifyBanner(T("fruit_got_title"), T("fruit_got_body", fruitName), Accent, 3.5)
                if getgenv().NghungConfig.AutoStoreFruit then
                    task.delay(1.5, storeFruits)
                end
            elseif result == "gone" then
                FruitState.Target = nil
            else
                FruitBlacklist[cachedFruit] = os.clock() + 120
                notifyBanner(T("fruit_skip_title"), T("fruit_skip_body", fruitName), Color3.fromRGB(255, 112, 125), 4.0)
            end
            FruitState.Target = nil
            cachedFruit = nil
            cachedFruitPos = nil
            lastFruitSpawnScan = 0
        end

        if questState.BoltPos then
            activeMobList = {}
            primaryMob = nil
            StatusBar.Text = "  " .. L("Electric: đập mây sét", "Electric: hitting the lightning cloud")
            moveTo(questState.BoltPos, seaNum)
        elseif questState.Tp then
            activeMobList = {}
            primaryMob = nil
            StatusBar.Text = T("tp_going") .. questState.Tp.name
            local char = player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local d = root and (root.Position - questState.Tp.pos).Magnitude
            -- tới sát đích mới tắt bay (đích thấp bị nâng lên khỏi nước nên nới ra)
            if d and (d < 4.5 or (d < 30 and questState.Tp.pos.Y < 12)) then
                questState.Tp = nil
                holdPosition()
                questState.Pin(root.Position, 3)
            else
                moveTo(questState.Tp.pos, not questState.Tp.noPortal and seaNum or nil)
            end
        elseif not getgenv().NghungConfig.AutoChest and (function()
            local busy, target, mobList, label = huntStep(seaNum)
            questState.Hunting = busy
            if busy then
                primaryMob, activeMobList = target, mobList or {}
                StatusBar.Text = "  " .. tostring(label)
            end
            return busy
        end)() then
            -- đang săn boss / nguyên liệu
        elseif getgenv().NghungConfig.AutoChest then
            activeMobList = {}
            primaryMob = nil
            StatusBar.Text = T("farm_chest")
            chestStep(seaNum)
        elseif not getgenv().NghungConfig.AutoFarm then
            stopTween()
            questState.Hunting = false
            activeMobList = {}
            primaryMob = nil
            if getgenv().NghungConfig.FindFruit then
                StatusBar.Text = T("fruit_waiting", seaName, fruitListText)
            else
                StatusBar.Text = T("status_idle", seaName, level, getStatPoints(), fruitListText)
            end
        else

            local freshQuest = questState.BossQuest(getQuestData(level, seaNum), level)
            if questState.Locked and freshQuest
                and (questState.Locked.QuestName ~= freshQuest.QuestName
                    or questState.Locked.QuestIndex ~= freshQuest.QuestIndex) then
                questState.Locked = nil
                questState.NeedSwitch = true
            end
            local q = questState.Locked or freshQuest
            if q and freshQuest then q.Boss = freshQuest.Boss end
            if q then
                questState.CurrentKey = q.QuestName
            end
            if not q then
                activeMobList = {}
                primaryMob = nil
                holdPosition()
                StatusBar.Text = T("status_nosupport", seaName, level, fruitListText)
            else
                local qStatus, isDone, curCount, reqCount = evaluateQuestComplete(q.QuestName)
                local geo = questState.Geo.resolve(q)
                if qStatus == "YES" then questState.Geo.onAccepted(q) end

                if qStatus == "NO" and questState.Locked and os.clock() - questState.AcceptRequestedAt > 10 then
                    questState.Locked = nil
                    q = freshQuest or q
                end

                local needQuest = getgenv().NghungConfig.AutoAcceptQuest
                    and (questState.NeedSwitch == true
                        or qStatus == "NO"
                        or (qStatus == "UNKNOWN" and questState.AwaitingAcceptConfirm))

                -- bảng nhiệm vụ đang ghi quái KHÁC -> huỷ, nhận lại đúng
                if qStatus == "YES" and os.clock() - questState.AcceptRequestedAt > 3 then
                    pcall(function()
                        local frame = player.PlayerGui.Main.Quest
                        local parts = {}
                        for _, o in ipairs(frame:GetDescendants()) do
                            if o:IsA("TextLabel") and o.Visible then table.insert(parts, o.Text) end
                        end
                        local title = string.lower(table.concat(parts, " "))
                        local best = ""
                        local function check(name)
                            local n = string.lower(name)
                            if #n > #best and string.find(title, n, 1, true) then best = n end
                        end
                        for _, list in pairs(require(ReplicatedStorage.Quests)) do
                            for _, info in pairs(list) do
                                for mob in pairs(info.Task or {}) do check(mob) end
                            end
                        end
                        for _, name in ipairs(q.Enemies) do check(name) end
                        if best ~= "" then
                            for _, name in ipairs(q.Enemies) do
                                if string.lower(name) == best then return end
                            end
                            questState.NeedSwitch = true
                        end
                    end)
                end

                -- xong đủ số mà bảng nhiệm vụ vẫn treo quá 4 giây -> huỷ và nhận lại
                if qStatus == "YES" and isDone then
                    questState.DoneSince = questState.DoneSince or os.clock()
                    if os.clock() - questState.DoneSince > 4 then
                        questState.NeedSwitch = true
                        questState.DoneSince = nil
                    end
                else
                    questState.DoneSince = nil
                end

                if qStatus == "YES" then questState.AcceptTries, questState.Assume = 0, nil end

                if needQuest then
                    activeMobList = {}
                    primaryMob = nil
                    StatusBar.Text = T("status_quest", level, q.QuestName, fruitListText)
                    moveTo(geo.npc + Vector3.new(0, 4.5, 0), seaNum)

                    local char = player.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    local stand = geo.npc + Vector3.new(0, 4.5, 0)
                    if stand.X < 50000 and stand.Y < 12 then stand = Vector3.new(stand.X, 12, stand.Z) end
                    local atNpc = root and (root.Position - stand).Magnitude < 4.6 -- tới hẳn trên đầu NPC
                    local npcReady = (not q.NPCName) or geo.npcFound
                    if atNpc and not npcReady then
                        questState.NpcWaitSince = questState.NpcWaitSince or os.clock()
                        holdPosition()
                        questState.Geo.cache = {} -- thử tìm lại NPC mỗi nhịp (NPC load dần khi tới gần)
                        if os.clock() - questState.NpcWaitSince > 12 then npcReady = true end
                    elseif not atNpc then
                        questState.NpcWaitSince = nil
                    end
                    if atNpc and npcReady then
                        holdPosition()
                        local commF = getCommF()
                        -- chờ server cập nhật vị trí, thử lại mỗi 3 giây tới khi bảng nhiệm vụ hiện
                        if commF and os.clock() - questState.AcceptRequestedAt > 3 then
                            task.wait(0.6)
                            if questState.NeedSwitch then
                                pcall(function()
                                    commF:InvokeServer("AbandonQuest")
                                end)
                                task.wait(0.4)
                            end
                            markQuestAcceptRequested(q.QuestName)
                            local okQ, resQ = pcall(function()
                                return commF:InvokeServer("StartQuest", q.QuestName, q.QuestIndex)
                            end)
                            questState.Geo.onAcceptTry(q, geo)
                            questState.NeedSwitch = false
                            questState.Locked = q
                            questState.AcceptTries = (questState.AcceptTries or 0) + 1
                            if questState.AcceptTries >= 3 then
                                questState.AcceptTries = 0
                                -- nhận hụt 3 lần: hiện lý do lên màn hình để chụp lại
                                local seen = {}
                                pcall(function()
                                    for _, o in ipairs(player.PlayerGui:GetDescendants()) do
                                        if #seen < 3 and o:IsA("TextLabel") and o.Visible
                                            and string.find(o.ContentText, "%d+%s*/%s*%d+") then
                                            seen[#seen + 1] = o.Parent.Name .. "." .. o.Name .. "=" .. o.ContentText
                                        end
                                    end
                                end)
                                local info = string.format("%s #%s | ok=%s res=%s | %s", tostring(q.QuestName),
                                    tostring(q.QuestIndex), tostring(okQ), tostring(resQ), table.concat(seen, " ; "))
                                warn("[BO][Quest] " .. info)
                                notifyBanner("Quest debug v6", info, Color3.fromRGB(255, 112, 125), 20)
                            end
                        end
                    end
                else
                    local char = player.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    -- luôn neo ở bãi quái, không lấy NPC nhiệm vụ làm tâm (NPC ở Hot and Cold nằm sát phòng raid)
                    local mobAnchor, mobRange = geo.mob, 1500
                    local coverKey = q.QuestName .. "|" .. q.QuestIndex
                    -- boss đang sống: lấy luôn chỗ boss (kể cả khi boss chưa load)
                    local bossRoot = q.Boss and q.Boss.Parent and q.Boss:FindFirstChild("HumanoidRootPart")
                    if bossRoot then mobAnchor = bossRoot.Position end
                    local points, realPoints, coverRadius = questState.Coverage(q.Enemies, mobAnchor, coverKey)
                    if realPoints then mobRange = math.max(mobRange, coverRadius + 250) end
                    local target, mobList = findEnemies(q.Enemies, mobAnchor, mobRange)
                    -- toạ độ mob chưa chắc đúng (đảo đã đổi chỗ) → có mob cùng tên đang sống ở đâu thì bay thẳng tới đó
                    if not target and root then -- chỉ tìm thêm quanh bãi quái, không đuổi quái cùng tên ở xa
                        target, mobList = findEnemies(q.Enemies, mobAnchor, 2500)
                    end
                    if q.Boss and q.Boss.Parent and q.Boss:FindFirstChild("HumanoidRootPart") then
                        target, mobList = q.Boss, { q.Boss }
                    end

                    local stateTag = ""
                    if reqCount and reqCount > 0 then
                        stateTag = string.format(" [%d/%d]", curCount or 0, reqCount)
                    elseif qStatus == "UNKNOWN" then
                        stateTag = " [CHK]"
                    elseif qStatus == "YES" then
                        stateTag = " [NV]"
                    end

                    if target and isRealAliveMob(target) then
                        questState.MobMissSince = nil
                        primaryMob = target
                        activeMobList = mobList
                        local realTargetPos = target.HumanoidRootPart.Position
                        if farmQuestName ~= q.QuestName .. q.QuestIndex
                            or not farmCenter
                            or (farmCenter - realTargetPos).Magnitude > getgenv().NghungConfig.BringDistance then
                            farmQuestName = q.QuestName .. q.QuestIndex
                            farmCenter = realTargetPos
                            getgenv().BO_LearnedMob[farmQuestName] = realTargetPos -- nhớ chỗ quái thật cho lần sau
                            questState.Geo.cache = {}
                        end
                        if farmCenter and questState.NearBad(farmCenter) then farmCenter = nil end
                        local center = farmCenter or realTargetPos
                        if questState.Resting() then
                            activeMobList, primaryMob = {}, nil -- ngừng đánh, chờ hồi máu trên cao
                            moveTo(center + Vector3.new(0, 100, 0), seaNum)
                        else
                            if farmCenter then
                                bringMobs(mobList, farmCenter)
                                questState.Gather = { list = mobList, center = farmCenter, t = os.clock() }
                            end
                            moveTo(center + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0), seaNum)
                        end
                        equipWeapon(getgenv().NghungConfig.WeaponType)
                        StatusBar.Text = string.format("  Lv.%d • %s%s (%d)%s", level, q.Enemies[1], stateTag, #mobList, fruitListText)
                    else
                        primaryMob = nil
                        activeMobList = {}
                        farmCenter = nil
                        local centerPos = mobAnchor
                        local patrolH = getgenv().NghungConfig.FarmHeight
                        if bossRoot then
                            moveTo(bossRoot.Position + Vector3.new(0, patrolH, 0), seaNum)
                            StatusBar.Text = T("status_goto", q.Enemies[1], stateTag, fruitListText)
                        elseif root then
                            -- có điểm hồi sinh thật thì đi vòng các điểm đó, không thì đứng chờ trên bãi quái
                            local nextPos
                            if realPoints then
                                nextPos = questState.CoverNext(points, coverKey, root.Position, patrolH)
                            else
                                nextPos = mobAnchor + Vector3.new(0, patrolH + 20, 0)
                            end
                            if not nextPos then
                                holdPosition()
                                StatusBar.Text = T("status_wait", stateTag, fruitListText)
                            else
                                moveTo(nextPos, seaNum)
                                if (root.Position - nextPos).Magnitude > 300 then
                                    StatusBar.Text = T("status_goto", q.Enemies[1], stateTag, fruitListText)
                                else
                                    StatusBar.Text = T("status_wait", stateTag, fruitListText)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end)

-- ===== NOEL 2026: Krampus / quái sự kiện / nhặt quà =====
task.defer(xpcall, function()
    local tab = makeTab("Noel", "North Pole & Gift")
    local on = { boss = false, mobs = false, gift = false, chimney = false, box = false, hourly = false }
    local mine -- lệnh bay do tab Noel đặt, chỉ xoá đúng lệnh của mình
    local cache, cacheAt = {}, -100
    local sample -- tên hộp mẫu do người chơi chọn
    local running, anchor, farmPaused = false, nil, false
    local tried = setmetatable({}, { __mode = "k" })
    -- Tên trong game CHƯA xác nhận: sau update bấm "Ghi log" rồi sửa lại nếu cần
    local BOSS_KEYS = { "krampus" }
    local GIFT_KEYS = { "gift", "present" }
    local BOX_MOBS = { "boxed snowman", "present goon", "runaway" }

    local function has(name, keys)
        name = string.lower(name)
        for _, k in ipairs(keys) do
            if string.find(name, k, 1, true) then return true end
        end
        return false
    end
    local function myRoot()
        local c = player.Character
        return c and c:FindFirstChild("HumanoidRootPart")
    end
    local function alive(m)
        local h = m:FindFirstChildOfClass("Humanoid")
        return h and h.Health > 0 and m:FindFirstChild("HumanoidRootPart") ~= nil
    end
    local function findBoss()
        for _, folder in ipairs({ workspace:FindFirstChild("Enemies") or workspace, ReplicatedStorage }) do
            for _, m in ipairs(folder:GetChildren()) do
                if m:IsA("Model") and has(m.Name, BOSS_KEYS) and alive(m) then return m end
            end
        end
    end
    -- quái [Elf]: nhãn có thể nằm ở tên, DisplayName, attribute, tag hoặc chữ trên đầu
    local function elfText(v)
        v = " " .. string.lower(tostring(v)) .. " "
        return string.find(v, "%Aelf%A") ~= nil
    end
    local elfSeen = setmetatable({}, { __mode = "k" })
    local function checkElf(m)
        if elfText(m.Name) then return true end
        local h = m:FindFirstChildOfClass("Humanoid")
        if h and elfText(h.DisplayName) then return true end
        for k, v in pairs(m:GetAttributes()) do
            if elfText(k) and v ~= false then return true end
            if type(v) == "string" and elfText(v) then return true end
        end
        for _, t in ipairs(game:GetService("CollectionService"):GetTags(m)) do
            if elfText(t) then return true end
        end
        for _, d in ipairs(m:GetDescendants()) do
            if d:IsA("TextLabel") and elfText(d.Text) then return true end
        end
        return false
    end
    local function isElf(m)
        local c = elfSeen[m]
        if not c or (not c.yes and os.clock() - c.at > 3) then
            c = { yes = checkElf(m), at = os.clock() }
            elfSeen[m] = c
        end
        return c.yes
    end
    local function findMobs()
        local folder, root = workspace:FindFirstChild("Enemies"), myRoot()
        local list, best, dist = {}, nil, math.huge
        if not folder or not root then return nil, list end
        for _, m in ipairs(folder:GetChildren()) do
            if alive(m) and not has(m.Name, BOSS_KEYS) and (m.Name == "Sweet Thief" or isElf(m)) then
                list[#list + 1] = m
                local d = (m.HumanoidRootPart.Position - root.Position).Magnitude
                if d < dist then best, dist = m, d end
            end
        end
        return best, list
    end
    local function posOf(o)
        if o:IsA("BasePart") then return o.Position end
        if o:IsA("Model") then return o:GetPivot().Position end
    end
    local function world()
        if os.clock() - cacheAt > 5 then
            cacheAt = os.clock()
            local list = {}
            for i, o in ipairs(workspace:GetDescendants()) do
                local n = string.lower(o.Name)
                if (o:IsA("Model") or o:IsA("BasePart"))
                    and (o.Name == sample or has(n, { "gift", "present", "tree" })) then
                    list[#list + 1] = o
                end
                if i % 3000 == 0 then task.wait() end
            end
            cache = list
        end
        return cache
    end
    local function findIslandPos()
        local map = workspace:FindFirstChild("Map")
        local isle = map and map:FindFirstChild("CandyCane")
        local center = isle and isle:FindFirstChild("xmas_center", true)
        if center then
            return center:IsA("Model") and center:GetPivot().Position or center.Position
        end
        if game.PlaceId == 4442272183 then return Vector3.new(-5498, 18, 1200) end
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local folder = origin and origin:FindFirstChild("Locations")
        for _, o in ipairs(folder and folder:GetChildren() or {}) do
            if has(o.Name, { "christmas", "north pole", "winter", "xmas", "santa" }) then return posOf(o) end
        end
    end
    local isleCache, isleAt = nil, -100
    local function islandPos()
        if os.clock() - isleAt > 3 then isleCache, isleAt = findIslandPos(), os.clock() end
        return isleCache
    end
    local function offIsland(pos)
        local center = islandPos()
        return center ~= nil and Vector3.new(pos.X - center.X, 0, pos.Z - center.Z).Magnitude > 700
            or center ~= nil and math.abs(pos.Y - center.Y) > 400
    end
    local chimneyWait, lastNote = 0, -100
    local function note(msg)
        if os.clock() - lastNote > 8 then
            lastNote = os.clock()
            notifyBanner("Noel", msg, Accent, 4)
        end
    end
    -- game báo "Họ đang bận với một đơn quà khác" thì phải chờ, không bấm liên tục
    local function isBusy()
        local gui = player:FindFirstChildOfClass("PlayerGui")
        for _, d in ipairs(gui and gui:GetDescendants() or {}) do
            if d:IsA("TextLabel") and d.Visible
                and (string.find(d.Text, "đang bận", 1, true) or string.find(string.lower(d.Text), "busy", 1, true)) then
                return true
            end
        end
        return false
    end
    local treeSeen
    local function treePos()
        if anchor or treeSeen then return anchor or treeSeen end
        local center = islandPos()
        if center then return center end
        for _, o in ipairs(world()) do
            local n = string.lower(o.Name)
            if o:IsA("Model") and string.find(n, "tree", 1, true)
                and (string.find(n, "christmas", 1, true) or string.find(n, "xmas", 1, true)) then
                treeSeen = o:GetPivot().Position
                return treeSeen
            end
        end
        return islandPos()
    end
    -- tìm vật thể gần nhất theo tên; center = nil thì quét toàn bản đồ đã tải
    local function findObj(keys, center, radius)
        local root = myRoot()
        if not root then return nil end
        local best, bestPos, dist = nil, nil, math.huge
        for _, o in ipairs(world()) do
            if o.Parent and (o:IsA("Model") or o:IsA("BasePart")) and has(o.Name, keys)
                and os.clock() - (tried[o] or -100) > 30
                and not o:FindFirstChildOfClass("Humanoid")
                and not (player.Character and o:IsDescendantOf(player.Character)) then
                local p = posOf(o)
                if p and (not center or (p - center).Magnitude <= radius) then
                    local d = (p - root.Position).Magnitude
                    if d < dist then best, bestPos, dist = o, p, d end
                end
            end
        end
        return best, bestPos
    end
    local function collect(o)
        local list = o:GetDescendants()
        list[#list + 1] = o
        for _, d in ipairs(list) do
            pcall(function()
                if d:IsA("ProximityPrompt") and fireproximityprompt then
                    fireproximityprompt(d)
                elseif d:IsA("ClickDetector") and fireclickdetector then
                    fireclickdetector(d)
                elseif d:IsA("TouchTransmitter") and firetouchinterest and myRoot() then
                    firetouchinterest(myRoot(), d.Parent, 0)
                    firetouchinterest(myRoot(), d.Parent, 1)
                end
            end)
        end
    end
    local hold, face -- chỗ đang đứng yên trên không
    RunService.Heartbeat:Connect(function()
        local root = myRoot()
        if unloaded or not root then return end
        if on.chimney and offIsland and offIsland(root.Position) then
            hold, face = nil, nil
            travel.hoverUntil = 0
            questState.Tp, questState.PinAt = nil, nil
            stopTween()
            return
        end
        if not hold then return end
        root.CFrame = face and CFrame.lookAt(hold, Vector3.new(face.X, hold.Y, face.Z))
            or CFrame.new(hold) * (root.CFrame - root.CFrame.Position)
        root.AssemblyLinearVelocity = Vector3.zero
        travel.hoverUntil = math.max(travel.hoverUntil or 0, os.clock() + 0.5)
    end)
    local function go(name, pos)
        hold, face = nil, nil
        mine = { name = name, pos = pos, hq = true }
        questState.Tp = mine
    end
    -- ở xa thì bay, tới gần thì ghim cố định, không bật tắt lệnh bay liên tục
    local function hover(name, pos, look)
        local root = myRoot()
        if not root then return end
        if (root.Position - pos).Magnitude > 60 then go(name, pos) return end
        if mine and questState.Tp == mine then questState.Tp = nil end
        mine = mine or { name = name, pos = pos }
        questState.PinAt = nil
        if not hold or (hold - pos).Magnitude > 6 then hold = pos end
        face = look
    end
    local function release()
        hold, face = nil, nil
        if mine and questState.Tp == mine then questState.Tp = nil end
        mine = nil
    end
    local function visit(label, o, p)
        local root = myRoot()
        go(label, p + Vector3.new(0, 3, 0))
        if root and (root.Position - p).Magnitude < 12 then
            collect(o)
            task.wait(0.6)
            tried[o] = os.clock()
        end
    end
    -- ===== hộp quà kẹo rải ở các đảo =====
    local boxList, boxAt = {}, -100
    local function isBox(o)
        if not (o:IsA("Model") or o:IsA("BasePart")) then return false end
        if has(o.Name, BOX_MOBS) then return false end
        if sample then return o.Name == sample end
        local n = string.lower(o.Name)
        return has(n, GIFT_KEYS) and not has(n, { "decor", "ornament", "tree", "chimney" })
    end
    local function boxes()
        if os.clock() - boxAt < 2 then return boxList end
        boxAt, boxList = os.clock(), {}
        local folder = workspace:FindFirstChild("ChristmasGiftBoxes")
        if folder and not sample then
            for _, o in ipairs(folder:GetChildren()) do
                if o.Name == "ChristmasGiftBox" and posOf(o) then boxList[#boxList + 1] = o end
            end
            return boxList
        end
        for _, o in ipairs(world()) do
            if o.Parent and isBox(o) and not isBox(o.Parent) and posOf(o)
                and not (player.Character and o:IsDescendantOf(player.Character)) then
                boxList[#boxList + 1] = o
            end
        end
        return boxList
    end
    local hitSince = setmetatable({}, { __mode = "k" })
    local isleIndex, isleSince = 1, nil
    local lastBox, lastPos, lastHit = nil, nil, 0
    local before = setmetatable({}, { __mode = "k" }) -- quái đã có sẵn trước khi đấm hộp
    -- hộp có thể nhả quái: đánh hết quái quanh hộp rồi mới sang hộp khác
    local function clearBoxMobs(root)
        if not lastPos then return false end
        local enemies = workspace:FindFirstChild("Enemies")
        local list, target, dist = {}, nil, math.huge
        for _, m in ipairs(enemies and enemies:GetChildren() or {}) do
            if alive(m) then
                local gap = (m.HumanoidRootPart.Position - lastPos).Magnitude
                if (has(m.Name, BOX_MOBS) and gap < 200) or (not before[m] and gap < 90) then
                    list[#list + 1] = m
                    local d = (m.HumanoidRootPart.Position - root.Position).Magnitude
                    if d < dist then target, dist = m, d end
                end
            end
        end
        if target and os.clock() - lastHit < 60 then
            local p = target.HumanoidRootPart.Position
            equipWeapon(getgenv().NghungConfig.WeaponType)
            bringMobs(list, p)
            hover(target.Name, p + Vector3.new(0, 20, 0))
            if dist < 60 then doFastAttack(list, target) end
            return true
        end
        -- hộp vừa vỡ: đứng chờ một chút cho quái hiện ra
        if lastBox and not lastBox.Parent and os.clock() - lastHit < 0.3 then return true end
        if os.clock() - lastHit >= 4 then lastPos, lastBox = nil, nil end
        return false
    end
    -- đánh thẳng vào hộp bằng lệnh đánh của game (không giả lập chạm, menu mở vẫn chạy)
    local function punchBox(box, tool)
        -- thân hộp nằm trong "GiftBox"; "GiftShine" chỉ là hiệu ứng lấp lánh, đấm vào đó không tính
        local body = box:FindFirstChild("GiftBox") or box
        local part = body:IsA("BasePart") and body
            or body.PrimaryPart or body:FindFirstChildWhichIsA("BasePart", true)
        local root = myRoot()
        if not part or not root then return end
        for _, d in ipairs(box:GetDescendants()) do
            if d:IsA("ClickDetector") and fireclickdetector then pcall(fireclickdetector, d) end
            if d:IsA("ProximityPrompt") and fireproximityprompt then pcall(fireproximityprompt, d) end
        end
        local dir = part.Position - root.Position
        dir = dir.Magnitude > 0.5 and dir.Unit or root.CFrame.LookVector
        pcall(function() if tool then tool:Activate() end end)
        pcall(function()
            local click = tool and tool:FindFirstChild("LeftClickRemote")
            if click then click:FireServer(dir, 1) end
        end)
        local model = box:IsA("Model") and box or part.Parent
        pcall(function()
            local net = ReplicatedStorage.Modules.Net
            net["RE/RegisterAttack"]:FireServer(0)
            net["RE/RegisterHit"]:FireServer(part, { { model, part } }) -- gửi kèm đúng hộp đang đánh
        end)
        -- giả lập tay / vũ khí chạm vào hộp (không đụng tới màn hình)
        if firetouchinterest then
            local hands = { root, player.Character:FindFirstChild("RightHand") or player.Character:FindFirstChild("Right Arm"),
                tool and tool:FindFirstChild("Handle") }
            local parts = body:IsA("BasePart") and { body } or {}
            for _, d in ipairs(body:GetDescendants()) do
                if d:IsA("BasePart") and #parts < 6 then parts[#parts + 1] = d end
            end
            for _, target in ipairs(parts) do
                for _, hand in pairs(hands) do
                    pcall(firetouchinterest, hand, target, 0)
                    pcall(firetouchinterest, hand, target, 1)
                end
            end
        end
    end
    -- đấm mãi không vỡ: copy cấu trúc thật của hộp (một lần) để gửi đi sửa
    local boxLogged = false
    local function logBox(box)
        if boxLogged or not setclipboard then return end
        boxLogged = true
        local lines = {}
        local function add(o)
            local t = { o.ClassName, o:GetFullName() }
            if o:IsA("BasePart") then
                t[#t + 1] = "size=" .. tostring(o.Size) .. " touch=" .. tostring(o.CanTouch)
                    .. " query=" .. tostring(o.CanQuery) .. " trong_suot=" .. o.Transparency
            end
            for k, v in pairs(o:GetAttributes()) do t[#t + 1] = k .. "=" .. tostring(v) end
            for _, tag in ipairs(game:GetService("CollectionService"):GetTags(o)) do t[#t + 1] = "tag:" .. tag end
            lines[#lines + 1] = table.concat(t, " | ")
        end
        add(box)
        for _, d in ipairs(box:GetDescendants()) do add(d) end
        pcall(setclipboard, table.concat(lines, "\n"))
        note("Hộp không vỡ: đã copy cấu trúc hộp, hãy dán gửi lại")
    end
    -- hộp đã vỡ nhưng model còn nán lại: mọi khối đã ẩn hết
    local wasVisible = setmetatable({}, { __mode = "k" }) -- chỉ coi là vỡ khi trước đó từng nhìn thấy
    local function broken(box)
        if not box.Parent then return true end
        local body = box:FindFirstChild("GiftBox") or box
        local parts = body:GetDescendants()
        parts[#parts + 1] = body
        for _, p in ipairs(parts) do
            if p:IsA("BasePart") then
                if p.Transparency < 0.95 then wasVisible[box] = true return false end
            end
        end
        return wasVisible[box] == true
    end
    local function hitBox()
        local root = myRoot()
        if clearBoxMobs(root) then return end
        local best, bestPos, dist = nil, nil, math.huge
        for _, o in ipairs(boxes()) do
            if o.Parent and os.clock() - (tried[o] or -100) > 60 and not broken(o) then
                local pos = posOf(o)
                local d = (pos - root.Position).Magnitude
                if d < dist then best, bestPos, dist = o, pos, d end
            end
        end
        if best then
            isleSince = nil
            if dist > 14 then
                go("Hộp kẹo", bestPos + Vector3.new(0, 2, 5))
                return
            end
            hover("Hộp kẹo", bestPos + Vector3.new(0, 2, 5), bestPos)
            if best ~= lastBox then
                table.clear(before)
                local enemies = workspace:FindFirstChild("Enemies")
                for _, m in ipairs(enemies and enemies:GetChildren() or {}) do before[m] = true end
            end
            local tool = equipWeapon("Melee")
            for _ = 1, 12 do -- đấm dồn, hộp vỡ thì dừng ngay
                if broken(best) or unloaded then break end
                punchBox(best, tool)
                task.wait(0.08)
            end
            lastBox, lastPos, lastHit = best, bestPos, os.clock()
            hitSince[best] = hitSince[best] or os.clock()
            if not broken(best) and os.clock() - hitSince[best] > 6 then
                logBox(best)
                tried[best], hitSince[best] = os.clock(), nil
            end
            return
        end
        -- đảo hiện tại hết hộp: bay sang đảo kế tiếp để game tải hộp ở đó
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local folder = origin and origin:FindFirstChild("Locations")
        local isles = {}
        for _, o in ipairs(folder and folder:GetChildren() or {}) do
            if o.Name ~= "Sea" and posOf(o) then isles[#isles + 1] = o end
        end
        if #isles == 0 then note("Không thấy hộp quà gần đây") return end
        table.sort(isles, function(a, b) return a.Name < b.Name end)
        local isle = isles[(isleIndex - 1) % #isles + 1]
        local goal = posOf(isle) + Vector3.new(0, 80, 0)
        if (root.Position - goal).Magnitude > 60 then
            go(isle.Name, goal)
        else
            isleSince = isleSince or os.clock()
            if os.clock() - isleSince > 4 then isleIndex, isleSince = isleIndex + 1, nil end
        end
    end
    local function pickSample()
        local root = myRoot()
        if not root then return end
        local best, dist = nil, math.huge
        for _, part in ipairs(workspace:GetPartBoundsInRadius(root.Position, 15)) do
            if not part:IsDescendantOf(player.Character) then
                local o, hit = part, nil
                while o and o ~= workspace do
                    if has(o.Name, { "gift", "present", "box" }) then hit = o end
                    o = o.Parent
                end
                if not hit and part.Size.Magnitude < 12 then hit = part:FindFirstAncestorOfClass("Model") or part end
                local d = (part.Position - root.Position).Magnitude
                if hit and hit ~= workspace and d < dist then best, dist = hit, d end
            end
        end
        if best then
            sample, boxAt, cacheAt = best.Name, -100, -100
            note("Đã chọn hộp mẫu: " .. sample)
        else
            note("Không thấy hộp, hãy đứng sát hộp quà")
        end
    end
    local function runEsp()
        task.spawn(function()
            local espGui = Instance.new("ScreenGui")
            espGui.Name = "BananaOtterBoxEsp"
            espGui.ResetOnSpawn = false
            espGui.Parent = (gethui and gethui()) or player:WaitForChild("PlayerGui")
            note("ESP: đang thấy " .. #boxes() .. " hộp quà")
            local marks = {}
            while on.esp and not unloaded do
                local root, seen = myRoot(), {}
                for _, o in ipairs(boxes()) do
                    local part = o:IsA("BasePart") and o or o:FindFirstChildWhichIsA("BasePart", true)
                    if part and o.Parent then
                        local g = marks[o]
                        if not g then
                            g = Instance.new("BillboardGui")
                            g.Size = UDim2.new(0, 90, 0, 30)
                            g.AlwaysOnTop = true
                            g.Adornee = part
                            local l = Instance.new("TextLabel")
                            l.Size = UDim2.new(1, 0, 1, 0)
                            l.BackgroundTransparency = 1
                            l.TextColor3 = Color3.fromRGB(255, 80, 80)
                            l.TextStrokeTransparency = 0
                            l.TextSize = 13
                            l.Parent = g
                            g.Parent = espGui
                            marks[o] = g
                        end
                        local d = root and math.floor((part.Position - root.Position).Magnitude) or 0
                        local l = g:FindFirstChildOfClass("TextLabel")
                        if l then l.Text = "🎁 " .. d .. "m" end
                        seen[o] = true
                    end
                end
                for o, g in pairs(marks) do
                    if not seen[o] then g:Destroy() marks[o] = nil end
                end
                task.wait(1)
            end
            espGui:Destroy()
        end)
    end
    local function clickDialog()
        local gui = player:FindFirstChildOfClass("PlayerGui")
        local main = gui and gui:FindFirstChild("Main")
        for _, b in ipairs(main and main:GetDescendants() or {}) do
            if b:IsA("GuiButton") and b.AbsoluteSize.X > 0 then
                local shown, inDialog, a = true, false, b
                while a and a ~= main do
                    if a:IsA("GuiObject") and not a.Visible then shown = false end
                    if string.find(string.lower(a.Name), "dialog", 1, true) then inDialog = true end
                    a = a.Parent
                end
                local label = b:IsA("TextButton") and b.Text ~= "" and b or b:FindFirstChildWhichIsA("TextLabel", true)
                local t = label and string.lower(label.Text) or ""
                -- không bấm lựa chọn đổi tất lấy lượt mới, hay lựa chọn từ chối
                if shown and inDialog and not has(t, { "stocking", "tất", "trade", "đổi", "không", "bye", "tạm biệt" })
                    and has(t, { "deliver", "giao", "gift", "quà", "find", "tìm", "give", "đưa", "help", "giúp" }) then
                    local inset = game:GetService("GuiService"):GetGuiInset()
                    local x = b.AbsolutePosition.X + b.AbsoluteSize.X / 2
                    local y = b.AbsolutePosition.Y + b.AbsoluteSize.Y / 2 + inset.Y
                    pcall(function()
                        local vim = game:GetService("VirtualInputManager")
                        vim:SendTouchEvent(8, 0, x, y)
                        task.wait(0.05)
                        vim:SendTouchEvent(8, 2, x, y)
                    end)
                    return true
                end
            end
        end
        return false
    end
    local chimneyGlide -- gán khi đã có hàm bay riêng
    -- mở thoại NPC: ưu tiên prompt / click detector, không có mới chạm một cái vào NPC
    local function realTap(pos)
        for _, part in ipairs(workspace:GetPartBoundsInRadius(pos, 6)) do
            local prompt = part:FindFirstChildOfClass("ProximityPrompt")
            if prompt and fireproximityprompt then fireproximityprompt(prompt) return end
            local click = part:FindFirstChildOfClass("ClickDetector")
            if click and fireclickdetector then fireclickdetector(click) return end
        end
        local cam = workspace.CurrentCamera
        cam.CFrame = CFrame.lookAt(cam.CFrame.Position, pos)
        task.wait(0.1)
        local pt = cam:WorldToViewportPoint(pos)
        pcall(function()
            local vim = game:GetService("VirtualInputManager")
            if game:GetService("UserInputService").TouchEnabled then
                vim:SendTouchEvent(7, 0, pt.X, pt.Y)
                task.wait(0.05)
                vim:SendTouchEvent(7, 2, pt.X, pt.Y)
            else
                vim:SendMouseButtonEvent(pt.X, pt.Y, 0, true, game, 0)
                task.wait(0.05)
                vim:SendMouseButtonEvent(pt.X, pt.Y, 0, false, game, 0)
            end
        end)
    end
    local function talk(name, fallback)
        local root = myRoot()
        local folder = workspace:FindFirstChild("NPCs")
        local npc = folder and folder:FindFirstChild(name)
        local pos = npc and posOf(npc) or fallback
        if (root.Position - pos).Magnitude > 10 then
            if on.chimney and name == "Santa Claus" then
                if offIsland(root.Position) or not chimneyGlide(pos + Vector3.new(0, 2, 4)) then return false end
            else
                go(name, pos + Vector3.new(0, 1, 4))
                return false
            end
        end
        hover(name, pos + Vector3.new(0, 1, 4), pos)
        realTap(pos)
        task.wait(1.5)
        if not clickDialog() then note("Hãy tự chọn nhiệm vụ trong khung thoại của " .. name) end
        task.wait(2)
        clickDialog()
        return true
    end
    -- ===== bay riêng cho ống khói (các kiểu bay khác giữ nguyên) =====
    local needSanta = true
    local house -- đang ở trong nhà nào
    local fails = setmetatable({}, { __mode = "k" })
    local function takeOver() -- giữ nhân vật, ngắt lệnh bay chung
        mine = mine or { name = "Chimney" }
        questState.Tp, questState.PinAt = nil, nil
        face = nil
        stopTween()
    end
    local flightAt = 0
    local function userFarm() return (questState.FarmOnAt or -1) > flightAt end -- vừa bấm bật farm cấp
    local function glide(goal)
        if userFarm() then return false end
        takeOver()
        local root = myRoot()
        if not root then return false end
        hold = root.Position
        local speed = getgenv().NghungConfig.FastFly and getgenv().NghungConfig.FastFlySpeed or 190
        while on.chimney and not unloaded and myRoot() and not userFarm() do
            if offIsland(myRoot().Position) then hold = nil return false end
            local diff = goal - hold
            local step = speed * task.wait()
            if diff.Magnitude <= step then hold = goal task.wait(0.15) return true end
            hold = hold + diff.Unit * step
        end
        return false
    end
    -- thả cho rơi tự nhiên, bật va chạm để lọt đúng lòng ống khói
    local function drop()
        hold, face, mine = nil, nil, { name = "Chimney" }
        travel.hoverUntil = 0
        questState.Tp, questState.PinAt = nil, nil
        holdPosition()
        local t0, last = os.clock(), myRoot() and myRoot().Position
        while on.chimney and not unloaded and not userFarm() and os.clock() - t0 < 8 do
            task.wait(0.05)
            local char, root = player.Character, myRoot()
            if not root then return false end
            if (root.Position - last).Magnitude > 100 then return true end -- đã được đưa vào nhà
            last = root.Position
            questState.Tp, questState.PinAt = nil, nil
            travel.hoverUntil = 0
            stopTween()
            for _, n in ipairs({ "HumanoidRootPart", "UpperTorso", "LowerTorso", "Torso", "Head" }) do
                local part = char:FindFirstChild(n)
                if part then part.CanCollide = true end
            end
        end
        return false
    end
    -- chờ đoạn giới thiệu trong nhà chạy xong (camera trả về, nhân vật đi lại được)
    local function waitIntro()
        local t0 = os.clock()
        note("Đang chờ giới thiệu xong")
        task.wait(5)
        while on.chimney and not unloaded and os.clock() - t0 < 30 do
            local cam, char, root = workspace.CurrentCamera, player.Character, myRoot()
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if root and hum and cam.CameraType ~= Enum.CameraType.Scriptable
                and not root.Anchored and hum.WalkSpeed > 0 then
                break
            end
            task.wait(0.5)
        end
        task.wait(1)
    end
    local function walk(pos)
        local char, root = player.Character, myRoot()
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or not root then return end
        hum:MoveTo(pos)
        local t0 = os.clock()
        while on.chimney and myRoot() and os.clock() - t0 < 2.5 do
            local d = myRoot().Position - pos
            if Vector3.new(d.X, 0, d.Z).Magnitude < 4 then break end
            task.wait(0.1)
        end
    end
    local function findNpc(from)
        local best, dist = nil, 80
        for _, part in ipairs(workspace:GetPartBoundsInRadius(from, 80)) do
            local m = part:FindFirstAncestorOfClass("Model")
            if m and m:FindFirstChildOfClass("Humanoid") and not game:GetService("Players"):GetPlayerFromCharacter(m) then
                local d = (m:GetPivot().Position - from).Magnitude
                if d < dist then best, dist = m, d end
            end
        end
        return best
    end
    local function saidDone()
        local gui = player:FindFirstChildOfClass("PlayerGui")
        for _, d in ipairs(gui and gui:GetDescendants() or {}) do
            if d:IsA("TextLabel") and d.Visible
                and (string.find(d.Text, "xong hết", 1, true) or string.find(d.Text, "ống khói thôi", 1, true)
                    or string.find(string.lower(d.Text), "back up", 1, true)) then
                return true
            end
        end
        return false
    end
    -- lò sưởi: ưu tiên chỗ có mũi tên chỉ xuống, sau đó mới tìm theo tên
    local function findExit(from)
        for _, holder in ipairs({ player:FindFirstChildOfClass("PlayerGui"), workspace }) do
            for _, g in ipairs(holder:GetDescendants()) do
                if g:IsA("BillboardGui") and g.Enabled then
                    local a = g.Adornee or g.Parent
                    local model = a and a:FindFirstAncestorOfClass("Model")
                    if a and (a:IsA("BasePart") or a:IsA("Attachment"))
                        and not (model and model:FindFirstChildOfClass("Humanoid")) then
                        local pos = a:IsA("Attachment") and a.WorldPosition or a.Position
                        if (pos - from).Magnitude < 80 then return pos end
                    end
                end
            end
        end
        for _, part in ipairs(workspace:GetPartBoundsInRadius(from, 80)) do
            if has(part:GetFullName(), { "fireplace", "exit" }) then return part.Position end
        end
    end
    -- nhà có thể ra lính canh: đi bộ tới đánh, không bay
    local function fightInside(root)
        local enemies = workspace:FindFirstChild("Enemies")
        local list, target, dist = {}, nil, 80
        for _, m in ipairs(enemies and enemies:GetChildren() or {}) do
            if alive(m) then
                local d = (m.HumanoidRootPart.Position - root.Position).Magnitude
                if d < 80 then list[#list + 1] = m end
                if d < dist then target, dist = m, d end
            end
        end
        if not target then return false end
        local hum = player.Character:FindFirstChildOfClass("Humanoid")
        equipWeapon(getgenv().NghungConfig.WeaponType)
        if hum and dist > 6 then hum:MoveTo(target.HumanoidRootPart.Position) end
        if dist < 60 then doFastAttack(list, target) end
        return true
    end
    local function houseStep()
        local root = myRoot()
        if not root then return end
        if (root.Position - house.entry).Magnitude > 150 then -- game đã đưa ra ngoài
            tried[house.chimney], house = os.clock(), nil
            return
        end
        hold, face = nil, nil
        travel.hoverUntil = 0
        questState.Tp, questState.PinAt = nil, nil
        stopTween()
        mine = mine or { name = "Chimney" }
        if fightInside(root) then house.at = os.clock() return end
        if not house.done then
            local npc = findNpc(root.Position)
            if npc then
                local pos = npc:GetPivot().Position
                local away = myRoot().Position - pos
                away = Vector3.new(away.X, 0, away.Z)
                if away.Magnitude > 7 then
                    walk(pos + away.Unit * 4) -- đi bộ tới trước mặt NPC
                end
                if myRoot() and (myRoot().Position - pos).Magnitude <= 10 then
                    house.talked = true
                    for _, d in ipairs(npc:GetDescendants()) do
                        if d:IsA("ProximityPrompt") and fireproximityprompt then fireproximityprompt(d) end
                    end
                    realTap(pos)
                    task.wait(1.5)
                    for _ = 1, 6 do -- bấm hết các câu thoại
                        if not clickDialog() then break end
                        task.wait(1)
                    end
                end
            end
            local spent = os.clock() - house.at
            house.done = saidDone() or (house.talked and spent > 25) or spent > 60
            return
        end
        local exit = findExit(root.Position)
        if exit then
            walk(exit)
            local r = myRoot()
            if r and (r.Position - house.entry).Magnitude < 150 then
                local d = Vector3.new(exit.X - house.entry.X, 0, exit.Z - house.entry.Z)
                if d.Magnitude > 1 then walk(exit + d.Unit * 5) end
            end
            r = myRoot()
            if r and (r.Position - house.entry).Magnitude < 150 then -- chưa lên: nhảy trong lò sưởi
                local hum = player.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.Jump = true end
                for _, part in ipairs(workspace:GetPartBoundsInRadius(r.Position, 10)) do
                    local prompt = part:FindFirstChildOfClass("ProximityPrompt")
                    if prompt and fireproximityprompt then fireproximityprompt(prompt) end
                end
                task.wait(1)
            end
        else
            note("Hãy tự đi vào lò sưởi để leo lên")
            task.wait(1)
        end
    end
    local flying = false -- đang bay một lần tới miệng ống theo nút bấm
    local function indoorNow()
        local root = myRoot()
        if not root then return false end
        local center = islandPos()
        if center and (root.Position - center).Magnitude < 300 then return false end
        local params = RaycastParams.new()
        params.FilterDescendantsInstances = { player.Character }
        params.FilterType = Enum.RaycastFilterType.Exclude
        if not workspace:Raycast(root.Position, Vector3.new(0, 80, 0), params) then return false end -- không có trần
        local npc = findNpc(root.Position)
        return npc ~= nil and npc.Name ~= "Santa Claus" and npc.Name ~= "Tree Elf"
    end
    chimneyGlide = function(goal)
        local ok = glide(goal)
        hold = nil
        return ok
    end
    local function chimneyShape(c)
        if c:IsA("BasePart") then return c.Position, c.Position.Y + c.Size.Y / 2 end
        local cf, size = c:GetBoundingBox()
        return cf.Position, cf.Position.Y + size.Y / 2
    end
    local nextJump = 0
    local function autoJump(c)
        if flying then return end
        flying, flightAt = true, os.clock()
        local ok, err = pcall(function()
            local pos, top = chimneyShape(c)
            local mouth = Vector3.new(pos.X, top, pos.Z)
            if not (glide(mouth + Vector3.new(0, 30, 0)) and glide(mouth + Vector3.new(0, 4, 0))) then return end
            if drop() then
                tried[c], fails[c] = os.clock(), nil
                local r = myRoot()
                if r then house = { chimney = c, entry = r.Position, at = os.clock(), fresh = true } end
            elseif not userFarm() then
                fails[c] = (fails[c] or 0) + 1
                if fails[c] >= 3 then tried[c], fails[c] = os.clock(), nil end
            end
        end)
        flying, hold = false, nil
        nextJump = os.clock() + 3
        if not ok then warn("[Noel] " .. tostring(err)) end
    end
    local function chimneyStep(manual)
        local root = myRoot()
        if needSanta then
            if talk("Santa Claus", Vector3.new(-5445, 22, 1215)) then needSanta = false end
            return true
        end
        local map = workspace:FindFirstChild("Map")
        local isle = map and map:FindFirstChild("CandyCane")
        local event = isle and isle:FindFirstChild("ChristmasEvent")
        if not event or offIsland(root.Position) then
            note("Giao quà không tự bay xa: hãy bấm la bàn để tới đảo Noel")
            return
        end
        local best, dist = nil, math.huge
        for _, c in ipairs(event:GetChildren()) do
            if c.Name == "ChristmasChimney" and os.clock() - (tried[c] or -1e9) > 1800 then
                local d = (chimneyShape(c) - root.Position).Magnitude
                if d < dist then best, dist = c, d end
            end
        end
        if not best then note("Đã hết nhà, 30 phút nữa nhận đợt mới") needSanta, chimneyWait = true, os.clock() + 1800 return end
        if manual and not on.chimney then note("Hãy bật Auto giao quà trước") return end
        autoJump(best)
    end
    local function flyToMouth(manual)
        if myRoot() and not flying then chimneyStep(manual) end
    end
    local nextSummon = 0
    local function summonStep()
        if os.clock() < nextSummon then return false end
        if talk("Tree Elf", Vector3.new(-5714, 31, 1031)) then
            nextSummon = os.clock() + 300
            task.wait(3)
            local center = myRoot().Position
            for _, o in ipairs(workspace:GetDescendants()) do
                if (o:IsA("Model") or o:IsA("BasePart")) and has(o.Name, { "krampus", "portal" }) then
                    local pos = posOf(o)
                    if pos and (pos - center).Magnitude < 300 then
                        go("Cổng Krampus", pos)
                        task.wait(4)
                        break
                    end
                end
            end
        end
        return true
    end
    local FRUIT_START = 1798174800 -- 25/12 05:00 UTC = 12:00 trưa giờ VN
    local FRUIT_END = 1798340400   -- 27/12 03:00 UTC = 10:00 sáng giờ VN
    local function fruitOpen()
        return os.time() >= FRUIT_START and os.time() < FRUIT_END
    end
    local function fruitNotice()
        if os.time() < FRUIT_START then
            notifyBanner("Noel", "Quà trái miễn phí CHƯA mở: từ 12:00 trưa 25/12 (giờ VN). Cứ bật sẵn, tới giờ tự chạy", Accent, 8)
        elseif os.time() >= FRUIT_END then
            notifyBanner("Noel", "Quà trái miễn phí đã hết (10:00 ngày 27/12)", Accent, 6)
        end
    end
    local farmTold = false
    local function step()
        local root = myRoot()
        if not root then return end
        if flying then return end
        if getgenv().NghungConfig.AutoFarm and not farmPaused then
            release()
            if not farmTold then
                farmTold = true
                note("Đang farm level: auto Noel tạm nghỉ, tắt farm để chạy")
            end
            return
        end
        farmTold = false
        if on.chimney then
            mine = mine or { name = "Chimney" }
            questState.Tp = nil
            if not house and offIsland(myRoot().Position) and not indoorNow() then
                note("Đang ở ngoài đảo Noel: script đứng yên, không bay")
                return
            end
            if not house and indoorNow() then
                waitIntro()
                if myRoot() then house = { chimney = {}, entry = myRoot().Position, at = os.clock() } end
            end
            if house and house.fresh then
                waitIntro()
                local r = myRoot()
                if not r or not house then return end
                house.entry, house.at, house.fresh = r.Position, os.clock(), nil
            end
            if house then houseStep() return end
            if os.clock() >= chimneyWait then
                if needSanta then
                    if talk("Santa Claus", Vector3.new(-5445, 22, 1215)) then needSanta = false end
                elseif os.clock() >= nextJump then
                    flyToMouth()
                end
                return
            end
        else
            house = nil
        end
        if questState.Resting() then
            go("Rest", root.Position + Vector3.new(0, 90, 0))
            return
        end
        local minute = os.date("!*t").min
        if on.hourly and fruitOpen() and (minute >= 58 or minute <= 3) then
            local center = treePos()
            if center then
                local g, p = findObj(GIFT_KEYS, center, 250)
                if g then visit("Gift", g, p) else go("Tree", center + Vector3.new(0, 5, 0)) end
                return
            end
        end
        if on.box and lastPos and clearBoxMobs(root) then return end
        local target, list
        if on.boss then
            target = findBoss()
            list = { target }
        end
        if not target and on.mobs then
            target, list = findMobs()
            local enemies = workspace:FindFirstChild("Enemies")
            if not target and enemies and not on.box then
                local dist = 600
                for _, m in ipairs(enemies:GetChildren()) do
                    if alive(m) then
                        list[#list + 1] = m
                        local d = (m.HumanoidRootPart.Position - root.Position).Magnitude
                        if d < dist then target, dist = m, d end
                    end
                end
            end
            if target then bringMobs(list, target.HumanoidRootPart.Position) end
        end
        if target then
            local p = target.HumanoidRootPart.Position
            equipWeapon(getgenv().NghungConfig.WeaponType)
            hover(target.Name, p + Vector3.new(0, 20, 0))
            if (root.Position - p).Magnitude < 60 then doFastAttack(list, target) end
            return
        end
        if on.gift and fruitOpen() then
            local center = treePos()
            if center then
                local g, p = findObj(GIFT_KEYS, center, 250)
                if g then visit("Gift", g, p) return end
            end
        end
        if on.box then hitBox() return end
        -- chưa có Krampus: thử nộp đồ cho Tree Elf, thiếu thì đập hộp kiếm thêm
        if on.boss then
            if summonStep() then return end
            hitBox()
            return
        end
        if on.mobs and not on.box then
            local isle = islandPos()
            if isle and (root.Position - isle).Magnitude > 300 then
                go("Đảo Noel", isle + Vector3.new(0, 60, 0))
                return
            end
            note("Đang chờ quái ra")
        end
        release()
    end
    local function start()
        if running then return end
        running = true
        local pausedAt = 0
        local cfg = getgenv().NghungConfig
        -- chỉ tạm dừng cày cấp khi tab Noel đang thật sự có việc, rảnh thì cày tiếp
        local function resume()
            if farmPaused and not unloaded and (questState.FarmOffAt or -1) < pausedAt then cfg.AutoFarm = true end
            farmPaused = false
        end
        task.spawn(function()
            while (on.boss or on.mobs or on.gift or on.chimney or on.box or on.hourly) and not unloaded do
                if cfg.AutoFarm and (questState.FarmOnAt or -1) > pausedAt then farmPaused = false end
                local began = os.clock()
                local ok, err = pcall(step)
                if not ok then warn("[Noel] " .. tostring(err)) task.wait(1) end
                if (questState.FarmOnAt or -1) >= began then
                    release()
                elseif mine and cfg.AutoFarm then
                    farmPaused, pausedAt, cfg.AutoFarm = true, os.clock(), false
                    questState.Release()
                    if mine then questState.Tp = mine end
                elseif not mine and farmPaused then
                    resume()
                end
                task.wait(0.08)
            end
            running = false
            release()
            holdPosition()
            resume()
        end)
    end
    local function toggle(key, label)
        makeToggle(tab, label, false, function(v)
            on[key] = v
            if v and (key == "gift" or key == "hourly") then fruitNotice() end
            if v and key == "chimney" then
                notifyBanner("Noel", "Tự nhận quà, tự xuống ống khói. Nhớ đóng menu và tắt auto khác", Accent, 8)
            end
            if v then start() end
        end)
    end
    questState.Stoppers = questState.Stoppers or {}
    table.insert(questState.Stoppers, function()
        for key in pairs(on) do on[key] = false end
        for _, label in ipairs({ "Auto Farm Candy (quái [Elf])", "Auto Krampus (kiếm đồ, gọi, đánh)", "Nhặt quà dưới cây (trái miễn phí)",
            "Auto giao quà ống khói (tự động)", "Auto đấm hộp quà lấy kẹo", "Canh quà mỗi giờ ở cây (phút 58-03)" }) do
            local set = questState.Paint and questState.Paint[label]
            if set then set(false) end
        end
        release()
    end)
    toggle("mobs", "Auto Farm Candy (quái [Elf])")
    toggle("boss", "Auto Krampus (kiếm đồ, gọi, đánh)")
    toggle("gift", "Nhặt quà dưới cây (trái miễn phí)")
    toggle("chimney", "Auto giao quà ống khói (tự động)")
    makeActionBtn(tab, "Thử lại ống khói gần nhất", Accent, function() flyToMouth(true) end)
    toggle("box", "Auto đấm hộp quà lấy kẹo")
    local espRows, had = {}, {}
    for _, c in ipairs(questState.EspTab:GetChildren()) do had[c] = true end
    makeToggle(questState.EspTab, "ESP hộp quà Noel", false, function(v)
        on.esp = v
        if v then runEsp() end
    end)
    for _, c in ipairs(questState.EspTab:GetChildren()) do
        if not had[c] and c:IsA("GuiObject") then espRows[#espRows + 1] = c end
    end
    makeActionBtn(tab, "Chọn hộp mẫu (đứng sát hộp kẹo rồi bấm)", Accent, pickSample)
    toggle("hourly", "Canh quà mỗi giờ ở cây (phút 58-03)")
    makeActionBtn(tab, "Bay tới đảo Noel", Accent, function()
        local p = islandPos()
        if p then
            questState.Tp = { name = "North Pole", pos = p + Vector3.new(0, 60, 0) }
        else
            note("Chưa thấy đảo Noel, hãy bấm nút la bàn của game")
        end
    end)
    makeActionBtn(tab, "Lưu chỗ cây thông (đứng cạnh cây rồi bấm)", Accent, function()
        local r = myRoot()
        if r then
            anchor = r.Position
            notifyBanner("Noel", "Đã lưu vị trí cây thông", Accent, 3)
        end
    end)
    makeActionBtn(tab, "Ghi log tên quái / quà", Accent, function()
        local out = {}
        for _, folder in ipairs({ workspace:FindFirstChild("Enemies") or workspace, ReplicatedStorage }) do
            for _, m in ipairs(folder:GetChildren()) do
                if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") then out[#out + 1] = "MOB " .. m.Name end
            end
        end
        for _, o in ipairs(workspace:GetDescendants()) do
            if has(o.Name, { "gift", "present", "tree", "krampus", "candy", "chimney", "santa", "decor", "zioles" }) then
                out[#out + 1] = o.ClassName .. " " .. o:GetFullName()
            end
        end
        -- thêm chữ trên đầu quái và các nút tương tác để sửa đúng tên
        local enemies = workspace:FindFirstChild("Enemies")
        for _, m in ipairs(enemies and enemies:GetChildren() or {}) do
            local info = { "ENEMY " .. m.Name }
            for k, v in pairs(m:GetAttributes()) do info[#info + 1] = k .. "=" .. tostring(v) end
            for _, d in ipairs(m:GetDescendants()) do
                if d:IsA("TextLabel") then info[#info + 1] = "text:" .. d.Text end
            end
            out[#out + 1] = table.concat(info, " | ")
        end
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("ProximityPrompt") then
                out[#out + 1] = "PROMPT " .. d.ActionText .. " / " .. d.ObjectText .. " @ " .. d:GetFullName()
            end
        end
        local ok = writefile and pcall(writefile, "BananaOtter_Noel_dump.txt", table.concat(out, "\n"))
        notifyBanner("Noel", ok and "Đã ghi BananaOtter_Noel_dump.txt" or "Executor không ghi được file", Accent, 4)
    end)
    -- tab Noel chỉ hiện trong thời gian sự kiện (mốc UTC, không phụ thuộc múi giờ máy)
    local EVENT_START = 1798120800 -- 24/12/2026 14:00 UTC (21:00 giờ VN)
    local EVENT_END = 1799038800   -- 04/01/2027 05:00 UTC (12:00 giờ VN)
    task.spawn(function()
        local shown
        while not unloaded do
            local now = os.time()
            local active = now >= EVENT_START and now < EVENT_END
            if active ~= shown then
                shown = active
                for _, row in ipairs(espRows) do row.Visible = active end
                if active then fruitNotice() end
                if tabBtns.Noel then tabBtns.Noel.Visible = active end
                if not active then
                    for k in pairs(on) do on[k] = false end -- tắt hết lệnh Noel đang chạy
                    if pages.Noel and pages.Noel.Visible then
                        for name in pairs(pages) do
                            if name ~= "Noel" then selectTab(name) break end
                        end
                    end
                end
            end
            task.wait(30)
        end
    end)
end, function(err)
    warn("[Noel] " .. tostring(err))
    notifyBanner("Noel lỗi", tostring(err), Accent, 15)
end)

-- ═══════════ TẢI XONG + THÔNG BÁO ═══════════
;(function()
    local GOLD = Color3.fromRGB(255, 205, 40)
    local WHITE = Color3.fromRGB(255, 255, 255)

    local function frame(parent, size, pos, color, radius)
        local f = Instance.new("Frame")
        f.Size, f.Position = size, pos
        f.BackgroundColor3 = color
        f.BorderSizePixel = 0
        f.Parent = parent
        BO.corner(f, radius)
        return f
    end

    local function logo(parent, size, pos)
        local img = Instance.new("ImageLabel")
        img.Size, img.Position = size, pos
        img.BackgroundTransparency = 1
        img.ScaleType = Enum.ScaleType.Fit
        img.Parent = parent
        pcall(bindLogo, img)
        return img
    end

    local function showCard()
        if getgenv().NghungConfig.Notifications == false then return end
        local vi = getgenv().NghungConfig.Language ~= "en"
        local card = frame(ScreenGui, UDim2.new(0, 330, 0, 92), UDim2.new(1, 350, 1, -104), Color3.fromRGB(40, 42, 50), 8)
        card.ZIndex = 50
        logo(card, UDim2.new(0, 28, 0, 28), UDim2.new(0, 8, 0, 8))
        local title = BO.label(card, '<font color="#FFCD28">Banana Otter Hub</font> Premium', 14, Enum.Font.GothamBold, WHITE)
        title.RichText = true
        title.Position = UDim2.new(0, 42, 0, 10)
        title.Size = UDim2.new(1, -80, 0, 24)
        local body = BO.label(card, vi and "Đã tải xong. Bấm nút tròn bên trái màn hình để ẩn hoặc hiện menu."
            or "Loaded. Tap the round button on the left to hide or show the menu.", 12, Enum.Font.GothamSemibold, WHITE)
        body.Position = UDim2.new(0, 12, 0, 42)
        body.Size = UDim2.new(1, -24, 0, 42)
        body.TextWrapped = true
        body.TextYAlignment = Enum.TextYAlignment.Top
        local x = Instance.new("TextButton")
        x.Size = UDim2.new(0, 30, 0, 30)
        x.Position = UDim2.new(1, -34, 0, 6)
        x.BackgroundTransparency = 1
        x.Text = "✕"
        x.TextColor3 = WHITE
        x.TextSize = 18
        x.Font = Enum.Font.GothamBold
        x.Parent = card

        local closed = false
        local function close()
            if closed or not card.Parent then return end
            closed = true
            BO.tween(card, 0.25, { Position = UDim2.new(1, 350, 1, -104) })
            task.delay(0.3, function() card:Destroy() end)
        end
        x.MouseButton1Click:Connect(close)
        BO.tween(card, 0.35, { Position = UDim2.new(1, -342, 1, -104) })
        task.delay(7, close)
    end

    task.spawn(function()
        questState.LoadStep(1, 1, "Hoàn tất")
        questState.LoadStep(1, 1, "Đang tải logo")
        local logoStart = os.clock()
        while not LogoAsset and os.clock() - logoStart < 5 do task.wait(0.1) end
        task.wait(0.4)
        if not ScreenGui.Parent then return end
        questState.LoadClose()

        questState.Loaded = true
        ToggleBubble.Visible = true
        openMain()
        showCard()
    end)
end)()

print("[Banana Otter by Nghung Dev - v1.0.8 [Premium]] loaded")
