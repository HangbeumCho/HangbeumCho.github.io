---
title: "Training Error를 최소화하면 좋은 모형일까?"
date: 2026-12-13 13:33:00 +0900
last_modified_at: 2026-12-13 15:13:00 +0900
categories:
  - Statistics
  - Statistical Learning
tags:
  - Training Error
  - Prediction Error
  - Empirical Risk
  - Overfitting
  - Model Complexity
math: true
toc: true
mermaid: true
published: true
---

OLS에서, 설명변수를 추가하면 결정계수($R^2$)는 적어도 감소하지 않는다. 그렇다면 설명변수를 최대한 많이 사용하는 것이 좋은 예측모형을 만드는 방법일까? 일반적으로 모형의 복잡도가 증가하면 관측된 데이터를 더 잘 설명할 수 있지만, 새로운 데이터에 대한 예측성능까지 좋아지는 것은 아니다. 이러한 현상을 흔히 **과적합(Overfitting)** 이라는 개념으로 설명한다. 단순히 과적합이라는 말로 넘어가기 보다는,

> 모형을 추정하는 과정에서 최소화하는 오차와, 궁극적으로 최소화하고 싶은 오차가 어떻게 다른지 살펴보자.

## Population Risk와 Empirical Risk

다음과 같은 데이터 생성 과정(Data Generating Process)을 가정하자.

$$
Y=f(X)+\varepsilon,\qquad E[\varepsilon\mid X]=0
$$

예측함수 $g$에 대하여 제곱오차손실(Squared Error Loss)을 사용한다면, 우리가 궁극적으로 최소화하고 싶은 값은 다음과 같다.

$$
R(g)=E_{X,Y}\left[(Y-g(X))^2\right]
$$

이를 Population Risk라고 한다. 새로운 관측값 $(X,Y)$에 예측함수 $g$를 적용하였을 때 발생하는 평균적인 손실을 의미한다. 따라서 표본과 무관하게 주어진 함수 공간 $\mathcal F$ 내에서 가장 좋은 예측함수를 찾는 문제는 다음과 같이 표현할 수 있다.

$$
g^*=\underset{g\in\mathcal F}{\arg\min}\ R(g)
$$

그러나 현실에서는 $(X,Y)$의 결합분포를 알지 못하므로 Population Risk를 직접 계산할 수 없다. 우리가 관측할 수 있는 것은 모집단에서 추출된 유한한 표본뿐이다. 이에 따라 Population Risk 대신 관측된 표본에서의 평균적인 손실을 계산한다.

$$
\widehat R_{\mathcal T}(g)
=
\frac{1}{N}\sum_{i=1}^{N}(y_i-g(x_i))^2, \quad \mathcal T=\{(x_i,y_i)\}_{i=1}^{N}
$$

이를 Empirical Risk라고 한다. Population Risk를 직접 최소화할 수 없으므로, 대신 Empirical Risk를 최소화하는 방법을 고려해본다.

$$
\hat f_{\mathcal T}
=
\underset{g\in\mathcal F}{\arg\min}
\widehat R_{\mathcal T}(g)
$$

이러한 접근을 **Empirical Risk Minimization**(ERM, 경험위험 최소화)이라고 한다. 우리가 익숙하게 사용하는 최소제곱법(OLS) 역시 제곱오차손실과 선형함수 공간을 사용한 ERM의 한 형태이다.

## 고정된 예측함수의 Risk 추정

우선 예측함수 $g$가 표본과 무관하게 고정되어 있다고 가정하자.

$(X_i,Y_i)$가 IID 조건으로 추출되었다면, Empirical Risk의 기댓값은 다음과 같다.

$$
\begin{aligned}
E_{\mathcal T}[\widehat R_{\mathcal T}(g)]
&=
E_{\mathcal T}\left[
\frac{1}{N}\sum_{i=1}^{N}
(Y_i-g(X_i))^2
\right]\\
&=
\frac{1}{N}\sum_{i=1}^{N}
E[(Y_i-g(X_i))^2]\\
&=
E[(Y-g(X))^2]\\
&=
R(g)
\end{aligned}
$$

고정된 예측함수에 대해서 Empirical Risk는 Population Risk의 불편추정량이다. 적절한 조건 하에서, 대수의 법칙에 의해 Empirical Risk는 Population Risk에 수렴한다. 
그러나 여기에는 한가지 생각해봐야 할 점이 존재하는데, 위의 식에서 예측함수 $g$는 표본과 무관하게 고정되어 있지만, **실제 회귀분석에서 사용하는 예측함수는 표본으로부터 추정된 함수라는 점이다.**

## Training Error의 낙관성(Optimism)

실제로 우리가 사용하는 예측함수는 고정된 함수 $g$가 아니라, 학습데이터 $\mathcal T$에 의존하는 함수 $\hat f_{\mathcal T}$이다.

