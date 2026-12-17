Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522778;
	b=RKTaMenx4xKG7E65D9tn0L4HE0b5TQOobyhrq5icaqqSXoAYNWsWG0djwx977M06GaOY
	 Y/2snPUt+RRblHfAr2WIJ32CCBmLN76SeZKucKob0sCMi75Zcm916/jGJR8XobGnAXcwM
	 yBgYfWcFyBFUpm6Bm/7oqiPFo3c0cZ7utABSr1Jd5Hg7Oh8CvuAb5OKQGm0NOqfnag3/+
	 AmBHeIVjGODZomz5rCYB4luEl4aoPNOkDhLzOz+Zz22/+rj3mhB+p2Xh6vW8qwdAygGs5
	 0DG35CMgeUqYYXXFM94t8rqszaYO/mQ5hdyWanb89Aab/TeIWCzqme49yb2xIBch5Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hBce/Zx3tjh7MK1Cg7oLKabuIze+/6ejujRxN8zaubc=;
	b=opyQSm0GR2UB2yer3clnCeRZHCUajBHPLkAD4vfvoy8LGxRH0dDq3XSj4k+DMf1IR6ur
	 deLg/pM3t1r+9L2jcP/V7S47A99yE4YLW5lc7OmB4tSBpirY+V5d1z+HrnV+FcYVIGeEO
	 B8R0orBhZCJYtKxsm1hNj8Qxu+vuOg1MzEIrRrUpCuX8XXQtPFODEKAMuJ25kBleDO1ZK
	 HUi9EnEumMPAimBILitvPFUlILrz+zgAPkqS3N+U7x9cdRDO6OZ7X6xRCTjD8avm6hyvV
	 Fm6M6FVq8anW2QjZ2eBeuMFswdLNA0+p/xDnNmxBX1AbykE2XpsgquUj6jorpmlxERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pOcyUcIU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdyxLGa8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDC9606A689
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDC9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pOcyUcIU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdyxLGa8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcb6v1021880
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:52:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hBce/Zx3tjh7MK1Cg7oLKabuIze+/6ejujRxN8zaubc=; b=pOcyUcIU651MIXJW
	BOPYQ88aa7x0KP+kI5FIn+9FIqYxGsfe86nWTbdNoQh0rHl/gBI/K7EJvouH3PYC
	4gSk+zZbf3rrqrSvNwBrusiaUo10EnizHqCAsuX5GyfFDuGUCVa2ypTiVg3peOy0
	zHJstj/2z0F9VK33k5adloTaF0K3TJEPNSbn9cXaLwXabqrdYUyKqsmQXkcysUeO
	2yGXZ6BmXi4ftQVZYGdUXtE4HP1vA4uXN93jH8unAsam1SUzVhFwgemqjJHzaiOT
	LNyaDnFYqf+oWMIAgOfWNRwvvXjhJ6rw28mdf2VtMEuLWXdIIfjJZE1D8C8zcPqP
	+4F8rw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2sycb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:52:56 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9806756ea40so478030241.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 07:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522776; x=1798127576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hBce/Zx3tjh7MK1Cg7oLKabuIze+/6ejujRxN8zaubc=;
        b=cdyxLGa8lXSKiRz/PqLWrX70zs2uJpjKyE+CTxMXBfZPVsyWiVsgfrZjqvdZS9MYNZ
         SFbZSNNbftjuqo2tS3C1b1pOTPqzZfJNqsQCFS8zY8BT9YqLHQp3iO4U7ebVhW1x+WQp
         +BRTOAGF78/5re8d5OHfZSTj9sdwDjeloUIG+6WNIv7V3Ta/LHtqI2D2UiWyMqh9xvw0
         xzJENUjWuKJuSr18W+NUqfPyMYcpM/G4jiqeQevZ5nkBtPs+3wVnLBhv8yk7GUXPhTMr
         PratSPoV5hrwx39YgiQUGAlUlzlOoRYSf81dT4E08sfqmjjg74bXk3nXOZ3KYZf1r76p
         KzkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522776; x=1798127576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hBce/Zx3tjh7MK1Cg7oLKabuIze+/6ejujRxN8zaubc=;
        b=WhoDB3xrEfBN3hhmPwp/I6NV42jkF0TOAz3NhqvrnyFfdRTpMBuUg70mpPm8h/bHS7
         pYJorasCCvCgBf75DDR/CVwTWgnOj0tnBUITJABZLtcwUKtcrWBiixBLutEKHzb15NWe
         3dakR3hEfNCGt3VwwFXFfdQ6qEFK86Lx35BahdNRUZlAF3wJSzLA2kulVIzt4247h9AT
         xT1LQHk3P6T3PCAqHuxnZx0m2eRB9QskaCv4X4kffDlWcnXQ2dbstkhscvKoNdmpYQse
         +lHkfP+6aUGyj9TyCr6ZoMTzGjSidDJikAU6UToLM5XV409J/VLdYZjaXBPjCFQf4Wq9
         yb2g==
