---
title: "[GLM] #01. Generalized Linear Model(GLM)이란?"
summary: "반응변수가 0과 1만 갖거나 사건의 횟수를 나타낸다면 어떻게 회귀모형을 세울까? 반응변수의 분포와 조건부 평균을 연결하는 링크함수에서 출발한다."
date: 2026-11-02 18:21:00 +0900
last_modified_at: 2027-01-02 16:31:00 +0900
categories:
  - Statistics
  - Applied Statistics
  - Regression
tags:
  - GLM
  - Generalized Linear Model
math: true
toc: true
published: true
---

선형회귀(Linear Regression)는 통계학에서 가장 널리 사용되는 회귀모형이다. 일반적인(General?) 선형회귀에서는 반응변수(Response Variable)의 조건부 분포를 다음과 같이 표현한다.

$$
E(Y|X)=X\beta  \\
Y \mid X \sim N(X\beta,\sigma^2)
$$

즉, 설명변수(Explanatory Variable)의 선형결합이 **반응변수의 평균을 직접** 설명한다고 가정한다.

여기서 중요한 점은 정규분포의 지지집합(support) 이 실수 전체라는 것이다. 이 모형에서 $Y$가 이론적으로 음의 무한대부터 양의 무한대까지 어떤 값이라도 가질 수 있다고 가정한다.

이러한 구조는 전체의 범위를 가지는 반응변수를 다루는 데 매우 효과적이지만, 모든 종류의 데이터를 동일한 방식으로 설명하기에는 한계가 있다. 예를 들어 다음과 같은 반응변수를 생각해보자.

- 감염 여부 (0 또는 1)
- 하루 동안 발생한 교통사고 건수
- 보험가입금액 대비 지급보험금의 비율
- 항상 양수인 지급보험금

이러한 데이터는 반응변수의 특성이 서로 다르며, 평균이 가질 수 있는 범위 역시 서로 다르다. 예를 들어 확률은 항상 0과 1 사이의 값을 가져야 하고, 사고의 발생 횟수는 음이 아닌 정수일 수 밖에 없다. Generalized Linear Model(GLM)은 이러한 문제를 해결하기 위해 제안된 회귀모형이다.

---

## GLM의 핵심 아이디어

GLM은 선형회귀를 완전히 새로운 모형으로 대체하는 것이 아니다. 오히려 선형회귀의 가장 중요한 아이디어인

> **"설명변수는 선형적으로 결합한다."**

는 그대로 유지하면서, 반응변수의 조건부 평균과 선형예측자를 연결하는 방식을 일반화한 모형이다. 일반적인 선형회귀에서는

$$
E(Y|X)=X\beta
$$

를 가정한다. 반면 GLM에서는 반응변수의 조건부 평균에 링크함수(Link function)라는 것을 적용하여,

$$
g\big(E(Y|X)\big)=X\beta
$$

를 가정한다. 여기서 $g(\cdot)$를 **링크함수(Link Function)** 라고 한다. GLM에서는 평균 자체가 아니라 **평균의 적절한 변환**이 설명변수의 선형결합과 연결된다.

---

## GLM의 세 가지 구성요소

GLM은 다음 세 가지 요소로 구성된다.

### 1. Random Component

반응변수가 어떤 조건부 확률분포를 따르는지를 정의한다. 예를 들어

- Normal
- Bernoulli
- Binomial
- Poisson
- Gamma

등이 사용된다.

---

### 2. Systematic Component

설명변수의 선형결합이다.

$$
X\beta
$$

이를 **선형예측자(Linear Predictor)** 라고 하며, GLM에서도 이 선형구조는 그대로 유지된다.

---

### 3. Link Function

반응변수의 평균과 선형예측자를 연결한다.

$$
g(\mu)=X\beta
$$

링크함수를 적절히 선택하면 확률은 항상 0과 1 사이에, 평균 발생 건수는 항상 양수가 되도록 자연스럽게 모델링할 수 있다.

---

## 간단한 GLM의 예시

## GLM은 어떻게 활용될까?

GLM의 대표적인 예가 **Logistic Regression**이다.

예를 들어 기업의 도산 여부를 예측한다고 하자. 반응변수는

- 도산한 경우 : 1
- 그렇지 않은 경우 : 0

으로 표현된다. 이때 우리가 알고 싶은 것은 기업이 도산할 조건부 확률

$$
P(Y=1|X)
$$

이다.

반응변수 $Y$는 0 또는 1의 값만 가지므로, Logistic Regression에서는 반응변수의 조건부분포를 다음과 같이 가정한다.

$$
Y|X \sim \text{Bernoulli}(p)
$$

여기서

$$
p=P(Y=1|X)
$$

이다.

Logistic Regression의 **Random Component**로는 Bernoulli 분포를 선택한다.

하지만 확률 $p$는 항상 0과 1 사이의 값을 가져야 하는 반면, 설명변수의 선형결합 $X\beta$는 모든 실숫값을 가질 수 있다. 따라서 두 값을 그대로 같다고 둘 수는 없다. Logistic Regression에서는 확률 $p$에 **Logit Link**를 적용한다.

$$
\log\left(\frac{p}{1-p}\right)=X\beta
$$

여기서

$$
g(p)=\log\left(\frac{p}{1-p}\right)
$$

를 **Logit Link**라고 한다. Logit Link는 0과 1 사이의 확률을 실수 전체의 범위로 변환한다. 따라서 모든 실숫값을 가질 수 있는 $X\beta$와 자연스럽게 연결할 수 있다. 이를 다시 확률에 대한 식으로 정리하면

$$
p
=
\frac{1}
{1+\exp(-X\beta)}
$$

가 된다. 이 식의 결과는 항상 0과 1 사이에 존재하므로, 확률의 범위를 벗어나는 예측값이 발생하지 않는다.

정리하면 Logistic Regression은 다음과 같은 GLM이다.

- **Random Component**: Bernoulli 분포
- **Systematic Component**: $X\beta$
- **Link Function**: Logit Link

즉,

$$
Y|X \sim \text{Bernoulli}(p),
\qquad
\log\left(\frac{p}{1-p}\right)=X\beta
$$

로 표현할 수 있다.

GLM은 반응변수의 특성에 맞는 확률분포를 선택하고, 그 평균을 적절한 링크함수를 통해 설명변수의 선형결합과 연결한다.

## 일반적인 선형회귀도 GLM의 특수한 경우

당연하게도 일반적인 선형회귀 역시 GLM의 한 종류이다.

선형회귀에서는

- Random Component는 Normal Distribution
- 링크함수는 Identity Link

를 사용한다.

$$
g(\mu)=\mu
$$

인 경우가 바로 우리가 익숙하게 사용하는 선형회귀이다. 따라서 GLM은 선형회귀를 대체하는 새로운 기법이 아니라,

> **선형회귀를 다양한 형태의 반응변수까지 확장한 통합적인 회귀모형**

이라고 이해하는 것이 가장 자연스럽다.

---

## 마무리

GLM의 핵심은 설명변수를 비선형으로 만드는 것이 아니다. 설명변수는 여전히

$$
X\beta
$$

라는 선형결합을 유지하면서,  **반응변수의 평균과 선형예측자를 연결하는 방식**을 일반화한 것이다.