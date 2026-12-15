Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347907;
	b=jLNAI6tvCAoPaQApy3x3uxcpi3zGcvHEw7gs0m5Kj26RwZbF7FHz0/lpSq5gKcBFaVvq
	 j6QTuS+k7Z9bLX2D4sz2v/oW2Fi4t4w1pjtliLG6rxez3a07bgL87f4UP7pPFmrNKsCf1
	 TI6MXlya9bdQw9TibkRi9/xhS8XgVgMpgaLhvZE+fyhdS1VYYN/M1eQffT6F5CNZsAttI
	 ds3xQVxtLBut8WTv9TNVaxU4ibQtGcMnw438++owt4zgf27i1l3GspSirYSUZssBi+jUs
	 0MB9eIy3WbOWfjCS5AoIHYyXsXHf6tsG6xDNxlwC5UFmjOM9orc55susr1hV14cyntQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
	b=ma8emvNzNnvf7IHGJN1nvfmmKcElvIZAjfrglXrKQmcjF0OqZtOjDwNHzJSQGjYPaaF5
	 Ksyryt/rWgDabTFM9nGlAMW/nqSEh9hTN84Q/s5/ZGKLfkjr+Bqjw/W5imXDzkfDgk3ok
	 bhh43yFbFeHUm/HTvpAPzqyNpRs+YVVFJ10GyCelw0P2R7VmcCW319PyJulhyccGD03FU
	 IF9juXqRiS/l1DluxuQATdBk06uxrUPUeJoJPc4nH1rCG28lpQRkMbejymzcvCfosSdMC
	 aL3C/oGhID5riBPbuIaGw0NH3AddmE7KzgmgxwsUFA4sz2QJ4fcB8swiF3CkTE3WbAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pC2L6zo6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnssbpcR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3EB606A699
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3EB606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pC2L6zo6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnssbpcR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFF6Dxe175528
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:18:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bRH0L+3oLOaqHTlv/kKkpi
	Q7tJ828FQmaEShp/5IwxA=; b=pC2L6zo6mBllckQAUmYpVxsQ0xBM/kL4ci9ZI1
	A4GCQHNuG9uYdar5tjNC1+KN9S+rAI0Qp7U/kKfnHKWcpO1r3egNDwfBoxnUMwWw
	bk6tkhfrXlih53vyFIiNG9sVOGt6GdPfMeIeBcZ7dt/PJoqE4Fbn36/AskVKe8hJ
	2pjLjJGlpLQOl81fK7zv7MO734qOY+3Ckp3IrZvvabR4+1x8si8LvnbY/UtxGBhD
	sl2EZtb6YpJCIoZSJl5cryJFKiQFn2FTVhI3dIT7QZ16Ub8EAStmqPenggC5dcKX
	GtOczR1pt8ZJXw7/pBN+eEpmrs8165ncZdA0/wKFMyJuC6ow==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8r218-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:18:25 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990835cec5aso389183241.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347905; x=1797952705; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
        b=KnssbpcRtjia2vjwzVxSS9jKWzi8liy2e6tz8LJBvt+sXImevdediINVImv17+m4Qk
         M5+JuJkD/dejMWSvTVvaLUnM4tQTNQktPCxv1TvdEFwo+e+CpnGntmp09Aawp3ffvB0e
         fCOmGeqncmEUa8iZkyGPHV0OM0F7wjJeRUAex8suBQFdLDB8fooQIX9ujncfaPK63FFA
         y5BVFpPTXqpjuJy9PV3UxvSpCCtV8VlcmtM2wAOD7b3/IR7VOoy7fAD7EroSTqkcPIF4
         g0Zcx6fov1nU3mA01nUYW671RHihN96dpceUROuyw8dEOjUN7mK0VxQVVeQO12qUGI75
         MHEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347905; x=1797952705;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
        b=z/9ify2gFgPtzsVIB/VzNpNzNBSlA9R3fFcqJu4es5Xr2J6eR7fedFvZzAyiFmpaod
         5p752x57giBp73Bx6Ep2LcMSsJQMQrWqjneMEya2E8hz9wWP19MepUUdd6XKwuiuleu9
         WXrxk/pz6lfJnl+yY+fr0NZlqi+W6w/76B6en+tVLUwpYypuhrEZErU2A4NtHuplqXk1
         chZ3gSfZl8htTzgjAjI5/2oc/XQK2PH2BOhjnNdtnH1LRiw0XeIFjoMCWecYQO4e/fGU
         0+lXMyTT0zv8Rj8nB+kLuwVL8w7G5khotC6kVz4CahEo7W0KlDNFc2+QkrfhPJ+yunCZ
         ym5g==