X-Forwarded-Encrypted: i=1; AL+hErFOilMxhB5jw8pJPmp1W+1L3KW2+4/Wm0r5hIWDWc4QOBqTyDw/q/kxx1qxZo3G57XdH5n5zyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHkplHMJ8LtCbLLlkotXtGaFouq1aTBL+P8F63F/N3TvI1gS7I
	VIJlLRsc/yMfDmjD8aAqNmWJ0L5YG7yL/T/+jZ03F72c4S0/t6tdq2FmA+nfuNLSvpCbScdAHmo
	s+t/urajn8hts15Z3RN/7gwEhUVtC+G0iI42JvJWvzwz2sByRpYrW/ioBr4Q=
X-Gm-Gg: AZFdTZcYlod9GnXzKoTlFNe+/sICvChKPrcKyYxnVnMmh3StSbM2UixU6gucUTUSPSS
	q2TMSGH4BbHpjzVZr7fZWHXKbeK0HvRwppCaq6gQiW8Ei7nbDfkuQ8Qlm8sMqhccr+QWrUY12SU
	8Xy5u2E2J4PJ2GvE3u7rzJGePlUs1hqozvp1MgcuN6q1Hr6CJghn9+YaZtruD50pN6+6tmMIP5k
	IY92DlCcqiGOGorymw2sGHgg9dIHr19uNBA3OIfp/28aRfatwaZdRt5RJ2F46srAsCCwBeHUExx
	9t1hmIM6fTnK93F0ZKJOCh66zob+5J3a8PpWZC+MoSMSQMUQgUH7ldOSURbQd2aP6jnw39mGEEQ
	ZJzNMkPHyKMhFHEosadpGdy5awIKePRkuBrxigBBoyHj2lXxwACNTFgARw5562waQwvZrHEnfA0
	sS3eQd+d0qI4MEvsMR/ml2xFpgkR+1OfbRcloBmu+WlLuIqcXfoVyLKSUYoSKdNFJ8Tt1FEA9MC
	A==
X-Received: by 2002:a05:6102:808e:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7dd6c393c1fmr1195301137.31.1797522775725;
        Thu, 17 Dec 2026 07:52:55 -0800 (PST)
X-Received: by 2002:a05:6102:808e:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7dd6c393c1fmr1195279137.31.1797522775287;
        Thu, 17 Dec 2026 07:52:55 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:54 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:44 +0100
