---
title: "ROC Curve와 AUC : 분류모형의 판별력에 대하여"
summary: "같은 예측확률이라도 임계값을 바꾸면 분류 결과가 달라진다. 두 집단의 예측확률 분포에서 출발해 ROC 곡선과 AUC가 무엇을 측정하는지 살펴본다."
date: 2026-12-06 23:02:00 +0900
last_modified_at: 2026-12-07 19:49:00 +0900
categories:
  - Statistics
  - Model Evaluation
tags:
  - Classification
  - Confusion Matrix
  - ROC Curve
  - AUC
math: true
toc: true
mermaid: true
published: true
---


이진 분류 모형을 평가하는 대표적인 지표로 Accuracy, Precision, Recall, F1-score, ROC-AUC 등이 있다. 각각의 지표는 서로 다른 방식으로 모형의 성능을 평가하는데, 동일한 모형이라도 평가 지표에 따라 서로 다른 결과를 얻을 수 있다. 각 지표가 동등한 레벨로 계산되는 것인지, 무슨 뜻인지 한번 정리를 해보자.

## 분류모형과 분류점수

### 확률 추정과 분류

종속변수가 0과 1의 값을 갖는 이진 분류 문제를 생각해보자. 대표적인 이진 분류 모형인 Logistic Regression은 설명변수가 주어졌을 때 종속변수가 1일 조건부확률을 다음과 같이 추정한다.

$$
\hat{p}(x)=\frac{\exp(x^\top\hat{\beta})}
{1+\exp(x^\top\hat{\beta})}
$$

여기서 생각해볼 점은 Logistic Regression을 통해 직접적으로 얻는 결과가 0 또는 1이라는 분류 결과가 아니라, 종속변수가 1일 확률의 추정값이라는 것이다. 이를 분류 결과로 변환하기 위해서는 별도의 기준이 필요하다. 이러한 기준을 임계값(Threshold)이라고 하며, 임계값을 $c$라고 하면 분류 결과는 다음과 같이 나타낼 수 있다.

$$
\hat{Y}(x;c)=
\begin{cases}
1 & \text{if   } \hat{p}(x)\geq c\\
0 & \text{otherwise}
\end{cases}
$$

일반적으로 0.5를 임계값으로 사용하는 경우가 많지만, 반드시 0.5를 사용해야 하는 것은 아니다. 잘못된 분류로 인해 발생하는 비용이 분류 결과에 따라 다를 수 있기 때문이다. 오분류에 따른 비용은 다음 두 가지로 구분할 수 있다.

- 실제 음성을 양성으로 잘못 분류하는 비용
- 실제 양성을 음성으로 잘못 분류하는 비용

두 비용의 상대적인 크기에 따라 임계값의 설정 방향은 다음과 같이 달라진다.

| 비용의 상대적 크기 | 임계값 | 분류 방향 |
|---|---|---|
| 두 오분류 비용이 동일한 경우 | $c=0.5$ | 두 유형의 오분류를 동등하게 고려 |
| 음성을 양성으로 잘못 분류하는 비용이 큰 경우 | $c>0.5$ | 양성 분류에 보다 엄격한 기준 적용 |
| 양성을 음성으로 잘못 분류하는 비용이 큰 경우 | $c<0.5$ | 양성 분류에 보다 완화된 기준 적용 |

결국 분류 임계값은 확률모형 자체에 의해 결정되는 것이 아니라, 해당 모형을 활용하는 목적과 오분류에 따른 비용 등을 고려하여 결정할 필요가 있다.

## 분류 성능의 평가

### Confusion Matrix (혼동 행렬)

임계값을 설정하여 분류 결과를 얻었다면, 실제 관측값과 모형의 분류 결과를 비교할 수 있다. 이를 나타내는 것이 Confusion Matrix(혼동행렬)이다.

| 실제 / 예측 | Positive ($\hat{Y}=1$) | Negative ($\hat{Y}=0$) |
|---|---:|---:|
| Positive ($Y=1$) | TP | FN |
| Negative ($Y=0$) | FP | TN |

