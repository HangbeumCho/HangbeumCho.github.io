---
title: "[GLM] #03. 분산함수와 Overdispersion"
summary: "운전자마다 사고 위험이 다르면 전체 사고 건수의 분산은 왜 평균보다 커질까? 포아송 모형을 통해 분산함수와 과산포의 관계를 살펴본다."
date: 2027-01-02 16:22:00 +0900
last_modified_at: 2027-01-02 23:24:00 +0900
categories:
  - Statistics
  - Applied Statistics
  - Regression
tags:
  - GLM
  - Generalized Linear Model
  - Variance Function
  - Dispersion Parameter
  - Overdispersion
math: true
toc: true
published: true
---

앞선 GLM에 대한 두 글에서는 [GLM의 기본 개념](/posts/GLM_01_introduction/)과 [반응변수를 변환하는 방법과 GLM의 차이](/posts/GLM_02_transformation/)를 살펴보았다. GLM은 반응변수 자체를 변환하는 것이 아니라, 반응변수의 특성에 맞는 확률분포를 선택하고 그 평균을 Link Function을 통해 설명변수의 선형결합과 연결한다.

$$
g(E[Y|X])=X\beta
$$

지금까지는 주로 반응변수의 평균을 어떻게 모델링할 것인가에 대해 이야기하였다. 이진자료의 경우 조건부 평균이 0과 1 사이의 값을 갖도록 하는 식이었다. 그렇다면 GLM에서 확률분포를 선택하는 것이 단순히 반응변수가 가질 수 있는 값의 범위를 고려하기 위함일까?

예를 들어 개수자료를 모델링하기 위해 Poisson 분포를 선택했다고 하자. Poisson 분포의 성질에 의해 다음이 성립한다.

$$
E[Y|X]=\operatorname{Var}(Y|X)
$$

즉, Poisson 분포를 선택하는 순간 반응변수의 조건부 평균과 조건부 분산이 동일하다는 가정까지 하게 된다.

그러나 실제 데이터가 항상 이러한 관계를 따르는 것은 아니다. 예를 들어 운전자별 교통사고 발생 건수를 생각해보자. 운전자마다 운전 습관, 운행 거리, 운전 경력 등이 다르기 때문에 사고가 발생할 위험도 서로 다를 것이다. 이러한 차이를 모형에서 충분히 고려하지 못한다면, 사고 건수의 변동성이 Poisson 모형에서 가정하는 것보다 크게 나타나는 것은 오히려 자연스러운 현상이다.

## 평균과 분산의 관계

일반적인 선형회귀에서는 반응변수의 조건부 분포를 다음과 같이 가정한다.

$$
Y|X \sim N(X\beta,\sigma^2)
$$

설명변수에 따라 반응변수의 조건부 평균은 달라지지만, 조건부 분산은 일정하다고 가정한다. 우리가 선형회귀에서 흔히 이야기하는 등분산성(Homoscedasticity)이다. 그러나 현실에서는 이러한 가정이 다소 부자연스러울 수 있다. 예를 들어 월 기대소득이 100만원인 사람과 1억원인 사람의 소득 변동성이 동일하다고 가정하는 것이 과연 적절할까? 평균이 커짐에 따라 변동성도 커지는 것이 오히려 자연스러운 경우가 많다.

그렇다면 다른 확률분포에서는 평균과 분산이 어떠한 관계를 가질까?

### Gamma 분포

Gamma 분포는 형상모수(Shape Parameter) $\alpha$와 비율모수(Rate Parameter) $\beta$를 이용하여 표현할 수 있다. 평균과 분산이 다음과 같으므로, 

$$
\begin{aligned}
E[Y]&=\frac{\alpha}{\beta}\\
\operatorname{Var}(Y)&=\frac{\alpha}{\beta^2}
\end{aligned}
$$

Gamma 분포의 경우에는 평균을 $\mu(X)$라고 하면 다음과 같아진다. ($\alpha$는 일정하고 $\beta$가 설명변수에 따라 달라진다고 가정하자.)

