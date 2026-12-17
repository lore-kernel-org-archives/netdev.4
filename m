Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522773;
	b=sLOLRp9e8JQoXxWbEGUUKJ9Wr1S0lB1fDEsilmV7arfQYF9HYRySlMIWuFPnu3Yo3NLZ
	 SnhKkRy/7MOzhn/GlALbmUSZYSXZhepid70vajF20aMR5R43JiR1hxK6zLvsKrSE8oPJT
	 dcp6kEJGxMV6BrG4EUsolfPkMqpM4kSpARufniwUVKNXSyJyY5tuchQep9zr5RcwpD+Tl
	 sMMMKJxI9tKZUzRyqhPymicd0ZE0t0YA5n4AlPePn6EdUmyNL1QxKA/k6Y2432AlVlx8l
	 oSSu+4jdc9SKQl9GFVPi3a7ieBEE8RDAOUJPdUU34nV/5RUePsLDetR5qyBmFuemuCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
	b=h1UP1PmT7OHSqYxIAUO4Wf7E9LlDaBF3aoFP7Uira9UiOIFJfDfs/BbPFDyBra0OXqJW
	 V8gmJddSszAK6ah2FDlZYsrSq3orCsXc3H65T69QPFdVRBAB66/PeRiNZL7PBvs8BtZcL
	 tbWFS7hxjTaFfY+r26sGb3OzEHZc20IgEOqOgR96O0bUMOfHMY2w+nwWKeN3XwMnPJOtT
	 48+jEicsxk4ZB/JeOorHnsqJSQg8/kEcPiK9ffF7XAHz9GhjhRvcnV79HqqMr2KezruWz
	 kfTMNhRbbovauKj9WeOc/wirhF8YxlojdDmJTfCLZxySFWxAFJl12atyOVgA2Kf5lsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWkvXgvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGEqLqpK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A91606A698
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A91606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWkvXgvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGEqLqpK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFceFr4027897
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:52:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=; b=XWkvXgvSEJyKi/IR
	06huEvPlr2RfoUBFlomGr3nto76d/+K42VDAqXVCDCaP153BbFA75RBawxftjWoF
	RYRVby4LA1eJwrKZ+HimBTjS8o2yFVw5jvJrSCf3AodvB9Hn+yNzvhN0+o8jK/1A
	iSu7quO3ZuzpZAtSyVs9n3NqCxKuFfhTvn/YgLfT+/KK78h4B944DZs5IHo4h9hQ
	EV/IfJpiN88YiDXnmPDsudBUjkhlDgaVUXSxq0E3NdTm4ypyqXls6GND7q8miaQT
	q0xnOp5OU9t6IBiCRHHPEQ5/ENinOYIiT59P6CZWyijFi1hVb4LYAezjwm/5uc+e
	1Cvd3w==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjvq2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:52:52 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f039529bc2so366110e0c.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 07:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522771; x=1798127571; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
        b=PGEqLqpKobfb8ksIC44iRTvMuUoqabNQo86EoGIWPQFqG6PGXgyYKFls0u3vq00IGQ
         sHbiS/qKSrdT1LgKFmGjhT68rt+9FMQoy5kY1ufolS5SglhvvY9sgsDrRUX3dXVgFC3A
         4hONJpnf8RNQX5UP6SOt/UrpfW7OJ3Y+RsYICTABnKBpw1AgtH6Y8zFw3NZUcZGFc8iy
         HTyctRsskiXmKnXeS+BV4kaibFOMnm83369Q9BHB7u9KMylfISpIHfpcjpga+mCkdHKf
         wphaR903v2VOZ3e9hj+atBrmFx2Odk22RlZeoPlHspjdCMSVGZJl0Tg5FyGRp2QSlmlX
         waQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522771; x=1798127571;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
        b=E1jjtUob93831zRdJ5kcHPj6n09qe4082NC97Em15+k8ejd5YdPLpqN4IuUCK9vm8R
         +1Gk3lq0Kutf+6fqce/TBdw2o9uOCR7/uGvrJTSiqdXeWd5w765NatYpv0S6EIbLAglI
         yV4KB1s6mA+vRDMS+8iCE+Fe3Z/+sJXVWJcRVcfDDfCUQSfeA5tnycs+ouZ7bUsAaZq5
         3UgoNEfzcz3XM+DFYvo7exeZid3cYzzbYAImZUMPp6NA9GN29TXAzF5ZFxRaQbhKonTP
         tRn13gMJCDMMxZUoK3IKkFjtW54VF/kRfGnB5ZX6YSDkyjWNxyNf3cMNAXsib9Ilq1cE
         36kw==