True와 False는 모형의 판단이 올바른지를, Positive와 Negative는 모형이 무엇으로 분류하였는지를 의미한다.

- TP(True Positive): 양성을 양성으로 분류
- TN(True Negative): 음성을 음성으로 분류
- FP(False Positive): 음성을 양성으로 분류
- FN(False Negative): 양성을 음성으로 분류

분류모형의 대표적인 평가지표는 위 네 가지 값의 조합을 통해 산출된다.

### Accuracy와 그 한계

분류모형의 성능을 평가하는 가장 직관적인 방법은 전체 관측치 중 모형이 올바르게 분류한 관측치의 비율을 계산하는 것이다. 이를 Accuracy(정확도)라고 한다.

$$
\mathrm{Accuracy}
=\frac{TP+TN}{TP+TN+FP+FN}
$$

그런데 실제 양성과 음성의 비율이 크게 차이 나는 경우에도 Accuracy를 통해 모형의 분류 성능을 충분히 평가할 수 있을까?

전체 관측치 중 99%가 음성인 데이터를 생각해보자. 모든 관측치를 음성으로 분류하는 모형은 실제 양성을 하나도 탐지하지 못했음에도 불구하고 99%의 Accuracy를 갖는다.

이러한 현상은 Accuracy를 확률의 관점에서 살펴보면 쉽게 이해할 수 있다.

전체 양성 비율을 $\pi=P(Y=1)$이라고 하면, Accuracy는 다음과 같이 표현할 수 있다.

$$
\begin{aligned}
\mathrm{Accuracy}
  &=P(\hat{Y}=Y)\\
  &=P(\hat{Y}=1,Y=1)+P(\hat{Y}=0,Y=0)\\
  &=\pi P(\hat{Y}=1\mid Y=1)\\
  &\quad+(1-\pi)P(\hat{Y}=0\mid Y=0)\\
\end{aligned}
$$

즉, Accuracy는 실제 양성과 음성에 대한 정분류 확률을 각 집단의 구성 비율로 가중평균한 값이다.

따라서 양성과 음성의 비율이 크게 차이 나는 불균형 데이터(Imbalanced Data)에서는 상대적으로 규모가 큰 집단에 대한 분류 성능이 Accuracy에 지배적인 영향을 미치게 된다.

Accuracy 자체에 문제가 있는 것은 아니다. 다만 전체적인 분류 성능과 함께 양성과 음성 각각에 대한 분류 성능도 살펴볼 필요가 있다.

### 실제 관측값을 조건으로 한 평가

분류모형의 성능을 조건부확률의 관점에서 살펴보자. 먼저 실제 관측값이 주어졌다는 조건하에 모형이 얼마나 올바르게 분류하는지를 생각해볼 수 있다. 실제 양성을 양성으로 분류할 확률을 Sensitivity(민감도), 실제 음성을 음성으로 분류할 확률을 Specificity(특이도)라고 한다.

$$
\begin{aligned}
\mathrm{Sensitivity}&=P(\hat{Y}=1\mid Y=1)\\[6pt]
\mathrm{Specificity}&=P(\hat{Y}=0\mid Y=0)
\end{aligned}
$$

Sensitivity는 실제 양성을 얼마나 잘 탐지하는지를 나타낸다. 의학의 진단검사 분야에서 유래했다고 하는데, 검사 대상 질병에 얼마나 민감하게 반응하는지 나타낸다고 해서 민감도이다.

Specificity는 실제 음성을 얼마나 잘 식별하는지를 나타낸다. 마찬가지로, 진단검사가 특정 질병을 검출하기 위한 것이라면, 해당 질병이 없는 사람에게는 양성 반응이 보이지 않아야 한다. 건강한 사람한테도 양성 반응을 보인다면 특정 질병에 대한 특이성이 떨어진다고 생각하면 조금 이해하기 쉽다.