X-Forwarded-Encrypted: i=1; AL+hErGZc9AnuWUdLKRAGEJ35cBmz+ef3PTOxqvjlVt3xTat6ge1ArpcpovEiWHMa5l0xHIhftfevyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMK0WmoLRRapAr/Kijpqqth3ywsLhMyjU+qa9RmTXr84SH+OPG
	DiOuT/hy4OGcFNeIwj2TRnkrqcj8o1cjHsNgJ49G7ceh2d9B7w9SOLR1a3oPS+QsxENbUNZpkOL
	kKuRMtgaVVMiDHwoxSr6xsQH/njXuXQ9k99j7DZB2CZuWC+5IhQZQCyMO+Cw=
X-Gm-Gg: AZFdTZdNjBOXd1CN6Dp7ZP6rLeGKq6BRdcSwWS91+1T96Hl0pwvt9ApcJxwkDqTlmdE
	cRoLZ71IZt+ijjlUOpa7ybNGcuF3cKEXddjB+hWP4XIZ59rt/hUcc6dYVReHSnvWOJVC2e5DGLm
	vIdnuONyLbL1RWkXsUvmSczJnq1BPDx/u9pQ3Zzu4J/uSPuyeRTuFfCUAoRNNZdifUOmFdWvrP7
	Wgb2gYUhVld5SP1moV1nx08XnNs9ZrUoHdmYsaEa8JR9vIQASj4/u+A+Uedqqlz+CnoRKuQ1TN0
	1TAu7Yi7/ODeArr6QRTvU37CRVwxYn8ZJF3chZLCVjB71faO9lLWq5lXDqQveuA1gfKbL30Ph/T
	GjJBmnMmU8VnraZboKxY1kq7gRwuKzThwoFEScSeAmRcupELQu/v6DV36Z0sYTvLDqiTqSLSu0l
	dnk2zSL49u0QssytW1ZWK1uC3QsvhibtpkuT4e2yE2kMYjSFhDTT6+zzw9IzK0W7fLVc4ZFV/zd
	w==
X-Received: by 2002:a05:6122:680d:20b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1a140c3fbmr524516e0c.6.1797347905095;
        Tue, 15 Dec 2026 07:18:25 -0800 (PST)
X-Received: by 2002:a05:6122:680d:20b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1a140c3fbmr524501e0c.6.1797347904664;
        Tue, 15 Dec 2026 07:18:24 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm4232707f8f.2.2026.12.15.07.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:18:23 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/4] clk: qcom: add the Main and South-East Global Clock
 controllers for Seca
Date: Tue, 15 Dec 2026 16:18:18 +0100
Message-Id: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADpaIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3eLU5ETd9ORkIANEpqSmpRpYmBkaW5ilKQE1FRSlpmVWgA2Mjq2
 tBQCwx2flYAAAAA==
