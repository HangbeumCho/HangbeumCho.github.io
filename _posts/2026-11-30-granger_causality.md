---
title: "Granger 인과성이 있으면 정말 인과관계가 있을까?"
summary: "한 시계열의 과거 값이 다른 시계열의 예측에 도움이 된다면, 둘 사이에 인과관계가 있다고 말할 수 있을까?"
date: 2026-11-30 09:11:00 +0900
last_modified_at: 2026-11-30 19:49:00 +0900
categories:
  - Statistics
  - Time Series
tags:
  - Granger Causality
  - Causality
  - Predictive Causality
math: true
toc: true
mermaid: true
published: true
---

[이전 글](https://hangbeumcho.github.io/posts/spurious_correlation_and_regression/)에서는 경제지표와 기업 실적 간의 상관관계를 분석할 때 발생할 수 있는 허구적 상관(Spurious Correlation)과 허구적 회귀(Spurious Regression)를 이야기해보았다.

그렇다면 단순히 상관계수를 계산하거나, 시계열 간 회귀분석을 수행하는 대신, **Granger 인과성 검정**(Granger Causality Test)을 이용하면 어떨까?

경제지표와 기업 실적의 관계를 파악할 때, Granger 인과성 검정을 통해 인과관계를 확인했다고 설명하는 경우가 있다. 실제로 특정 경제지표가 기업 실적에 선행하는지를 검정할 수 있으니, 단순한 상관분석보다 한 단계 나아간 방법처럼 느껴진다.

그러면, Granger 인과성이 존재한다는 것은, 정말로 두 변수 사이에 인과관계가 존재한다는 의미로 받아들이면 될까?

---

## Granger 인과성이란?
 
Granger 인과성은 Clive Granger가 1969년에 제안한 개념이다. 인과관계는 어떤 변수의 변화가 다른 변수의 변화를 발생시키는지 관심이 있는데, 관측된 시계열만으로는 실제 인과적 효과를 확인하기 쉽지 않다.

Granger는 이러한 문제에서 **시간적 선후관계와 예측 가능성**에 주목하였다. 어떤 변수 X의 과거 정보를 추가함으로써 다른 변수 Y의 미래를 더 정확하게 예측할 수 있다면, X는 Y에 대해 Granger 인과성을 갖는다고 정의한다.

예를 들어 경기선행지수가 하락한 이후 기업의 매출액이 감소하는 상황을 생각해보자. 경기선행지수의 과거값을 알고 있다면 기업의 매출액을 예측하는 데 도움이 될 수 있을 것이다.

중요한 것은 예측에 도움이 되는지를 판단한다는 점이다. 어떤 변수가 다른 변수의 미래를 예측할 수 있다는 사실과, 실제로 그 변수를 변화시켰을 때 다른 변수가 달라지는지는 서로 다른 문제다.

### Granger 인과성 검정

두 시계열 $X_t,Y_t$가 있다고 하자. 먼저 $Y$ 자신의 과거값만으로 현재의 $Y_t$를 설명하는 모형을 생각해보자.

**제한모형(Restricted Model)**

$$
Y_t=\alpha+\sum_{i=1}^{p}\phi_iY_{t-i}+u_t
$$

여기에 $X$의 과거값을 추가하면 다음과 같은 모형을 얻는다.

**비제한모형(Unrestricted Model)**

$$
Y_t=\alpha+\sum_{i=1}^{p}\phi_iY_{t-i}
+\sum_{i=1}^{p}\beta_iX_{t-i}+\varepsilon_t
$$

두 모형의 차이는 $X$의 과거값을 포함하는지 여부다. Granger 인과성 검정에서는 다음과 같은 귀무가설을 설정한다.

$$
H_0:\beta_1=\beta_2=\cdots=\beta_p=0
$$

즉, $Y$ 자신의 과거값을 고려하고 나서도 $X$의 과거값이 추가적인 설명력을 갖는지를 검정한다.

이를 F-검정으로 표현하면 다음과 같다.

$$
F=
\frac{(RSS_R-RSS_U)/p}
{RSS_U/(T-2p-1)}
$$

여기서 $RSS_R$과 $RSS_U$는 각각 제한모형과 비제한모형의 잔차제곱합이며, $T$는 회귀분석에 사용된 유효 관측치 수다. 두 모형 모두 절편을 포함하고, 비제한모형에는 $2p$개의 시차 설명변수가 있다고 가정하였다.

적절한 회귀모형의 가정하에서 귀무가설이 참이면 F-통계량은 $F_{p,T-2p-1}$ 분포를 따르거나, 일반적인 시계열 설정에서 그에 대응하는 점근적 검정이 정당화된다.

따라서 귀무가설을 기각한다면, $X$의 과거값을 추가했을 때 회귀모형의 설명력이 통계적으로 유의하게 증가했다고 해석할 수 있다. 하나 간과하지 말아야 할 것은, **Granger 인과성 검정이 확인하는 것은 과거 정보의 예측 기여도이지, 실제 인과적 효과가 아니라는 점**이다.

---

## Granger 인과성과 인과관계의 차이

$X$의 과거값이 $Y$의 미래를 예측하는 데 도움이 된다면, $X$가 $Y$에 인과적인 영향을 미친다고 볼 수 없다는 사례를 간단하게 들어보자.

### 1. Granger 인과성은 있지만, 실제 인과관계는 없는 경우

먼저 관측되지 않는 변수 $Z_t$가 있다고 하자.

$$
X_t=Z_t+\varepsilon_t
$$

$$
Y_t=Z_{t-1}+\eta_t
$$

여기서 $Z_t,\varepsilon_t,\eta_t$는 서로 독립인 평균 0, 분산 양수의 백색잡음이라 가정하자.

$X_t$는 현재의 $Z_t$에 의해 결정되고, $Y_t$는 한 시점 이전의 $Z_{t-1}$에 의해 결정된다.

이를 도식으로 나타내면 다음과 같다.



```mermaid
%%{init: {
  "theme": "base",
  "flowchart": {
    "nodeSpacing": 45,
    "rankSpacing": 70,
    "padding": 15,
    "htmlLabels": true
  },
  "themeVariables": {
    "fontFamily": "Arial, sans-serif",
    "fontSize": "16px",
    "primaryTextColor": "#243B53",
    "lineColor": "#8D99A6"
  }
}}%%
flowchart TD
    Z["<div style='width:150px;text-align:center;white-space:nowrap'>Z(t-1)</div><div style='width:150px;text-align:center;white-space:nowrap'>공통 원인</div>"]
    X["<div style='width:150px;text-align:center;white-space:nowrap'>X(t-1)</div>"]
    Y["<div style='width:150px;text-align:center;white-space:nowrap'>Y(t)</div>"]

    Z --> X
    Z --> Y
    X -.-> Y

    classDef common fill:#F1F3F5,stroke:#8D99A6,color:#243B53,stroke-width:1.6px
    classDef observed fill:#EAF1F8,stroke:#4477AA,color:#243B53,stroke-width:1.8px

    class Z common
    class X,Y observed

    linkStyle 0,1 stroke:#8D99A6,stroke-width:1.8px
    linkStyle 2 stroke:#4477AA,stroke-width:2.2px,stroke-dasharray:5 5
```



실선은 실제 자료생성 과정의 인과적 연결이고, 점선은 관측되는 예측 관계를 의미한다.

이때 $X_{t-1}$과 $Y_t$의 공분산을 계산하면,

$$
\begin{aligned}
\operatorname{Cov}(X_{t-1},Y_t)
&=\operatorname{Cov}(Z_{t-1}+\varepsilon_{t-1},Z_{t-1}+\eta_t)\\
&=\operatorname{Var}(Z_{t-1})\\
&>0.
\end{aligned}
$$

가 된다.

$X_{t-1}$은 $Z_{t-1}$에 대한 정보를 가지고 있으므로, $Y_t$를 예측하는 데 도움은 된다. 이 예시에서는 $Y$ 자신의 과거값에는 $Z_{t-1}$에 대한 정보가 없으므로, $X$의 과거값을 추가하면 예측력이 개선된다. 즉, $X$는 $Y$에 대한 Granger 인과성을 갖는다.

하지만 $X$가 $Y$를 직접 변화시키는 것은 아니다. 두 변수는 공통 원인인 $Z$의 영향을 받을 뿐이다. 만약 $X$에 개입하여 값을 변화시키더라도, $Z$가 변하지 않는다면 $Y$는 영향을 받지 않는다. 즉, **Granger 인과성은 존재하지만 실제 인과적 효과는 없는 경우**다.


참고로, $Z_{t-1}$을 이미 알고 있다면 $X_{t-1}$은 추가적인 예측 정보를 제공하지 않는다. 즉, $X$의 Granger 인과성은 사라질 수 있다. Granger 인과성은 검정에 포함하는 변수에 따라 달라질 수 있다.

### 2. 실제 인과관계는 있지만, Granger 인과성은 없는 경우

반대 상황도 가능하다.

다음과 같은 자료생성 과정을 생각해보자.

$$
X_t=\varepsilon_t
$$

$$
Y_t=\beta X_t+\eta_t,\qquad\beta\neq0
$$

여기서 $\varepsilon_t,\eta_t$는 서로 독립인 평균 0의 백색잡음이다.

이를 도식으로 나타내면 다음과 같다.

```mermaid
%%{init: {
  "theme": "base",
  "flowchart": {
    "nodeSpacing": 45,
    "rankSpacing": 70,
    "padding": 15,
    "htmlLabels": true
  },
  "themeVariables": {
    "fontFamily": "Arial, sans-serif",
    "fontSize": "16px",
    "primaryTextColor": "#243B53",
    "lineColor": "#4477AA"
  }
}}%%
flowchart LR
    XP["<div style='width:150px;text-align:center;white-space:nowrap'>X(t-1)</div>"]
    X["<div style='width:150px;text-align:center;white-space:nowrap'>X(t)</div>"]
    Y["<div style='width:150px;text-align:center;white-space:nowrap'>Y(t)</div>"]

    X --> Y

    classDef past fill:#F1F3F5,stroke:#ADB5BD,color:#596579,stroke-width:1.5px
    classDef cause fill:#EAF1F8,stroke:#4477AA,color:#243B53,stroke-width:1.8px
    classDef outcome fill:#EAF1F8,stroke:#4477AA,color:#243B53,stroke-width:1.8px

    class XP past
    class X cause
    class Y outcome

    linkStyle 0 stroke:#4477AA,stroke-width:2.4px
```

이 경우 $X_t$를 변화시키면 $Y_t$가 $\beta$에 비례하여 변화한다. 따라서 $X$는 $Y$에 직접적인 인과적 효과를 갖는다. 하지만 $X$의 과거값은 어떨까?

$$
\operatorname{Cov}(X_{t-k},Y_t)=0,
\qquad k\geq1
$$

$X_t$가 백색잡음이므로 과거의 $X$에는 현재의 $X_t$에 대한 정보가 없다. 따라서 $X$의 과거값을 회귀모형에 추가하더라도 $Y_t$의 예측력은 개선되지 않는다.

즉, **실제 인과적 효과는 있지만 Granger 인과성은 존재하지 않는 경우**다. 인과적인 효과가 같은 시점에 발생하지만, Granger 검정에서는 과거의 시차항을 사용하기 때문에 나타나는 현상이다.

---

## Granger 인과성과 인과관계는 다르다

위의 두 사례를 통해 다음과 같은 사실을 확인할 수 있다.

$$
\text{Granger Causality}
\not\Rightarrow
\text{Causal Effect}
$$

반대 방향도 마찬가지다.

$$
\text{Causal Effect}
\not\Rightarrow
\text{Granger Causality}
$$

> Granger 인과성은 한 변수의 과거값이 다른 변수의 미래를 예측하는 데 유용한지를 나타낸다. 

> 반면 일반적인 인과관계는 한 변수에 개입했을 때 다른 변수의 결과가 변화하는지를 나타낸다.

두 개념은 서로 관련될 수 있지만, 동일하지는 않다. 특히 Granger 인과성이 나타나는 이유는 실제 인과적인 영향 때문일 수도 있지만, 공통 원인이나 관측되지 않은 다른 변수의 영향 때문일 수도 있다. 따라서 Granger 검정에서 귀무가설을 기각했다고 해서 실제 인과관계를 확인했다고 이야기할 수는 없다.

---

## 그렇다면 허구적 회귀의 대안인가?

이제 처음의 문제로 돌아가보자.

허구적 회귀는 서로 관련이 없는 비정상 시계열의 수준변수를 회귀했을 때, 통상적인 검정통계량의 분포가 성립하지 않아 잘못된 유의성이 나타나는 문제였다.

그렇다면 Granger 인과성 검정은 이러한 문제를 해결할 수 있을까?

앞에서 살펴본 Granger 인과성 검정도 결국 회귀모형에 기초한다.

$$
Y_t=\alpha+
\sum_{i=1}^{p}\phi_iY_{t-i}
+\sum_{i=1}^{p}\beta_iX_{t-i}
+\varepsilon_t
$$

검정하려는 대상이 $X$의 과거값으로 바뀌었을 뿐, 회귀모형의 설정과 검정통계량의 분포에 대한 가정은 여전히 중요하다.

만약 시계열의 비정상성을 적절하게 처리하지 않았다면, Granger 검정에서도 통상적인 검정통계량의 기준분포가 성립하지 않을 수 있다.

물론 비정상 시계열에서 Granger 검정을 항상 사용할 수 없다는 의미는 아니다. 단위근이나 공적분 관계를 고려하여 차분 VAR, VECM(Vector Error Correction Model) 등을 고려할 수 있다.

그러나 이러한 방법들은 시계열의 확률적 특성을 고려하여 **통계적으로 타당한 검정을 수행하기 위한 방법**이지, Granger 인과성을 실제 인과관계로 바꾸어 주는 방법은 아니다.

---

## 정리

경제지표와 기업 실적의 관계를 분석한다고 생각해보자.

Granger 검정 결과 특정 경제지표의 과거값이 기업 실적의 예측에 추가적인 정보를 제공한다고 나타날 수 있다. 이는 예측모형을 개발하는 입장에서 충분히 유용한 결과다.

하지만 이를 근거로 해당 경제지표가 기업 실적에 인과적인 영향을 미친다고 결론 내리는 것은 적절하지 않다.

Granger 인과성은 **과거 정보의 예측 기여도를 기준으로 정의한 인과성**이다. 우리가 일반적으로 생각하는 인과적 효과와는 다른 개념이다.

또한 허구적 회귀의 문제를 피하기 위해 Granger 검정을 사용하는 경우에도, 해당 시계열의 확률적 특성과 검정의 가정이 충족되는지 확인해야 한다.

결국,

> **Granger 인과성 검정의 귀무가설을 기각했다는 사실은, X의 과거값이 Y의 예측에 추가적인 정보를 제공한다는 통계적 근거이지, X가 Y를 실제로 변화시킨다는 인과적 증거는 아니다.**

검정의 통계적 타당성과 그 결과의 인과적 해석은 구별해야 한다.

---