Sensitivity는 다른 말로 TPR(True Positive Rate) 또는 Recall(재현율)이라고도 부른다 이는 과거 정보 검색 분야에서 등장했다고 한다. 전체 관련된 문헌 중에서, 검색된 관련된 문헌을 얼마나 불러왔는지를 평가하기 때문에 Recall이라는 말이 자연스럽게 붙었다. 

앞서 살펴본 Accuracy는 두 지표를 이용하여 다음과 같이 표현할 수 있다.

$$
\mathrm{Accuracy}
=\pi\cdot\mathrm{Sensitivity}
+(1-\pi)\cdot\mathrm{Specificity}
$$

Accuracy와 달리 Sensitivity와 Specificity는 각각 실제 양성과 음성을 조건으로 산출되는 지표이다. 따라서 전체 집단의 구성 비율과 별개로 각 집단에 대한 분류 성능을 살펴볼 수 있다.

추가로, 실제 음성을 양성으로 잘못 분류할 확률을 FPR(False Positive Rate)이라고 한다. 이는 Specificity와 다음의 관계를 갖는다.

$$
\mathrm{FPR}=P(\hat{Y}=1\mid Y=0)
=1-\mathrm{Specificity}
$$

### 모형의 분류 결과를 조건으로 한 평가

앞에서는 실제 관측값이 주어졌을 때 모형이 얼마나 올바르게 분류하는지를 살펴보았다. 그런데 모형을 활용하는 입장에서는 **모형의 분류 결과를 얼마나 신뢰할 수 있는지도 중요하다.** 이를 평가하기 위해 조건부확률의 조건과 사건을 바꾸어 생각해보자. 

모형이 양성으로 분류하였을 때 실제 양성일 확률을 Precision(정밀도)이라고 한다. 유래는 Recall처럼 정보 검색 분야에서 유래가 있다고 하는데, 검색된 문헌이 얼마나 정밀하게 검색 목적에 부합하는지에 대해서 표현한 것이다.

$$
\mathrm{Precision}=P(Y=1\mid\hat{Y}=1)
$$

Precision과 Recall을 조건부확률의 정의에 따라 전개하면 다음과 같다.

$$
\begin{aligned}
\mathrm{Precision}
&=\frac{P(Y=1,\hat{Y}=1)}{P(\hat{Y}=1)}\\[8pt]
\mathrm{Recall}
&=\frac{P(Y=1,\hat{Y}=1)}{P(Y=1)}
\end{aligned}
$$

Recall은 실제 양성 중 모형이 얼마나 많은 양성을 찾아냈는지에 관심을 갖는 반면, Precision은 모형이 찾아낸 양성 중 얼마나 많은 관측치가 실제 양성인지에 관심을 갖는다.


### F1-score

Precision과 Recall을 조건부확률의 정의에 따라 전개하면 다음과 같다.

$$
\begin{aligned}
\mathrm{Precision}
&=\frac{P(Y=1,\hat{Y}=1)}{P(\hat{Y}=1)}\\[8pt]
\mathrm{Recall}
&=\frac{P(Y=1,\hat{Y}=1)}{P(Y=1)}
\end{aligned}
$$

Recall은 실제 양성 중 모형이 얼마나 많은 양성을 찾아냈는지에 관심을 갖는 반면, Precision은 모형이 찾아낸 양성 중 얼마나 많은 관측치가 실제 양성인지에 관심을 갖는다. 일반적으로 분류 임계값을 낮추면 더 많은 관측치를 양성으로 분류하므로 Recall은 높아지지만, 불필요하게 양성으로 분류되는 관측치가 늘어나면서 Precision이 낮아질 수 있다. 정보 검색 분야에서는 이러한 두 지표를 종합적으로 평가하기 위한 지표로 F-measure가 발전하였다. 그중 Precision과 Recall을 동일한 비중으로 고려하는 지표가 F1-score이다.

$$
F_1
=2\cdot\frac{\mathrm{Precision}\cdot\mathrm{Recall}}
{\mathrm{Precision}+\mathrm{Recall}}
$$

F1-score는 Precision과 Recall의 조화평균(Harmonic Mean)으로, 두 지표 중 어느 한쪽의 값이 낮으면 F1-score 역시 낮아지게 된다.