$$
\hat f_{\mathcal T}
=
\underset{g\in\mathcal F}{\arg\min}
\widehat R_{\mathcal T}(g)
$$

따라서 동일한 표본으로부터 모형을 추정하고 오차를 계산한다면, 우리가 계산하는 값은 다음과 같다.

$$
\boxed{
err=
\widehat R_{\mathcal T}(\hat f_{\mathcal T})
}
$$

이를 **Training Error**라고 한다. 반면 추정된 예측함수
$\hat f_{\mathcal T}$를 학습 표본과 독립적으로 추출된 새로운 관측값에 적용하였을 때의
평균적인 손실은 다음과 같다.

$$
R(\hat f_{\mathcal T})
= E[(Y-\hat f_{\mathcal T}(X))^2\mid\mathcal T]
$$

이를 **Prediction Error**라고 한다. 앞서 고정된 함수 $g$에 대하여 Empirical Risk의 불편성을 확인하였다. 그렇다면 표본으로부터 추정된 함수에 대해서도 다음 관계가 성립할까?

$$
E_{\mathcal T}
[err]=
E_{\mathcal T}
[\widehat R_{\mathcal T}(\hat f_{\mathcal T})]
\overset{?}{=}
E_{\mathcal T}[R(\hat f_{\mathcal T})]
$$

이를 확인하기 위해 Empirical Risk를 최소화하는 과정을 살펴보자. 정의에 따라 임의의 고정된 함수 $g\in\mathcal F$에 대하여 다음 부등식이 성립한다.

$$
\widehat R_{\mathcal T}(\hat f_{\mathcal T})
\leq
\widehat R_{\mathcal T}(g)
$$

양변에 기댓값을 취하면,

$$
\begin{aligned}
E_{\mathcal T}
[\widehat R_{\mathcal T}(\hat f_{\mathcal T})]
&\leq
E_{\mathcal T}[\widehat R_{\mathcal T}(g)]\\
&=R(g)
\end{aligned}
$$

가 된다. (고정된 $g$에 대하여 $\widehat R_{\mathcal T}(g)$은 $R(g)$의 불편추정량이므로!) 위의 부등식은 모든 고정된 함수 $g\in\mathcal F$에 대해 성립하므로,

$$
E_{\mathcal T}
[\widehat R_{\mathcal T}(\hat f_{\mathcal T})]
\leq
\min_{g\in\mathcal F}R(g)
$$

이다. 또한, Population Risk를 최소화하는 함수가 $g^*$이므로 어떠한 학습데이터로부터 추정된 함수에 대해서도 다음 관계가 성립한다. 양변에 기댓값도 취하면,

$$
R(g^*)\leq R(\hat f_{\mathcal T})\\
\min_{g\in\mathcal F}R(g)
\leq
E_{\mathcal T}[R(\hat f_{\mathcal T})]
$$

이다. 결과적으로 다음과 같은 부등식이 성립한다.

$$
\boxed{
\begin{aligned}
E_{\mathcal T}
[err]
=
E_{\mathcal T}
[\widehat R_{\mathcal T}(\hat f_{\mathcal T})]
&\leq
\min_{g\in\mathcal F}R(g)\\
&\leq
E_{\mathcal T}[R(\hat f_{\mathcal T})]
\end{aligned}
}
$$

| 구분 | 의미 |
| :--- | :--- |
| $E_{\mathcal T}[err]$ | 표본에서 가장 잘 맞는 함수를 찾아, 동일한 표본에서 평가한 평균 오차 |
| $R(g^*)$ | 모집단에서 가장 좋은 함수를 찾아, 모집단에서 평가한 오차 |
| $E_{\mathcal T}[R(\hat f_{\mathcal T})]$ | 표본에서 가장 잘 맞는 함수를 찾아, 모집단에서 평가한 평균 오차 |

> **첫번째 부등식**
>
> 모집단에서 가장 좋은 함수라도, 관측된 표본에서 가장 잘 맞는 함수는 아닐 수 있다.

> **두번째 부등식**
>
> 관측된 표본에서 가장 잘 맞는 함수라도, 모집단에서 가장 좋은 함수는 아닐 수 있다.

결국 표본에서 오차를 최소화하는 과정이 모집단에서의 오차 감소를 보장하지는 않는다. 이로 인해 Training Error와 Prediction Error 사이에 평균적인 괴리가 발생한다.

앞서 도출한 부등식을 시뮬레이션을 통해 확인해보자.
다음과 같은 데이터 생성 과정을 가정하였다.

$$
Y=3+2X_1+5X_2+\varepsilon
$$