$$
\begin{aligned}
E[Y|X]&=\mu(X)\\
\operatorname{Var}(Y|X)&=\frac{1}{\alpha}\mu(X)^2
\end{aligned}
$$

$\alpha$가 일정하다면 조건부 분산은 조건부 평균의 제곱에 비례한다. 예를 들어 기대 지급보험금이 2배가 된다면 지급보험금의 표준편차 역시 2배가 된다고 가정하는 것이다.

### Poisson 분포

반응변수의 조건부 분포가 Poisson 분포를 따른다고 가정하자.

$$
Y|X\sim\operatorname{Poisson}(\mu(X))
$$

$$
\begin{aligned}
E[Y|X]&=\mu(X)\\
\operatorname{Var}(Y|X)&=\mu(X)
\end{aligned}
$$

정규분포를 가정한 선형회귀와 달리, Poisson 회귀에서는 설명변수에 따라 조건부 평균이 달라지면 조건부 분산 역시 달라진다. 기대 사고 건수가 높은 운전자일수록 실제 사고 건수의 변동성도 크다고 가정하는 것이다.

### Negative Binomial 분포

Poisson 분포와 마찬가지로 음이항분포(Negative Binomial Distribution) 역시 음이 아닌 정수를 반응변수로 하는 확률분포이다. 음이항분포의 모수를 $r$과 $p$로 표현하면 평균과 분산은 다음과 같다. 여기서 반응변수 $Y$는 $r$번의 성공이 발생하기 전까지의 실패 횟수이다.

$$
\begin{aligned}
E[Y]&=\frac{r(1-p)}{p}, \quad
\operatorname{Var}(Y)&=\frac{r(1-p)}{p^2}
\end{aligned}
$$

평균을 $\mu(X)$라고 하면 조건부 평균과 조건부 분산을 다음과 같이 표현할 수 있다. ($r$은 일정하고, $p$가 설명변수에 따라 달라진다고 하자.)

$$
\begin{aligned}
E[Y|X]&=\mu(X)\\
\operatorname{Var}(Y|X)&=\mu(X)+\frac{1}{r}\mu(X)^2
\end{aligned}
$$

$r$이 일정하다면 Poisson 분포와 마찬가지로 평균이 증가함에 따라 분산도 증가한다. 그러나 Poisson 분포에서는 분산이 평균에 비례하는 반면, 음이항분포에서는 평균의 제곱에 비례하는 항이 추가되어 있다. 따라서 동일한 평균을 갖더라도 음이항분포는 Poisson 분포보다 큰 분산을 가지며, 평균이 커질수록 두 분포의 분산 차이도 커진다.

즉, 반응변수가 동일한 개수자료이더라도 어떠한 확률분포를 선택하느냐에 따라 서로 다른 분산 구조를 가정하게 된다. GLM에서 Random Component를 선택한다는 것은 반응변수의 조건부 확률분포를 선택하는 것이므로, 자연스럽게 조건부 평균이 변함에 따라 조건부 분산이 어떻게 변하는지에 대한 가정도 함께 부여하게 된다.

## 분산함수(Variance Function)

앞서 살펴본 확률분포들은 평균과 분산의 관계가 서로 다르지만, 조건부 분산을 조건부 평균의 함수와 상수의 곱으로 표현할 수 있다는 공통점이 있다. 모든 확률분포가 다음과 같은 구조를 갖는 것은 아니지만, GLM에서는 데이터의 변동성을 설명하는 방법으로 다음과 같은 분산 구조를 활용한다.

$$
\operatorname{Var}(Y|X)=\phi V(\mu(X)), \quad \mu(X)=E[Y|X]
$$

- $V(\mu)$ : 분산함수(Variance Function)
- $\phi$ : 산포모수(Dispersion Parameter)

분산함수는 평균이 달라짐에 따라 분산이 어떠한 형태로 변하는지를 나타내고, 산포모수는 분산의 전반적인 크기를 결정한다.