X-Forwarded-Encrypted: i=1; AL+hErF9i7H2fIDxDKQG8dmUxSbLkdq6UvAa82AIh+OIRtVtwNfz5XnrcwQv2B2gPeEkq7Ef5be6x/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJHpZ1iD+1czXRlWDTpV7uOQxjWHxxMUN90LxrAvrUWtkaCBzK
	37LonXWC4LLcywjLwf5nN+MUPggv+XBEP67cXULTJ3tHIF6AWxuqycsWvONqee7OOntAExfs+1E
	yhINO0vjgMUGbVc1HhexWRagSn+dBlQ5XT+afu/N0sUaMfigKQS3vVgjHl6Y=
X-Gm-Gg: AZFdTZdgo3UEwp735gK9MCeINRqdzgBVvkFHwvDYQD1gXJK9h3Gqyq3Jf6xn7zYkf1+
	M92vwWCJ4phyUqc3X+tDNC9dbpjraU6Pi0+OnR+aIU77i4EOHs/sy8gvkSNV0ke9Wlo658/viTh
	hcJPVxWmtOPOIJ3wiZZ7ovJJ4q9hMi/68Pa3znm+dpvrhqP+6aXOQ8NvlC8ntBeXwbKpeG4OnmW
	wUU0YqCyZxiH3gtCkJvuAIHdGzVmn1fChm2yYBBjLZVZNWi9pK0CoyIysL8eeSaYtNVGUS++P91
	5YxqGOWbb0Yltbcc3VcxtHsEoHA2znZV1g1Eq20/TgCeozq7bfHUx5QPcbTEGMGz6V5OWaMINEP
	e/Kt1apeqwk2VAVOYaKN33c6SZLDdpspG2bMv5n3YWtjC3HZkKgZGxAlr5uHKqiGxBJRf4EoKY6
	bIjwTbLIwOV03vGFiAYKfhpuhJIDElaLtpFBQsHVPXyHzLEsecMQc6pQSuGh0KfZ3tb0e9l0NON
	A==
X-Received: by 2002:a05:6123:a5:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1bfb7c4c1mr1118279e0c.22.1797522771508;
        Thu, 17 Dec 2026 07:52:51 -0800 (PST)
X-Received: by 2002:a05:6123:a5:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1bfb7c4c1mr1118250e0c.22.1797522770963;
        Thu, 17 Dec 2026 07:52:50 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:50 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:42 +0100