두 설명변수는 서로 독립인 표준정규분포를 따르며,
오차항은 설명변수와 독립이고 $\varepsilon\sim N(0,4)$이다.
크기가 20인 학습 표본을 10,000번 추출하여 각각 OLS로
회귀모형을 추정하고, Training Error와 Prediction Error의
평균을 계산하였다.

![Optimism of Training Error](/assets\img\posts\2026-12-13-training_error_and_prediction_error\optimism_mean.png)

참모형이 함수 공간에 포함되어 있으므로 모집단에서 달성할 수 있는
최소 Risk는 오차항의 분산인 4이다.
시뮬레이션 결과, Training Error의 평균은 4보다 작게 나타난 반면,
Prediction Error의 평균은 4보다 크게 나타났다.
이는 앞서 도출한 부등식과 일치하는 결과이다.

앞서 도출한 부등식을 이용하면, Training Error와 Prediction Error 사이의 차이를 다음과 같이 분해할 수 있다.

$$
\begin{aligned}
&E_{\mathcal T}[R(\hat f_{\mathcal T})]-E_{\mathcal T}[err]\\
&=\underbrace{E_{\mathcal T}[R(\hat f_{\mathcal T})]-R(g^*)}_{\text{Expected Excess Risk}}\\
&\quad+\underbrace{R(g^*)-E_{\mathcal T}[err]}_{\text{Downward Bias of Empirical Minimum}}
\end{aligned}
$$

첫 번째 항은 Population Risk를 최소화하는 함수 대신 유한한 표본으로부터 추정된 함수를 사용함으로써 발생하는 추가적인 예측오차(Expected Excess Risk)이다.

두 번째 항은 관측된 표본에서 Empirical Risk를 최소화함으로써 발생하는 하향편향(Downward Bias of Empirical Minimum)이다.

결국 Empirical Risk Minimization을 통해 모형을 추정하고 동일한 표본에서 이를 평가하면, Training Error는 Prediction Error을 평균적으로 과소평가하거나 같게 평가한다. 이러한 성질을 Training Error의 낙관성(Optimism)이라고 한다.

여기서 한 가지 유의할 점은, 앞서 도출한 부등식이
기댓값 수준에서 성립하는 관계라는 것이다.
동일한 시뮬레이션에서 각 학습 표본별로 계산한
Training Error와 Prediction Error의 분포를 살펴보자.

![Distribution of Training and Prediction Errors](/assets\img\posts\2026-12-13-training_error_and_prediction_error\optimism_distribution.png)

Prediction Error는 모집단에서 달성할 수 있는 최소 Risk인
4보다 작을 수 없다. 반면 Training Error는 표본에 따라
4보다 작게 나타날 수도, 크게 나타날 수도 있다.

즉, **Training Error의 낙관성은 모든 학습 표본에서
성립하는 성질이 아니라, 반복적인 표본 추출을 가정하였을 때
평균적으로 성립하는 성질이다.**

## 모형의 복잡도와 Training Error

앞서 살펴본 내용을 다중선형회귀모형에 적용해보자. 설명변수가 $p$개인 선형회귀모형의 함수 공간을 다음과 같이 정의한다.

$$
\mathcal F_p=
\left\{
g(X)=\beta_0+\sum_{j=1}^{p}\beta_jX_j
:\beta\in\mathbb R^{p+1}
\right\}
$$

설명변수를 하나씩 추가하면 다음과 같은 모형들을 고려할 수 있다.

$$
\begin{aligned}
\mathcal M_1 &: \beta_0+\beta_1X_1\\
\mathcal M_2 &: \beta_0+\beta_1X_1+\beta_2X_2\\
\mathcal M_3 &: \beta_0+\beta_1X_1+\beta_2X_2+\beta_3X_3\\
&\ \vdots
\end{aligned}
$$

여기서 추가된 설명변수의 회귀계수를 0으로 설정하면 이전 모형과 동일해진다. 따라서 각 함수 공간은 다음과 같은 포함관계를 가진다.

$$
\mathcal F_1
\subseteq
\mathcal F_2
\subseteq
\mathcal F_3
\subseteq
\cdots
$$

각 함수 공간에서 Empirical Risk를 최소화하는 예측함수를 다음과 같이 정의하자.

$$
\hat f_p
=
\underset{g\in\mathcal F_p}{\arg\min}
\widehat R_{\mathcal T}(g)
$$

함수 공간의 포함관계에 의해 다음 부등식이 성립한다.

$$
\begin{aligned}
\widehat R_{\mathcal T}(\hat f_{p+1})
&=
\min_{g\in\mathcal F_{p+1}}
\widehat R_{\mathcal T}(g)\\
&\leq
\min_{g\in\mathcal F_p}
\widehat R_{\mathcal T}(g)\\
&=
\widehat R_{\mathcal T}(\hat f_p)
\end{aligned}
$$
$$
err_{p+1}\leq err_p
$$