| 확률분포 | 조건부 분산 | 분산함수 $V(\mu)$ | 산포모수 $\phi$ |
|---|---|---|---|
| Normal | $\sigma^2$ | $1$ | $\sigma^2$ |
| Poisson | $\mu$ | $\mu$ | $1$ |
| Negative Binomial | $\mu+\frac{1}{r}\mu^2$ | $\mu+\frac{1}{r}\mu^2$ | $1$ |
| Gamma | $\frac{1}{\alpha}\mu^2$ | $\mu^2$ | $\frac{1}{\alpha}$ |


### 분산함수와 산포모수의 차이

GLM에서 분산함수는 선택한 확률분포에 의해 결정된다. 예를 들어 Poisson 분포를 선택하면 분산함수는 $V(\mu)=\mu$가 되고, Gamma 분포를 선택하면 $V(\mu)=\mu^2$가 된다. 그런데 확률분포가 갖는 평균과 분산의 관계를 그대로 사용하기에는 실제 데이터의 변동성이 너무 크거나 작을 수 있다. 

예를 들어 사고 발생 건수를 모델링할 때 평균과 분산이 비례한다는 구조는 적절하지만, 평균과 분산이 동일하다는 가정은 지나치게 강한 가정일 수 있다. 이러한 경우 분산함수는 그대로 유지하면서 분산의 크기만을 조절하는 방법을 생각할 수 있다.

$$
\operatorname{Var}(Y|X)=\phi\mu(X)
$$

위 식에서 $\phi$가 1보다 크다면 동일한 평균을 갖는 Poisson 분포보다 큰 분산을 가지게 된다. 물론 이 경우 더 이상 Poisson 분포를 따른다고 할 수는 없다. 하지만 확률분포 전체를 새롭게 지정하지 않고도 평균에 대한 추론을 진행할 수 있다. 


## 과산포(Overdispersion)

실제 데이터의 변동성이 모형에서 가정하는 것보다 크게 나타나는 현상을 **과산포(Overdispersion)** 라고 한다. Poisson 회귀에서는 조건부 평균과 조건부 분산이 동일하다고 가정하므로, 실제 데이터에서 다음과 같은 관계가 나타난다면 과산포가 존재한다고 볼 수 있다. 과산포는 실제 데이터를 모델링하는 과정에서 자연스럽게 발생할 수 있는 현상이다.

$$
\operatorname{Var}(Y|X)>E[Y|X]
$$

### 과산포의 발생 원인 : 개체 간 이질성(Heterogeneity)

개별 운전자의 사고 건수가 자신의 사고 발생률을 모수로 하는 Poisson 분포를 따른다고 가정하자. 운전자마다 사고 위험이 다르므로, 전체 운전자 중 한 명을 임의로 선택하였을 때의 사고 발생률을 확률변수 $\Lambda$로 표현할 수 있다.

$$
Y|\Lambda\sim\operatorname{Poisson}(\Lambda)
$$

개별 운전자의 사고 발생률이 주어졌을 때는 평균과 분산이 동일하다.

$$
E[Y|\Lambda = \lambda]=\operatorname{Var}(Y|\Lambda = \lambda)=\lambda
$$

그런데 운전자별 사고 발생률을 구분하지 않고 전체 운전자의 사고 건수를 살펴보면 어떨까? 전체 평균과 분산은 다음과 같이 표현할 수 있다.

$$
E[Y]=E[E[Y|\Lambda]]=E[\Lambda]
$$

$$
\begin{aligned}
\operatorname{Var}(Y)
&=E[\operatorname{Var}(Y|\Lambda)]
+\operatorname{Var}(E[Y|\Lambda])\\
&=E[\Lambda]+\operatorname{Var}(\Lambda)
\end{aligned}
$$

$$
\boxed{
\operatorname{Var}(Y)=E[Y]+\operatorname{Var}(\Lambda)
}
$$

결국 평균보다 분산이 $\operatorname{Var}(\Lambda)$만큼 크게 된다. 전체 사고 건수의 변동성은 두 가지 요인으로부터 발생한다.

- $E[\Lambda]$ : 동일한 운전자에게서 발생하는 사고 건수의 확률적 변동성
- $\operatorname{Var}(\Lambda)$ : 운전자마다 사고 위험이 다르기 때문에 발생하는 변동성

