---
title: "Prediction Error는 무엇을 의미하는가?"
summary: "학습에 사용한 설명변수에서 다시 예측할까, 새 표본에서 예측할까? 무엇을 고정하고 무엇에 대해 평균을 내는지에 따라 예측오차를 구분한다."
date: 2026-12-27 23:07:00 +0900
last_modified_at: 2026-12-27 23:07:00 +0900
categories:
  - Statistics
  - Statistical Learning
tags:
  - Model Assessment
  - Prediction Error
  - Model Selection
math: true
toc: true
mermaid: true
published: true
---

이전 글 [Training Error를 최소화하면 좋은 모형일까?](https://hangbeumcho.github.io/posts/training_error_and_prediction_error/)에서는 Training Error가 가지는 두 가지 성질을 확인하였다.

- **낙관성(Optimism)**: Training Error는 기댓값 수준에서 Prediction Error를 과소평가한다.
- **단조성(Monotonicity)**: 중첩된 함수 공간에서 후보 함수 공간이 확장됨에 따라 Training Error는 같거나 감소한다.

특히 Training Error와 Prediction Error 사이에는 다음과 같은 관계가 성립한다.

$$
E_{\mathcal T}[\widehat R_{\mathcal T}(\hat g_{\mathcal T})]
\leq R(g^*)
\leq E_{\mathcal T}[R(\hat g_{\mathcal T})]
$$

이러한 성질을 통해 Training Error만으로는 적절하게 모형을 평가하기 어렵다는 결론에 도달했다. 궁극적으로 우리가 최소화하고자 하는 대상은 Training Error가 아닌 Prediction Error이기 때문이다.

그런 의미에서, 여러가지 Prediction Error에 대해서 한번 정리를 해보자.

## Conditional Prediction Error

학습데이터 $\mathcal T$가 주어졌을 때, 이로부터 추정된 예측함수 $\hat g_{\mathcal T}$의 Prediction Error를 생각해보자.

$$
R(\hat g_{\mathcal T})
=E_{X, Y}[(Y-\hat g_{\mathcal T}(X))^2\mid\mathcal T]
$$

여기서 기댓값을 취하는 대상은 학습데이터 $\mathcal T$가 아닌, 학습데이터와 IID 조건으로 추출된 새로운 관측값 $(X,Y)$이다. 학습데이터가 주어지면 예측함수 $\hat g_{\mathcal T}$가 결정되므로, 위 식은 추정된 예측함수를 고정한 상태에서 새로운 관측값에 대한 평균적인 예측오차를 의미한다.

이처럼 학습데이터가 주어졌다는 조건하에서 정의되는 Prediction Error를 **Conditional Prediction Error**라고 한다. 학습데이터 $\mathcal T$를 조건으로 삼아 기댓값을 취하기 때문에 **Conditional**이란 이름이 붙었다. 그렇기 때문에, 동일한 학습 방법을 사용하더라도 학습데이터에 따라 추정되는 예측함수는 달라진다.

서로 다른 학습데이터 $\mathcal T_1$, $\mathcal T_2$로부터 추정된 예측함수를 각각 $\hat g_{\mathcal T_1}$, $\hat g_{\mathcal T_2}$라고 하면, 일반적으로 두 예측함수의 Prediction Error는 서로 다를 수 있다.


즉, Conditional Prediction Error는 주어진 학습데이터에 의존하는 확률변수이다. 그렇다면 특정 학습데이터로부터 추정된 예측함수가 아닌, 해당 학습 방법 자체의 예측성능을 평가하고자 한다면 어떻게 해야 할까?


## Expected Prediction Error

Conditional Prediction Error는 학습데이터에 의존하는 확률변수임을 확인하였다. 여기서 학습 방법(Learning Procedure)과 예측함수(Prediction Function)를 구분해보자. **학습 방법은 주어진 학습데이터로부터 예측함수를 추정하는 규칙**이며, **예측함수는 해당 학습 방법을 적용하여 얻은 결과**이다. 학습 방법을 $\mathcal A$라고 하면, 두 개념의 관계는 다음과 같이 표현할 수 있다.

$$
\hat g_{\mathcal T}=\mathcal A(\mathcal T)
$$

동일한 학습 방법을 사용하더라도 학습데이터에 따라 서로 다른 예측함수를 얻게 된다. 만약에 특정 예측함수의 성능이 아닌, 학습 방법 자체의 성능을 평가하고자 한다면, 학습데이터의 변동성까지 고려할 필요가 있다.

이를 위해 Conditional Prediction Error에 대해 학습데이터 $\mathcal T$의 기댓값을 취해보자.

$$
\begin{aligned}
E_{\mathcal T}[R(\hat g_{\mathcal T})]
&=E_{\mathcal T}\left[
E[(Y-\hat g_{\mathcal T}(X))^2\mid\mathcal T]
\right]\\
&=E_{\mathcal T,X,Y}
[(Y-\hat g_{\mathcal T}(X))^2]
\end{aligned}
$$

즉, 새로운 관측값의 변동성뿐만 아니라 학습데이터의 변동성까지 고려한 평균적인 예측오차이다. 이를 **Expected Prediction Error**라고 한다.

두 가지 학습 방법 $\mathcal A^{(a)}$, $\mathcal A^{(b)}$를 고려해보자. 동일한 학습데이터 $\mathcal T$에 각각의 학습 방법을 적용하여 얻은 예측함수는 다음과 같다.

$$
\begin{aligned}
\hat g_{\mathcal T}^{(a)}&=\mathcal A^{(a)}(\mathcal T)\\
\hat g_{\mathcal T}^{(b)}&=\mathcal A^{(b)}(\mathcal T)
\end{aligned}
$$

특정 학습데이터에서 다음의 관계가 성립한다고 하자.

$$
R(\hat g_{\mathcal T}^{(a)})
<
R(\hat g_{\mathcal T}^{(b)})
$$

이는 주어진 학습데이터에서 $\mathcal A^{(a)}$를 통해 얻은 예측함수의 성능이 더 우수하다는 것을 의미한다. 그러나 이를 근거로 학습 방법 $\mathcal A^{(a)}$가 $\mathcal A^{(b)}$보다 우수하다고 판단할 수 있을까?

학습데이터가 달라지면 두 예측함수의 성능에 대한 대소관계 역시 달라질 수 있으므로, 반드시 다음의 관계가 성립하는 것은 아니다.

$$
E_{\mathcal T}[R(\hat g_{\mathcal T}^{(a)})]
<
E_{\mathcal T}[R(\hat g_{\mathcal T}^{(b)})]
$$

즉, 특정 학습데이터에서 더 우수한 예측함수를 얻었다는 것과 해당 학습 방법이 평균적으로 더 우수한 예측함수를 만들어낸다는 것은 서로 다른 의미를 갖는다.

이러한 관점에서 Conditional Prediction Error는 학습의 결과물인 예측함수를 평가하는 기준이며, Expected Prediction Error는 예측함수를 만들어내는 학습 방법의 평균적인 성능을 평가하는 기준이라고 할 수 있다.

## In-sample Prediction Error

이전 글에서는 Training Error와 Prediction Error 사이의 평균적인 차이를 Optimism으로 정의하였다.

Training Error는 학습데이터로부터 직접 계산할 수 있으므로, Optimism을 추정할 수 있다면 이를 보정하여 Prediction Error를 추정하는 방법을 생각해볼 수 있다.

이러한 접근을 기반으로 제안된 대표적인 모형 평가 기준으로 Mallows' $C_p$가 있다. 그런데 고전적인 Mallows' $C_p$의 유도 과정에서는 학습에 사용한 설명변수의 값을 고정한 상태에서 예측성능을 평가한다. 이는 지금까지 정의한 Prediction Error와는 다른 평가 관점이다.

지금까지는 설명변수와 반응변수를 모두 새롭게 관측하는 상황을 고려하였다. 이번에는 학습에 사용한 설명변수의 값은 그대로 두고, 그에 대응하는 새로운 반응변수를 관측하는 상황을 생각해보자. 학습데이터를 다음과 같이 나타내고,

$$
\mathcal T=\{(x_i,y_i)\}_{i=1}^{N}
$$

각 $x_i$에서 조건부 분포 $Y\mid X=x_i$를 따르며, 설명변수가 주어졌을 때 기존 반응변수들과 독립적인 새로운 반응변수를 $Y_i^{new}$라고 하자. 이때 Prediction Error를 다음과 같이 정의할 수 있다.

$$
R_{\mathrm{in}}(\hat g_{\mathcal T})
=
\frac{1}{N}\sum_{i=1}^{N}
E[(Y_i^{new}-\hat g_{\mathcal T}(x_i))^2\mid\mathcal T]
$$

이를 **In-sample Prediction Error**라고 한다.

Training Error와 In-sample Prediction Error를 비교해보자.

$$
\widehat R_{\mathcal T}(\hat g_{\mathcal T})
=
\frac{1}{N}\sum_{i=1}^{N}
(y_i-\hat g_{\mathcal T}(x_i))^2
$$

$$
R_{\mathrm{in}}(\hat g_{\mathcal T})
=
\frac{1}{N}\sum_{i=1}^{N}
E[(Y_i^{new}-\hat g_{\mathcal T}(x_i))^2\mid\mathcal T]
$$

두 값은 모두 학습에 사용한 설명변수 $x_i$에서 예측오차를 평가한다. 그러나 Training Error는 예측함수의 추정에 사용된 반응변수 $y_i$를 다시 사용하는 반면, In-sample Prediction Error는 추정에 사용되지 않은 새로운 반응변수 $Y_i^{new}$를 사용한다.

즉, In-sample Prediction Error에서 In-sample이라는 표현은 학습데이터의 반응변수를 재사용한다는 의미가 아니라, 설명변수의 위치를 유지한다는 의미이다.

이처럼 학습에 사용한 설명변수에서 새로운 반응변수를 예측하는 평가 관점을 **Same-X**라고 하며, 새로운 설명변수와 반응변수를 함께 고려하는 평가 관점을 **Random-X**라고 한다.


## Prediction Error의 구분과 모형 선택

지금까지 살펴본 Prediction Error는 다음 두 가지 기준에 따라 구분할 수 있다.

- **기댓값의 대상**: 학습데이터를 고정하는가, 학습데이터의 변동성까지 고려하는가?
- **예측의 대상**: 학습에 사용한 설명변수에서 예측하는가, 새로운 설명변수에서 예측하는가?

이를 표로 정리하면 다음과 같다.

| 구분 | Same-X | Random-X |
|---|---|---|
| Conditional | $R_{\mathrm{in}}(\hat g_{\mathcal T})$ | $R(\hat g_{\mathcal T})$ |
| Expected | $E_{\mathcal T}[R_{\mathrm{in}}(\hat g_{\mathcal T})]$ | $E_{\mathcal T}[R(\hat g_{\mathcal T})]$ |

위 표에서 Expected는 설명변수의 변동성을 포함한 학습데이터 전체에 대해 기댓값을 취한 경우이다.

이러한 구분은 모형의 평가 목적뿐만 아니라 Prediction Error의 추정 방법을 선택할 때에도 중요하다. 앞서 언급한 Mallows' $C_p$의 경우처럼, Prediction Error를 추정하기 위해 제안된 여러 통계적 방법들이 반드시 동일한 Prediction Error를 추정하는 것은 아니기 때문이다.

## 참고문헌

- Hastie, T., Tibshirani, R., & Friedman, J. (2009). 
  [The Elements of Statistical Learning (2nd ed.)](https://hastie.su.domains/ElemStatLearn/). 
  Springer. Chapter 7: Model Assessment and Selection.

- Rosset, S., & Tibshirani, R. J. (2020). 
  [From Fixed-X to Random-X Regression: Bias-Variance Decompositions, Covariance Penalties, and Prediction Error Estimation](https://arxiv.org/abs/1704.08160). 
  Journal of the American Statistical Association, 115(529), 138–151.