| Precision | Recall | 산술평균 | F1-score |
|---:|---:|---:|---:|
| 0.5 | 0.5 | 0.5 | 0.50 |
| 0.7 | 0.3 | 0.5 | 0.42 |
| 0.9 | 0.1 | 0.5 | 0.18 |

따라서 실제 양성을 빠짐없이 탐지하는 것과 양성으로 분류한 결과의 정확성을 함께 고려하고자 할 때 활용할 수 있는 지표이다. 지금까지 살펴본 Accuracy, Sensitivity, Specificity, Precision, F1-score는 모두 **모형의 분류 결과**를 기반으로 산출되는 지표이다. 그런데 동일한 모형이라도 임계값에 따라 분류 결과가 달라지므로, 위의 평가지표 역시 서로 다른 값을 갖게 된다. 그렇다면 특정 임계값에서의 분류 결과가 아닌, 모형 자체의 판별력을 평가할 수는 없을까?

## ROC Curve와 AUC

지금까지 살펴본 평가지표들은 모두 특정 임계값을 적용하여 얻은 분류 결과를 기반으로 산출된다. 따라서 동일한 모형이라도 임계값을 어떻게 설정하느냐에 따라 서로 다른 평가 결과를 얻을 수 있다.

그렇다면 특정 임계값에 의존하지 않고 모형의 성능을 평가할 수는 없을까?

모형이 산출하는 예측확률을 $\hat{p}$라고 하고, 실제 양성과 음성에 대한 예측확률의 조건부 분포를 생각해보자.

$$
\hat{p}\mid Y=1,\qquad \hat{p}\mid Y=0
$$

양성과 음성을 잘 구별하는 모형이라면 실제 양성에 대해서는 상대적으로 높은 확률을, 실제 음성에 대해서는 상대적으로 낮은 확률을 부여할 것이다.

분류 임계값을 $c$라고 하면, TPR과 FPR은 다음과 같이 나타낼 수 있다.

$$
\begin{aligned}
\mathrm{TPR}(c)&=P(\hat{p}\geq c\mid Y=1)\\[6pt]
\mathrm{FPR}(c)&=P(\hat{p}\geq c\mid Y=0)
\end{aligned}
$$

두 집단의 조건부 누적분포함수를 각각 $F_1$, $F_0$라고 하면, 예측확률의 분포가 연속적일 때 다음의 관계가 성립한다.

$$
\begin{aligned}
\mathrm{TPR}(c)&=1-F_1(c)\\
\mathrm{FPR}(c)&=1-F_0(c)
\end{aligned}
$$

즉, TPR과 FPR은 각각 실제 양성과 음성에 대한 예측확률의 조건부 분포에서 임계값보다 큰 영역의 확률에 해당한다.

![예측확률의 조건부 분포와 임계값](/assets/img/posts/2026-12-06-roc_curve_and_auc/01_probability_distributions.png)

임계값을 낮추면 더 많은 관측치를 양성으로 분류하게 되므로 TPR과 FPR은 모두 증가하거나 유지된다. 실제 양성을 보다 많이 탐지할 수 있지만, 실제 음성을 양성으로 잘못 분류하는 경우도 늘어날 수 있는 것이다.

이러한 임계값의 변화에 따른 FPR과 TPR의 관계를 나타낸 것이 **ROC Curve(Receiver Operating Characteristic Curve)** 이다.

$$
\mathrm{ROC}(c)
=\big(\mathrm{FPR}(c),\mathrm{TPR}(c)\big)
$$

ROC Curve는 FPR을 가로축으로, TPR을 세로축으로 하여 나타낸다.

모든 관측치를 음성으로 분류하면 TPR과 FPR은 모두 0이 되고, 모든 관측치를 양성으로 분류하면 두 값은 모두 1이 된다. 그 사이에서 임계값을 변화시키며 얻은 좌표들이 ROC Curve를 구성한다.