Subject: [PATCH v2 2/5] dt-bindings: clock: qcom,nord-gcc: document the
 Seca GCC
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
Message-Id: <20261217-seca-gcc-segcc-v2-2-09f0e80870ed@oss.qualcomm.com>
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1511;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZlCLci1zQMH9byqHIf9kFDw/oIh8HO6HHj7T9yk5JDg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLdIa8dwyzb5NokHjzM0cVuRSGZjz2G1d4S
 kgwpSLn11iJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 w1ASEACcxA4VB1kdDNYEkrVjWIlO9s+ZGiMoO7eJUXsnZ8IyBO8+jywezdcWLFC03crEvtnMFZ0
 xYWnt1e3nh0hIlOE5Ysub/XqReIZqTltLzzYwiqKzjyGlpjAoTDN2FuFXlnKes3bi/kwuC27VWO
 Fw3vLu963mphO5OKXKj5FiN0zGF6O1xFE0wJySUYWk2pzpibj/2usT4MfCWdF7sM5niavCydzL+
 z9dB+O3J9vKAPDKBZUQaxDtDfiZZLMe3zgNi1ZwaRZATb0j3x1t0C13GtKj9ybjNTEBzIDGqazX
 nJ6hSc2rx9Y8MwJF+X4ZkVwy8hs2VhCWvAaaRpqzLANRBv3xlwr/68TVPvu6W9pUEYHRzTOMja3
 GIhqwbReLYzoItbLtP6mARzr1VkZMaQ9AO7gJfxQtIuGu1A143IlUDYSRbMeHDjxaGxksRf+bfu
 91nzXHKw6X2p1x1HTojVxkB9wg0SFjcoyHskiCjHbpaneLYnj/9H0GOEuGr92QiQvGpq6O+YSrT
 L0icImhKT6GSkeHsQrG/E/HPv2kPwX+Q/mH09W7EqYFyoic6iYQL75KoPLYMZL2N9oqLxHuJhwH
 BmPQ9QON0droyKw3qnIws7EgqlzcZbcXxXPcaQiMC/rsrUbOoeqrptnz5E/C7wGkC8s2PdFsrwr
 AXFCPCRpsgIiQLg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: TXQnX9DZ6th22VvsbLlpXP0DSZFTamvY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfXyqVC58bDoEBA
 F1ZX9Y2IuydfLVrAKF9+UzBOkCmw+b9DOM9B34x1YSz4ZmD4JfsIX/jZqIJ16IBXB3FoMSBCD+v
 l4QmP6gtdMMhgYMNx4FEls5UWAXB729jBD8lgUl0bAdFTKWV2rgzxSHiAb2k5zxRH3cwRS33h73
 HlpkX1k4FDnOqg4QT90dAGxlmrQMQsiahrvkReXW7NV/D75rm/1nLgmKRowF3FOuxxx/cT70t41
 EQ6Icctc0RwBgW3JbCWwMMRtZHd0HChhpKeIonRaSuuDO4dqXx2YURxJpeXgEHRvQkrfp+TAm5B
 WDgm3iSY+xf/JzXkUP8jaWfdbSKpS+kaVToDou+gfChi2TVdczpP9cpIUuWnIESlaThciGrdkHu
 a7TpabtSLvFZ1Y4X0ShfsH5Z+t+6r1WRqB4+8qyThyhdVtJguZqkylbgKkj1yx+DQYfMO8gAQHH
 e3JCHftu/8pAh91NBSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX/6TDJNcQR045
 LXTptDIyB4EDRvZzKVB+u/+7oPoLErjm5TM4PKTYQwluwVFgwwn251NaJijHwI9IuSFUseptA8t
 LZ9SSHmiIhbmeoXHdZLPNci3Hpvd7Zs=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b240554 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=kPAh0rT2hG1j-evoSlcA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: TXQnX9DZ6th22VvsbLlpXP0DSZFTamvY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170063

The main Global Clock Controller on the Qualcomm Seca SoC is the same as
the one on Nord, except that it lacks the QUPv3 wrapper 3 clocks. Document
it in the Nord binding, the clock inputs are the same.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
index 148bfd6c75a75..1f6b3fd18517d 100644
--- a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
@@ -4,20 +4,23 @@
 $id: http://devicetree.org/schemas/clock/qcom,nord-gcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm Global Clock & Reset Controller on Nord SoC
+title: Qualcomm Global Clock & Reset Controller on Nord and Seca SoCs
 
 maintainers:
   - Taniya Das <taniya.das@oss.qualcomm.com>
+  - Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
 
 description: |
   Qualcomm global clock control module provides the clocks, resets and power
-  domains on Nord SoC.
+  domains on Nord and Seca SoCs.
 
   See also: include/dt-bindings/clock/qcom,nord-gcc.h
 
 properties:
   compatible:
-    const: qcom,nord-gcc
+    enum:
+      - qcom,nord-gcc
+      - qcom,seca-gcc
 
   clocks:
     items:

-- 
2.47.3