Subject: [PATCH v2 4/5] dt-bindings: clock: qcom: document the Seca
 South-East Global Clock Controller
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-seca-gcc-segcc-v2-4-09f0e80870ed@oss.qualcomm.com>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
In-Reply-To: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4890;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=hLol+HYE6vlI9bYvwS8R8o0Xm3K2LBy3DV+wnzHmqws=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLwaFSJeQJzY7Lk3ApBPNbxy+c6exrqwnDq
 Z9IKq/myGCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 wzNrD/9ePTFRqTjgPs9z+PegknxevTmFggYE61LhY/k16LsIJ5NrsSLuVEXEj83T+BrFVJsvUT0
 /66IqxHe9Vg56X4YjqESvDfDkzJSRP9/naECBC45abCgjtinbp9rh3xGKkGlWBJN5TX2qY6YUaf
 Waq9KcG/yFqL8Hd9n2dI2icu+EEmEi1XnfXXOrOBmZp8j8H1A+hh3GF8v4VO5D234rk0kDJy4w4
 IbHyYRwpPMoJpJhBsj5kxU3T0Xq08nuhhJcAVvSCYNIJfZCJuFvzi5WTuznMW+CP7KoOL4gAjAf
 Jq6CT/Eor2lkcKLszU93ram/NRLXf0torD91o7qwyKs7TIlxiEYe0w9zaPG0BY2g5IlvJoVRnLP
 Cv02KdCf00ts8nbpbLN0f0k1wfDKvNZ0RqElrXauYmDLMXLrbj62fF5Z71mmULl8m38+EidqVmo
 dWh3s65UV7Ue6Cg4DwQ0+ojGgJmAHRWsHThhiJBVn1G1p+78QpRSFp4mjYBtsn0bSE+Kr0c34G5
 YL4qUozrTZQEN5l8PYrPtQ8J5+13pLniohiLcN9ignvAOXFtizia2qHcelcSEyGXxwIYkrwaHyu
 IoxkjJtlbIil6fGQh9oIDxJCk3KmpOnRIw7wFiLg0TmxLjwPxW5w4NN8NB7VJ3dRUI1JAkRqPgq
 eV77nkH6dc7xCYg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: PGf7wty0cn4kdzcmxKPPlXSAw3Pb3-ca
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX7S3YOpNwiHJ3
 k8mgSy11uwPyXYoAYNuBeFW9lJ5tvNmUZtkO0I4YLCec0UqZVSbXRxJXnG+FutFHE7uwoOwxV5i
 Ur2Hi36fn5fDtkxTsawcIfod4HYTmtk=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b240558 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=S4IR1ZvLYy77qMVlJDIA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX3vvmnQsR+ILT
 LtZ2K78c12SIH9eoD4U7IF+Ht3IsXU8GQMLEu3NGq9kZlEvrjhWOTqHk83cqcvSGHdj+cJ/yZjl
 UDuBETiKOZekaNyqzodhz2t2V1MY9V3todo2Eq2dA3WYBGfj09cTXosn2/boZ6Wx7XFvQV3So42
 qAzL0YcAeA7em6+MhshPtCLMUv8E9iA3ZaKQfbDWfj7Fs4pLumK9uNZ2WCgqQNKEczou7yFO085
 a4W6/FcaPw3Z7TYBEWeRXlf4qEr+ujbe3LgKTHSZUezZoTFCgK9sPMd5Mu1pnlzQ+Qev3iDpGqs
 N9cosBXMucIV+/C7pFZlZZ8QS+7KX2GoJp2oBo91fPvQlUqNQ/b/HqyL7/sR1OEMVfc6I16mqo5
 LFVWpziPPEP6Sab33qOxsK9oc5L5ujo0fgbaot1quxxg63mgphHWaah0ieWcgZMDdmloMFPLanB
 VXtqDDAvK9TxIHWwcdA==
X-Proofpoint-GUID: PGf7wty0cn4kdzcmxKPPlXSAw3Pb3-ca
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170063

The South-East module of the Global Clock Controller on Qualcomm Seca
provides the EMAC, GP and TSCSS clocks, power domains and resets. Add a
devicetree binding describing it.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,seca-segcc.yaml | 57 ++++++++++++++++++
 include/dt-bindings/clock/qcom,seca-segcc.h        | 68 ++++++++++++++++++++++
 2 files changed, 125 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-segcc.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-segcc.yaml