![임계값의 변화와 ROC Curve](/assets/img/posts/2026-12-06-roc_curve_and_auc/02_roc_thresholds.png)


그렇다면 모형의 판별력에 따라 ROC Curve는 어떻게 달라질까?

실제 양성과 음성에 대한 예측확률의 조건부 분포가 동일하다면, 어떠한 임계값을 설정하더라도 다음의 관계가 성립한다.

$$
\mathrm{TPR}(c)=\mathrm{FPR}(c)
$$

실제 양성을 양성으로 분류할 확률과 실제 음성을 양성으로 분류할 확률이 동일하다는 것은, 모형의 예측확률이 양성과 음성을 구별하는 데 도움이 되지 않는다는 것을 의미한다. 이 경우 모집단에서의 ROC Curve는 대각선의 형태로 나타난다.

반면 실제 양성에 대해서는 높은 예측확률을, 실제 음성에 대해서는 낮은 예측확률을 부여하여 두 분포가 서로 잘 분리되어 있다면, 낮은 FPR에서도 높은 TPR을 얻을 수 있다.

![조건부 분포의 분리 정도에 따른 ROC Curve 비교](/assets/img/posts/2026-12-06-roc_curve_and_auc/03_discrimination_comparison.png)


이상적인 모형이라면 실제 음성을 양성으로 잘못 분류하지 않으면서 실제 양성을 모두 탐지할 수 있을 것이다.

$$
(\mathrm{FPR},\mathrm{TPR})=(0,1)
$$

이러한 이유로 ROC Curve가 좌측 상단에 가까울수록 일반적으로 모형의 판별력(Discrimination)이 높다고 평가한다.

ROC Curve 아래의 면적을 AUC(Area Under the Curve)라고 한다. 이상적인 모형의 AUC는 1이며, 실제 양성과 음성에 대한 예측확률의 조건부 분포가 동일한 경우 모집단에서의 AUC는 0.5이다.

여기서 한 가지 유의할 점은 AUC와 앞서 살펴본 F1-score가 평가하는 대상이 다르다는 것이다.

ROC Curve 위의 각 점은 특정 임계값에서 얻은 분류 결과에 대응한다. 각각의 임계값에 대하여 Confusion Matrix를 구성하고 F1-score를 산출할 수 있다.

![동일한 ROC Curve에서 임계값에 따른 F1-score의 변화](/assets/img/posts/2026-12-06-roc_curve_and_auc/04_roc_and_f1.png)

즉, 동일한 모형과 평가 데이터에 대하여 하나의 ROC Curve와 AUC를 얻을 수 있지만, 임계값에 따라 서로 다른 F1-score를 얻을 수 있다.

> **AUC는 모형이 양성과 음성을 얼마나 잘 구별하는지를 평가하는 지표인 반면, F1-score는 해당 모형에 특정 임계값을 적용하였을 때의 분류 성능을 평가하는 지표이다.**

## 정리

지금까지 살펴본 내용을 바탕으로 이진 분류 모형의 성능을 평가하는 관점을 다음과 같이 구분할 수 있다.

| 평가 관점 | 주요 질문 |
|---|---|
| Probability Estimation | 실제 발생확률을 얼마나 정확하게 추정하는가? |
| Discrimination | 실제 양성과 음성을 얼마나 잘 구별하는가? |
| Classification | 특정 임계값에서 얼마나 잘 분류하는가? |

실제 양성과 음성을 잘 구별하는 모형이라고 해서 반드시 발생확률을 정확하게 추정하는 것은 아니다. 또한 판별력이 우수한 모형이라도 임계값을 어떻게 설정하느냐에 따라 서로 다른 분류 성능을 보일 수 있다.

> 결국, 발생확률을 정확하게 추정하는 것, 양성과 음성을 잘 구별하는 것, 적절한 분류 결과를 얻는 것은 서로 다른 문제이다.

따라서 모형의 성능을 평가할 때는 단순히 평가지표의 크기를 비교하기보다, 해당 지표가 모형의 어떠한 성질을 평가하는지 이해할 필요가 있다.