동일한 학습데이터를 사용하고 설명변수를 순차적으로 추가한다면, Training Error는 감소하거나 동일하다. 여기서 중요한 점은 추가된 설명변수가 실제로 종속변수에 대한 정보를 가지고 있는지 여부와 무관하게 위의 부등식이 성립한다는 것이다.

가령 참모형이 다음과 같다고 가정하자.

$$
Y=\beta_0+\beta_1X_1+\beta_2X_2+\varepsilon
$$

이때 $X_3$이 기존 설명변수 및 오차항과 독립인 변수라면, 모집단에서 $X_3$의 회귀계수는 0이다. 그러나 유한한 표본에서는 우연히 $X_3$과 기존 모형의 잔차 사이에 상관관계가 나타날 수 있다. 이에 따라 추정된 회귀계수 $\hat\beta_3$는 일반적으로 정확히 0이 되지 않는다.

OLS는 이러한 관계가 모집단에서도 존재하는 관계인지, 표본에서 우연히 발생한 관계인지 구분하지 않는다. 단지 관측된 표본의 잔차제곱합을 최소화하는 방향으로 회귀계수를 추정한다. 따라서 설명변수를 추가함으로써 Training Error를 감소시킬 수 있지만, 그것이 반드시 새로운 데이터에 대한 예측성능의 향상을 의미하는 것은 아니다.

## 모형의 추정과 선택

지금까지의 논의를 통해 Empirical Risk를 최소화하는 과정과 Population Risk를 최소화하는 과정이 반드시 동일한 결과를 가져오는 것은 아니라는 사실을 확인하였다. 특히 다음과 같은 포함관계를 가지는 함수 공간을 고려해보자.

$$
\mathcal F_1\subseteq\mathcal F_2\subseteq\cdots
$$

함수 공간이 확장될수록 표현할 수 있는 함수의 범위가 넓어지므로, 모집단에서 달성할 수 있는 최소 Risk는 같거나 감소한다.

$$
\min_{g\in\mathcal F_{k+1}}R(g)
\leq
\min_{g\in\mathcal F_k}R(g)
$$

마찬가지로 관측된 표본에서 달성할 수 있는 최소 Empirical Risk 역시 같거나 감소한다.

$$
\min_{g\in\mathcal F_{k+1}}\widehat R_{\mathcal T}(g)
\leq
\min_{g\in\mathcal F_k}\widehat R_{\mathcal T}(g)
$$

그러나 각 함수 공간에서 Empirical Risk를 최소화하여 얻은 예측함수를 $\hat f_k$라고 할 때,

$$
R(\hat f_{k+1})\leq R(\hat f_k)
$$

라는 관계는 보장되지 않는다.

함수 공간을 확장하는 것은 모집단의 실제 관계를 더 잘 표현할 수 있는 가능성을 높이는 동시에, 관측된 표본에서 우연히 발생한 관계까지 학습할 수 있는 가능성을 높이기 때문이다. 여기서 모형을 추정하는 문제와 모형을 선택하는 문제를 구분할 필요가 있다.

모형의 추정은 주어진 함수 공간 내에서 적절한 예측함수를 찾는 문제이다. 반면 모형의 선택은 어떠한 함수 공간이나 학습 방법을 사용하는 것이 새로운 데이터에 대한 예측오차를 최소화할 수 있는지를 결정하는 문제이다.

**결국 모형을 선택하기 위해서는 Training Error가 아닌 Prediction Error를 평가할 수 있어야 한다.**

## 정리

Population Risk를 직접 계산할 수 없기 때문에, 관측된 표본에서
Empirical Risk를 최소화하는 방식으로 모형을 추정할 수 있다.
그러나 지금까지의 논의를 통해 Training Error에 대한 두 가지
성질을 확인하였다.

> **Training Error의 낙관성**
>
> 동일한 표본을 이용하여 모형을 추정하고 평가하면,
> Training Error는 Prediction Error를 평균적으로 과소평가한다.

> **Training Error와 모형의 복잡도**
>
> 중첩된 함수 공간에서 모형의 복잡도가 증가할수록
> Training Error는 감소하거나 유지된다.

즉, Training Error는 Prediction Error에 대한 낙관적인 평가
기준인 동시에, 보다 복잡한 모형을 선호하는 평가 기준이다.
따라서 Training Error만으로 적절한 모형의 복잡도를 결정하기는
어렵다.

결국 좋은 예측모형을 만들기 위해서는 다음 두 가지 질문에
답할 필요가 있다.

- 모형의 복잡도가 증가함에 따라 Prediction Error는 어떻게 변화하는가?
- 직접 관측할 수 없는 Prediction Error를 어떻게 추정할 수 있는가?