X-Change-ID: 20261215-seca-gcc-segcc-defe0861386f
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1494;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=up9XBwQ4Ukkb0efqtM17Qqr+9mMpVrBfNQBmvIExXWQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVo+ucVtL9qq5vJ1WNHxs6xd6O4UkabBrYu7M
 8q2awScCTWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFaPgAKCRAFnS7L/zaE
 w5NlD/wJ4Jzn9CT6VVXCYUxrDQmeH5yjH/v+nBf/sgF1J9DSj/8QGHouwz7QJU9pcH2Ak8Y0N9r
 /M6sJ5UB6GXgYTjWmdKR1VfGa005wvTgYd63ePXAB4KjHS7xJACIyy7U6jhG987xTETb9AxekKz
 xkv6VlQzIGaVLwGnw0FJ8QYm4DPR3oSi9wAgXpIUbRhDYy8ygC1wj7J5xK9VxDf9sXlFz3icX+f
 lvqgRr6zBxa/3G7cTR2COd+kV7JYbHbFN3nguuveXfaQrXisCIx8mV7EuiIMjo7qLd4odkKqCaI
 C24uNH71fnLMIVBR+Xc8sIq/9lD9WzIyrPYDQPuPO8eytmbo/az7vd4Z+vK3zNHv5OOGRAr2iQN
 GU1gkW58RTxB9HUFGYuSI3zoKDisBELQC7Mib2kM+3S7/tIIYRMiLVi5TjEEXV3TbnaPzINjQgU
 sQqOZT7chwmnTmRdYdWXvGRBYdr4jLG/n8QKqTEqKLS9PQGzC7on+lIOdFG0qKPd/pY3Jl1Ys8C
 LiMsqygAUI2s9JFfQcPU85P1F4O4B9jSWbRk7bVJU9cPIAbZjbJV3J4HW+BUgBF+CNc1oL3e0F4
 w62YRqe2K15j8rZA/8Dppl8grbbZzgroisSukABDTkr1cLdn4w3uycXht5AQ++JkWG4l+G/4Yd3
 GOfr6ui7SaVhHwg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b215a41 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=rCkIDCbRJlG8v-UPw7UA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: 7zjLDtqRlMH3wMtrTNIzpz5qf8uFjIWc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX7kebyPE8jviA
 2RAtJ3QD+5h+5p1AMQiHpceQLKTgEJHGwXy9bfxWjTY3h4CMAr0bvQ+XINv6bptZwXkN0MkuMC1
 M57/9ou9tbSTpfc16xBdR0qYeZ9VF/8=
X-Proofpoint-ORIG-GUID: 7zjLDtqRlMH3wMtrTNIzpz5qf8uFjIWc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+U5UdAyDLgu1
 9PabGohQiGtObdU4Nn+x1OE6M5nJ7deWkSRqTA0G+zXfVHlJbpfQAoWL9k/n30dKbVteYbuUZN/
 qT3rhdXZVFEDKmJsHlX/xUx0oXnrZpuPhwrtH6/jQAsZw91XS4mQwhzIJuLzaf5mVjte5NbQTqc
 iAiiyT2dwr7JzROikIZOn8ut5iZR8NF8NH9jZbVW+XNAy8Lu7SC4cqdZyw2eL3+8cCCcr0T4nFO
 K8fnCU/lp5HAu3tn7GQGF+pa6Nd+FpMZ0UI/l4BdN0ddLYigWhPlpBsVhWxlYhQwf/FFLoZx9Gk
 2QZ6SLXk+YH+LynvtmuBw3rTk4buy33OjS3i8I/lGxWF8Pn7rg+Z1F5BVmlvbUgluevlqcoJlzE
 m5Dn567CIi1Lzrf2mj8iuxwzXfUHme1xHoXGAne2w/6tSt4pszn6aXr7ifkVbNxN75woJRMJLy0
 m+qMNIkMP6BSCA4ojaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Add DT bindings and drivers for two more modules of the GCC on Qualcomm
Seca. These were not needed for basic boot-to-shell functionality but
will be used by later features.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (4):
      dt-bindings: clock: qcom: document the Seca main Global Clock Controller
      clk: qcom: add the main Global Clock Controller driver for Seca
      dt-bindings: clock: qcom: document the Seca South-East Global Clock Controller
      clk: qcom: add the South-East Global Clock Controller driver for Seca

 .../devicetree/bindings/clock/qcom,seca-gcc.yaml   |   58 +
 .../devicetree/bindings/clock/qcom,seca-segcc.yaml |   57 +
 drivers/clk/qcom/Kconfig                           |    2 +-
 drivers/clk/qcom/Makefile                          |    2 +-
 drivers/clk/qcom/gcc-seca.c                        | 1716 ++++++++++++++++++++
 drivers/clk/qcom/segcc-seca.c                      | 1005 ++++++++++++
 include/dt-bindings/clock/qcom,seca-gcc.h          |  138 ++
 include/dt-bindings/clock/qcom,seca-segcc.h        |   68 +
 8 files changed, 3044 insertions(+), 2 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-seca-gcc-segcc-defe0861386f

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