new file mode 100644
index 0000000000000..37ce4fdbeb4db
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-segcc.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,seca-segcc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: South East Global Clock & Reset Controller on Qualcomm Seca SoC
+
+maintainers:
+  - Bartosz Golaszewski <brgl@kernel.org>
+
+description: |
+  Qualcomm South East Global Clock Control (SE) module provides the clocks,
+  resets and power domains on Seca SoC.
+
+  See also: include/dt-bindings/clock/qcom,seca-segcc.h
+
+properties:
+  compatible:
+    const: qcom,seca-segcc
+
+  clocks:
+    items:
+      - description: Board XO source
+      - description: Sleep clock source
+
+  power-domains:
+    items:
+      - description: CX power domain
+
+required:
+  - compatible
+  - clocks
+  - power-domains
+  - '#power-domain-cells'
+
+allOf:
+  - $ref: qcom,gcc.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,rpmh.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+    clock-controller@8a00000 {
+      compatible = "qcom,seca-segcc";
+      reg = <0x08a00000 0xf4200>;
+      clocks = <&rpmhcc RPMH_CXO_CLK>,
+               <&sleep_clk>;
+      power-domains = <&rpmhpd RPMHPD_CX>;
+      #clock-cells = <1>;
+      #reset-cells = <1>;
+      #power-domain-cells = <1>;
+    };
+
+...
diff --git a/include/dt-bindings/clock/qcom,seca-segcc.h b/include/dt-bindings/clock/qcom,seca-segcc.h
new file mode 100644
index 0000000000000..fd796dfb23363
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,seca-segcc.h
@@ -0,0 +1,68 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_SE_GCC_SECA_H
+#define _DT_BINDINGS_CLK_QCOM_SE_GCC_SECA_H
+
+/* SE_GCC clocks */
+#define SE_GCC_EEE_EMAC0_CLK					0
+#define SE_GCC_EEE_EMAC0_CLK_SRC				1
+#define SE_GCC_EEE_EMAC1_CLK					2
+#define SE_GCC_EEE_EMAC1_CLK_SRC				3
+#define SE_GCC_EMAC0_AXI_CLK					4
+#define SE_GCC_EMAC0_CC_SGMIIPHY_RX_CLK				5
+#define SE_GCC_EMAC0_CC_SGMIIPHY_TX_CLK				6
+#define SE_GCC_EMAC0_PHY_AUX_CLK				7
+#define SE_GCC_EMAC0_PHY_AUX_CLK_SRC				8
+#define SE_GCC_EMAC0_PTP_CLK					9
+#define SE_GCC_EMAC0_PTP_CLK_SRC				10
+#define SE_GCC_EMAC0_RGMII_CLK					11
+#define SE_GCC_EMAC0_RGMII_CLK_SRC				12
+#define SE_GCC_EMAC0_RPCS_RX_CLK				13
+#define SE_GCC_EMAC0_RPCS_TX_CLK				14
+#define SE_GCC_EMAC0_XGXS_RX_CLK				15
+#define SE_GCC_EMAC0_XGXS_TX_CLK				16
+#define SE_GCC_EMAC1_AXI_CLK					17
+#define SE_GCC_EMAC1_CC_SGMIIPHY_RX_CLK				18
+#define SE_GCC_EMAC1_CC_SGMIIPHY_TX_CLK				19
+#define SE_GCC_EMAC1_PHY_AUX_CLK				20
+#define SE_GCC_EMAC1_PHY_AUX_CLK_SRC				21
+#define SE_GCC_EMAC1_PTP_CLK					22
+#define SE_GCC_EMAC1_PTP_CLK_SRC				23
+#define SE_GCC_EMAC1_RGMII_CLK					24
+#define SE_GCC_EMAC1_RGMII_CLK_SRC				25
+#define SE_GCC_EMAC1_RPCS_RX_CLK				26
+#define SE_GCC_EMAC1_RPCS_TX_CLK				27
+#define SE_GCC_EMAC1_XGXS_RX_CLK				28
+#define SE_GCC_EMAC1_XGXS_TX_CLK				29
+#define SE_GCC_FRQ_MEASURE_REF_CLK				30
+#define SE_GCC_GP1_CLK						31
+#define SE_GCC_GP1_CLK_SRC					32
+#define SE_GCC_GP2_CLK						33
+#define SE_GCC_GP2_CLK_SRC					34
+#define SE_GCC_GPLL0						35
+#define SE_GCC_GPLL0_OUT_EVEN					36
+#define SE_GCC_GPLL2						37
+#define SE_GCC_GPLL4						38
+#define SE_GCC_GPLL5						39
+#define SE_GCC_MMU_2_TCU_VOTE_CLK				40
+#define SE_GCC_EMAC0_CNOC_APB_CLK				41
+#define SE_GCC_EMAC1_CNOC_APB_CLK				42
+#define SE_GCC_GPLL1						43
+#define SE_GCC_TSCSS_AHB_CLK					44
+#define SE_GCC_TSCSS_CLK_SRC					45
+#define SE_GCC_TSCSS_CNTR_CLK					46
+#define SE_GCC_TSCSS_ETU_CLK					47
+
+/* SE_GCC power domains */
+#define SE_GCC_EMAC0_GDSC					0
+#define SE_GCC_EMAC1_GDSC					1
+
+/* SE_GCC resets */
+#define SE_GCC_EMAC0_BCR					0
+#define SE_GCC_EMAC1_BCR					1
+#define SE_GCC_TSCSS_BCR					2
+
+#endif

-- 
2.47.3