개별 운전자의 사고 건수가 Poisson 분포를 따르더라도, 운전자 간 사고 위험의 차이로 인해 전체 사고 건수의 분산은 평균보다 커질 수 있다. 이러한 점에서 과산포는 단순히 데이터의 이상 현상이라기보다는, 서로 다른 특성을 가진 개체들을 함께 모델링하는 과정에서 자연스럽게 발생할 수 있는 현상이다.

### 설명변수를 고려한 이후의 과산포

그런데 지금까지 살펴본 것은 운전자별 특성을 고려하지 않은 전체 사고 건수의 평균과 분산이다. GLM에서는 설명변수를 이용하여 운전자별 조건부 평균을 모델링한다. 이번에는 운행 거리, 운전 경력 등의 설명변수 $X$를 포함시켜, 개별 운전자의 사고 발생률 $\Lambda$를 설명하도록 모형을 만들어보자. 

$$
Y|(\Lambda,X)\sim\operatorname{Poisson}(\Lambda)
$$

조건부 평균과 조건부 분산은 다음과 같다.

$$
\begin{aligned}
\mu(x)
&=E[Y|X=x]\\
&=E_{\Lambda|X=x}
\left[E_{Y|\Lambda,X=x}[Y]\right]\\
&=E_{\Lambda|X=x}[\Lambda]
\end{aligned}
$$

$$
\begin{aligned}
\operatorname{Var}(Y|X=x)
&=E_{\Lambda|X=x}
\left[\operatorname{Var}_{Y|\Lambda,X=x}(Y)\right]\\
&\quad+\operatorname{Var}_{\Lambda|X=x}
\left(E_{Y|\Lambda,X=x}[Y]\right)\\
&=E_{\Lambda|X=x}[\Lambda]
+\operatorname{Var}_{\Lambda|X=x}(\Lambda)\\
&=\mu(x)+\operatorname{Var}(\Lambda|X=x)
\end{aligned}
$$

만약 설명변수만으로 운전자 간 사고 위험의 차이를 모두 설명할 수 있다면 $\operatorname{Var}(\Lambda \mid X=x)=0$이므로 조건부 평균과 조건부 분산은 동일하게 된다. 반면 설명변수를 고려한 이후에도 운전자 간 사고 위험의 차이가 남아 있다면, 조건부 분산은 조건부 평균보다 크게 나타난다. 따라서 설명변수를 고려한 이후에도 남아 있는 사고 발생률의 이질성 $\operatorname{Var}(\Lambda \mid X=x)$만큼 조건부 분산은 조건부 평균보다 커진다.


## 정리

GLM에서는 반응변수의 조건부 확률분포를 선택하고, Link Function을 통해 조건부 평균을 설명변수와 연결한다. 이 과정에서 확률분포의 선택은 반응변수가 가질 수 있는 값의 범위뿐만 아니라 평균과 분산의 관계에 대한 가정까지 포함한다.

이번 글에서는 교통사고 발생 건수를 모델링하기 위해 Poisson 분포를 선택하였다. 그러나 Poisson 회귀를 통해 조건부 평균을 적절하게 설명하더라도, 설명변수로 설명되지 않는 운전자 간 사고 위험의 이질성으로 인해 다음과 같은 과산포가 발생할 수 있음을 확인하였다.

$$
\operatorname{Var}(Y|X)=\mu(X)+\operatorname{Var}(\Lambda|X)
$$

이에 대응하기 위해 두 가지 방법을 생각해볼 수 있다. 

 - Quasi-Poisson : Poisson 분산함수는 유지하면서 산포모수를 통해 분산의 크기를 조절하는 방법
 - Negative Binomial : 다른 확률변수를 선택하여 분산함수 자체를 변경하는 방법

 결국 GLM에서 확률변수를 선택할 때에는 반응변수가 가질 수 있는 값의 범위뿐만 아니라, 해당 확률분포가 가정하는 평균과 분산의 관계가 실제 데이터를 설명하기에 적절한지도 고려할 필요가 있다.

