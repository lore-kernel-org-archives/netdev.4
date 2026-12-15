Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347909;
	b=JjO2qoaKGiYMAnVfAMjQAj5OTdrZ4LYBw2d0pGaJxoEdkDqW1f5103tFe+pNwSstQXA9
	 YutnSBCPUMZ3zoIOgQTJlmgJwXc5j9Cz846QMLUbUKQkTTTO3MquG9jsQ4dwBY4WmGxvf
	 dXC5/pUHphhmFPDm5SHoJ9sHbMse2LoYxd/An7HZ1c5eH4QTStIW1BJwczwvP5SmG0wZP
	 xagi+UvHgVHKK3XoIGA5arcLl3JdY9PmwA5nkQpzHDKmOTuUAtTODenl482N6NW4E1SG7
	 FvkV/J+LMBfDdqqlk4AQQhHw6fM7J1BdyAz5U5XMArer7ImKdnrhcKkrLmfElcg6d4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MskX9X0hWS/6Zb/bNM+42J2rCwqyYzG4MMf+uRIGOXs=;
	b=qOPFMtgaaemelx2NU7McggCFXmiEhF+z1elTaaSOLfB5FdspsjOudDb3xDdLVjShw/xy
	 njfb4PD7ARgBHfB0HhrPZjXH3wpvoTs9Z3n/jNhtcMd5XdVb0+ESctw0BKr38USXCjBF7
	 imAKAqkukQ3lVXby5L4P/Jwxfs9OfLI+dNVPqi7OP1f8heGElp7Y/fGRDKmehLvqCFsH3
	 D96sng1kKlNUK9wlZEkhFduHKmB/Y9Z8svfhBBSbdcAP0/SeUVQbtAdnuvFZVZHvcq3X5
	 HL4HRLYN13CIgISA2CXUx1ntVCYlFRB4zkW6ZpYjZaLzxKfbmVZReSaHKgtHPk5Mo9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovBBZ5hf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ixb1l1ak;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9E360A2616
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F9E360A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovBBZ5hf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ixb1l1ak
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1rOh469313
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MskX9X0hWS/6Zb/bNM+42J2rCwqyYzG4MMf+uRIGOXs=; b=ovBBZ5hfdNgI0w+w
	LU8WpxvgPA1e7EhUTJ4d9QPSvieLP+7CdQtq/l3chtaGDfZvLhhO1oZXt2/k8VFo
	7OwRdl3EnW5FVo8qyTsvqiIY0ibX7GwBf9mMDPyzZzeV/lGYXcE5dhAulG2l6GoW
	jG+bCDZyhdnfBHfpKz8BnxmeFu0u5Hk3vfBZGFAyyntAf38LOA/ZWFnv3zIpJalf
	DK3bdLAmTaL8r6enlVMPEl9wS9pobCpsZDBun9J60yKAbzJrwcF57mhrBjk9U535
	iSQwbgm1W4qWr3MvRhrJR8Iez/Q/JJVjkBJUU6XQ7G0IRpNsqIZsEUOAW1ceatle
	lpeOkA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt2fb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:18:27 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0245a9009so688753e0c.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347907; x=1797952707; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MskX9X0hWS/6Zb/bNM+42J2rCwqyYzG4MMf+uRIGOXs=;
        b=Ixb1l1akRpvtXvwmkKRJHCPHFYmbf3mYTsicr9epM273qQJBT1uMBDtJPSmYvyZpTS
         a3Z79UtCv3dLXic0hcSWDzFn+mRrWbbnOuBWesP+6kFTNqV69rMIH2iZWZLhjquGkrQa
         cFxYVS5SujvNx2sL8Zx6gvXGa233N9+L3yx5bKSACPRNH6ERMFqlmsgjoRlbjSR0/Jgl
         qlFjYsKub94TRhtmWxxH5ixRS+NVPCeFUXbUNC6U+3g6GQIST3KR2pFx/1oQgj/5q8ZO
         bkZ5H1OjPBnylkCKCf7fos3SRrLMkpoh7cSSUqLAOfgePj5Rt6nh39IJs4q8Y1LrNakE
         NU3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347907; x=1797952707;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MskX9X0hWS/6Zb/bNM+42J2rCwqyYzG4MMf+uRIGOXs=;
        b=p0qKX94jkWrlqURlR31V3dXD0EpmBBS0Y5mZxTvSk9LgDXbLJVG2z+Rw1NfK8qlraK
         9E4BrRr6cz8Ci85D2nI8Efd455jeyO5oof5Wv1o5WE17juBK8y9hnK8J6GkHrSxKvzmC
         nsN7ylvrmqO+ldWaX9AF16I4GmD38G48UDc7RSTBzKBJHj2ZrBDyeXhq23LZEf0tmS47
         joH9FjqOW/8OAot8hc4WYnnwjDjVxqlzZvaX07QvA+4t+rk62/d9O2fekEFYCQPRrFXq
         loVz6mD4XjsXCFDJLfvvLijogNE/GaRZ3WyUdHuCiDLgZT6Il+2Q150EoPxdCY4HAFfG
         qAwg==
X-Forwarded-Encrypted: i=1; AL+hErGE0ZU3RosWO/k3+QvBE1bg6D58BFBZUlcVgHHu8+/blkButGBWUcZTOMzWL6NKIudvksaf5mI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTY8TYVb9gUHu/sHaLREeFkADbzhbreWhxPgG8PFzCKOAE7hQg
	dAd+p4YhkCdG70w93xdB/WhOxfU/bf0qtWa58XQ2/r6pvWQ5/db8yfdOUVFWGFLp9VwTXuo1Ine
	/EyYPJROZ70EgvjoDt0joUzmr1T/PP49H/Vq+lSkaK+x1P7ZTWcubV9h1P34=
X-Gm-Gg: AZFdTZfnH0nbml+kebSvdbAfhV2a3y4Im4EIMnoukOUhUK/sAWcBLbL6RpXEIz4uZ1g
	6q+38q+ZR7/QiWX4XiMvDXK+SscDFr5BsKy7T6ojrwf2+Q2hgZdFlEOCt553xstgnBx51WZARuj
	GPrXpAgpIunGFNBMl+a1YjEewCG5qAYRAJxpmuB8MJxH6tsuISXOVEDw2zCIvrEi2RsD/FvepZ+
	nCPxFlc9Wb+PiNjhU6X69s3rug9Z/nssYTTQlpVQYW8OD5ziEbE1Cs7f/CgQMLvFnQuB3tm6Ylp
	L7e9j94hePvu1cy52vVJ9kKPkwRCE2fDjnV/ILF5FspjY3ryBdYDQ+EEbMdpygbEcZvsunzW1ol
	hOVno0yROdKiVaI/B3WFG7nR10+qCWluQe6H/rvlx9ekxFK4pCjxbsK1DQerva9vX1oV9ZsyHbT
	jY/NZm3Gygdi9G1Zs8VES0U9PejBEBad8NaiIC1vkerY8eL89hB+yoEAPJwCx61ukVD+WH/KqkJ
	g==
X-Received: by 2002:a05:6122:2093:b0:5f0:3f0a:7862 with SMTP id 71dfb90a1353d-5f1800a87d7mr5444225e0c.2.1797347906962;
        Tue, 15 Dec 2026 07:18:26 -0800 (PST)
X-Received: by 2002:a05:6122:2093:b0:5f0:3f0a:7862 with SMTP id 71dfb90a1353d-5f1800a87d7mr5444176e0c.2.1797347906500;
        Tue, 15 Dec 2026 07:18:26 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm4232707f8f.2.2026.12.15.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:18:25 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:19 +0100
Subject: [PATCH 1/4] dt-bindings: clock: qcom: document the Seca main
 Global Clock Controller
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
Message-Id: <20261215-seca-gcc-segcc-v1-1-005852d6ae90@oss.qualcomm.com>
References: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
In-Reply-To: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7856;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=KzPWmQrHOYoqlOQv5PqUuJ673d4I1JJcup4LRqblyYs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVo+gzvd/gCnvc7M8ZnY2kbwBTcMB0C6BcOJ2
 6Id8JxemuaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFaPgAKCRAFnS7L/zaE
 w/IaD/0WSguUCOD50zg1Khlb/XD4EpARBVxCqmM1GjwHCmGkJ6cRQwpGrifCtlpaduta682am/8
 hkLoYJnlbuPI7Gpx1rCeLqDTvnVIqL1sQR6LjekGgjlZ+clZIHdrtJcBPYN51vi4YcjSPVKPWVX
 hrE8AFGu9o0C7Rctw5zn0lMfq0hkIyChLcXwBcvMDDBHljeRnEZ5vFskBbopC7LiZSxfSMYI9vy
 vCbQMwGdvVtdT/bmb+lZF3J0n9fzfTN2dY9CrzAAzhjNQyovd6mt6EpqkebXEv8D96B01jWkWw+
 2mL20hGloSqlldPy4tKWFRm5uw1ii02193h4muin01ww8S9ToyZasOyLdxXh/gp3aTEPTgU208Q
 AW0TzQhvPAQt0XuRw+XFx1LGUPDRU62ANmqB54GPqpLfUQ96It5gR8EGTJst20rVcKtBBpDqNT3
 LE8K7rTiemeDed1hsHfbg/8xAF1mPqguOIX0BzJOv1rCsJ1+u2ivKed9zsZTYqWyvI3r2oIieDl
 19ywjak5oDh7T/qeBMNlNOioUXELy3gc04XXKzuKCKU9DDnNDtGO9tOQWrA7/Derls5RiFlmCun
 DzR6k7G93z5kZJY5/8VZPIJGfYMRkf3XEIvAwLuhvkVyZKERqpZCN8B1y6FqWZczGMyGlTRSfmJ
 MH7cV4UwzkTPe6g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: tfM3Sdr0oDCyIqfbOvyecRskeE4gfn2C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwZKzqxUq7PY4
 MyaSi06pWejV0J0+f7YL9EuWjVDOJ37F4R/TTXQnvuJ28lLFVJ8Ve1ByWF/qXt96911K3CV3Obg
 iyFoHSZasZm25D+YGjW4RGtUberpGww=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215a43 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=ZPjxyrdb44rmNstzBX4A:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX0PnU7TMiSTph
 owWA0YBW1g7qeVCanYhAol2Vsh2CN11j2B4d9zDp+FQryqCkfNXswcLj2tA5ZggRJCC5tmbFUUX
 Ew2gQEogj1ID9o1mBgWqBhfg1CbLQhuSVmaXd85zAnKUdGB2GPZm3VXJ00C0UH4LcHO2wDeVr1c
 QN/Ths93JDvk2lRDA4oZPJwQttLKMV8Fjb1qoF9mk5wgQFj3RBt0EQTE9Nb5VLHaxvMsirEbn3w
 XKXans63saFL/AsKRebUfhK2Cg1KoS/7+kdAdk4MVB4G5B3NmyUAConivxfPnPhXcv1dRrK126j
 H9oads6gFtSlfmDqLgL0IA18RUEws6bSwzCGFc2ZvMO2uWJdnGrdKuEvqK20c4U+UFiQM3PndY0
 bcWBzY9ia+H5mel46gk86nlKLaM/lfvmHYvzJ+vtAE0oYcSCmUzc6aDjnGhvvIyzgodYF6dFzMj
 rTZ6gDJIJRBErBtSvOQ==
X-Proofpoint-ORIG-GUID: tfM3Sdr0oDCyIqfbOvyecRskeE4gfn2C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

The main Global Clock Controller (GCC) on Qualcomm Seca provides the
PCIe clocks, power domains and resets. It is similar to the one on Nord,
but it lacks the QUPv3 wrapper 3, which lives in the North-West module
on Seca. Describe it in DT bindings.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,seca-gcc.yaml   |  58 +++++++++
 include/dt-bindings/clock/qcom,seca-gcc.h          | 138 +++++++++++++++++++++
 2 files changed, 196 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-gcc.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..fb547605e64febe532ed4d722b755a80dfe849d0
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-gcc.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,seca-gcc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Global Clock & Reset Controller on Qualcomm Seca SoC
+
+maintainers:
+  - Bartosz Golaszewski <brgl@kernel.org>
+
+description: |
+  Qualcomm Global Clock Control module provides the clocks, resets and power
+  domains on Seca SoC.
+
+  See also: include/dt-bindings/clock/qcom,seca-gcc.h
+
+properties:
+  compatible:
+    const: qcom,seca-gcc
+
+  clocks:
+    items:
+      - description: Board XO source
+      - description: Sleep clock source
+      - description: PCIe A Pipe clock source
+      - description: PCIe B Pipe clock source
+      - description: PCIe C Pipe clock source
+      - description: PCIe D Pipe clock source
+
+required:
+  - compatible
+  - clocks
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
+    clock-controller@100000 {
+      compatible = "qcom,seca-gcc";
+      reg = <0x00100000 0x1f4200>;
+      clocks = <&rpmhcc RPMH_CXO_CLK>,
+               <&sleep_clk>,
+               <&pcie_a_pipe_clk>,
+               <&pcie_b_pipe_clk>,
+               <&pcie_c_pipe_clk>,
+               <&pcie_d_pipe_clk>;
+      #clock-cells = <1>;
+      #reset-cells = <1>;
+      #power-domain-cells = <1>;
+    };
+
+...
diff --git a/include/dt-bindings/clock/qcom,seca-gcc.h b/include/dt-bindings/clock/qcom,seca-gcc.h
new file mode 100644
index 0000000000000000000000000000000000000000..f963c6e66e0ff9c581bf9c78ce01451420f2a974
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,seca-gcc.h
@@ -0,0 +1,138 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_GCC_SECA_H
+#define _DT_BINDINGS_CLK_QCOM_GCC_SECA_H
+
+/* GCC clocks */
+#define GCC_BOOT_ROM_AHB_CLK					0
+#define GCC_GP1_CLK						1
+#define GCC_GP1_CLK_SRC						2
+#define GCC_GP2_CLK						3
+#define GCC_GP2_CLK_SRC						4
+#define GCC_GPLL0						5
+#define GCC_GPLL0_OUT_EVEN					6
+#define GCC_MMU_0_TCU_VOTE_CLK					7
+#define GCC_PCIE_A_AUX_CLK					8
+#define GCC_PCIE_A_AUX_CLK_SRC					9
+#define GCC_PCIE_A_CFG_AHB_CLK					10
+#define GCC_PCIE_A_DTI_QTC_CLK					11
+#define GCC_PCIE_A_MSTR_AXI_CLK					12
+#define GCC_PCIE_A_PHY_AUX_CLK					13
+#define GCC_PCIE_A_PHY_AUX_CLK_SRC				14
+#define GCC_PCIE_A_PHY_RCHNG_CLK				15
+#define GCC_PCIE_A_PHY_RCHNG_CLK_SRC				16
+#define GCC_PCIE_A_PIPE_CLK					17
+#define GCC_PCIE_A_PIPE_CLK_SRC					18
+#define GCC_PCIE_A_SLV_AXI_CLK					19
+#define GCC_PCIE_A_SLV_Q2A_AXI_CLK				20
+#define GCC_PCIE_B_AUX_CLK					21
+#define GCC_PCIE_B_AUX_CLK_SRC					22
+#define GCC_PCIE_B_CFG_AHB_CLK					23
+#define GCC_PCIE_B_DTI_QTC_CLK					24
+#define GCC_PCIE_B_MSTR_AXI_CLK					25
+#define GCC_PCIE_B_PHY_AUX_CLK					26
+#define GCC_PCIE_B_PHY_AUX_CLK_SRC				27
+#define GCC_PCIE_B_PHY_RCHNG_CLK				28
+#define GCC_PCIE_B_PHY_RCHNG_CLK_SRC				29
+#define GCC_PCIE_B_PIPE_CLK					30
+#define GCC_PCIE_B_PIPE_CLK_SRC					31
+#define GCC_PCIE_B_SLV_AXI_CLK					32
+#define GCC_PCIE_B_SLV_Q2A_AXI_CLK				33
+#define GCC_PCIE_C_AUX_CLK					34
+#define GCC_PCIE_C_AUX_CLK_SRC					35
+#define GCC_PCIE_C_CFG_AHB_CLK					36
+#define GCC_PCIE_C_DTI_QTC_CLK					37
+#define GCC_PCIE_C_MSTR_AXI_CLK					38
+#define GCC_PCIE_C_PHY_AUX_CLK					39
+#define GCC_PCIE_C_PHY_AUX_CLK_SRC				40
+#define GCC_PCIE_C_PHY_RCHNG_CLK				41
+#define GCC_PCIE_C_PHY_RCHNG_CLK_SRC				42
+#define GCC_PCIE_C_PIPE_CLK					43
+#define GCC_PCIE_C_PIPE_CLK_SRC					44
+#define GCC_PCIE_C_SLV_AXI_CLK					45
+#define GCC_PCIE_C_SLV_Q2A_AXI_CLK				46
+#define GCC_PCIE_D_AUX_CLK					47
+#define GCC_PCIE_D_AUX_CLK_SRC					48
+#define GCC_PCIE_D_CFG_AHB_CLK					49
+#define GCC_PCIE_D_DTI_QTC_CLK					50
+#define GCC_PCIE_D_MSTR_AXI_CLK					51
+#define GCC_PCIE_D_PHY_AUX_CLK					52
+#define GCC_PCIE_D_PHY_AUX_CLK_SRC				53
+#define GCC_PCIE_D_PHY_RCHNG_CLK				54
+#define GCC_PCIE_D_PHY_RCHNG_CLK_SRC				55
+#define GCC_PCIE_D_PIPE_CLK					56
+#define GCC_PCIE_D_PIPE_CLK_SRC					57
+#define GCC_PCIE_D_SLV_AXI_CLK					58
+#define GCC_PCIE_D_SLV_Q2A_AXI_CLK				59
+#define GCC_PCIE_LINK_AHB_CLK					60
+#define GCC_PCIE_LINK_XO_CLK					61
+#define GCC_PCIE_NOC_ASYNC_BRIDGE_CLK				62
+#define GCC_PCIE_NOC_CNOC_SF_QX_CLK				63
+#define GCC_PCIE_NOC_M_CFG_CLK					64
+#define GCC_PCIE_NOC_M_PDB_CLK					65
+#define GCC_PCIE_NOC_MSTR_AXI_CLK				66
+#define GCC_PCIE_NOC_PWRCTL_CLK					67
+#define GCC_PCIE_NOC_QOSGEN_EXTREF_CLK				68
+#define GCC_PCIE_NOC_REFGEN_CLK					69
+#define GCC_PCIE_NOC_REFGEN_CLK_SRC				70
+#define GCC_PCIE_NOC_S_CFG_CLK					71
+#define GCC_PCIE_NOC_S_PDB_CLK					72
+#define GCC_PCIE_NOC_SAFETY_CLK					73
+#define GCC_PCIE_NOC_SAFETY_CLK_SRC				74
+#define GCC_PCIE_NOC_SLAVE_AXI_CLK				75
+#define GCC_PCIE_NOC_TSCTR_CLK					76
+#define GCC_PCIE_NOC_XO_CLK					77
+#define GCC_PDM2_CLK						78
+#define GCC_PDM2_CLK_SRC					79
+#define GCC_PDM_AHB_CLK						80
+#define GCC_PDM_XO4_CLK						81
+#define GCC_SMMU_PCIE_QTC_VOTE_CLK				82
+
+/* GCC power domains */
+#define GCC_PCIE_A_GDSC						0
+#define GCC_PCIE_A_PHY_GDSC					1
+#define GCC_PCIE_B_GDSC						2
+#define GCC_PCIE_B_PHY_GDSC					3
+#define GCC_PCIE_C_GDSC						4
+#define GCC_PCIE_C_PHY_GDSC					5
+#define GCC_PCIE_D_GDSC						6
+#define GCC_PCIE_D_PHY_GDSC					7
+#define GCC_PCIE_NOC_GDSC					8
+
+/* GCC resets */
+#define GCC_PCIE_A_BCR						0
+#define GCC_PCIE_A_LINK_DOWN_BCR				1
+#define GCC_PCIE_A_NOCSR_COM_PHY_BCR				2
+#define GCC_PCIE_A_PHY_BCR					3
+#define GCC_PCIE_A_PHY_CFG_AHB_BCR				4
+#define GCC_PCIE_A_PHY_COM_BCR					5
+#define GCC_PCIE_A_PHY_NOCSR_COM_PHY_BCR			6
+#define GCC_PCIE_B_BCR						7
+#define GCC_PCIE_B_LINK_DOWN_BCR				8
+#define GCC_PCIE_B_NOCSR_COM_PHY_BCR				9
+#define GCC_PCIE_B_PHY_BCR					10
+#define GCC_PCIE_B_PHY_CFG_AHB_BCR				11
+#define GCC_PCIE_B_PHY_COM_BCR					12
+#define GCC_PCIE_B_PHY_NOCSR_COM_PHY_BCR			13
+#define GCC_PCIE_C_BCR						14
+#define GCC_PCIE_C_LINK_DOWN_BCR				15
+#define GCC_PCIE_C_NOCSR_COM_PHY_BCR				16
+#define GCC_PCIE_C_PHY_BCR					17
+#define GCC_PCIE_C_PHY_CFG_AHB_BCR				18
+#define GCC_PCIE_C_PHY_COM_BCR					19
+#define GCC_PCIE_C_PHY_NOCSR_COM_PHY_BCR			20
+#define GCC_PCIE_D_BCR						21
+#define GCC_PCIE_D_LINK_DOWN_BCR				22
+#define GCC_PCIE_D_NOCSR_COM_PHY_BCR				23
+#define GCC_PCIE_D_PHY_BCR					24
+#define GCC_PCIE_D_PHY_CFG_AHB_BCR				25
+#define GCC_PCIE_D_PHY_COM_BCR					26
+#define GCC_PCIE_D_PHY_NOCSR_COM_PHY_BCR			27
+#define GCC_PCIE_NOC_BCR					28
+#define GCC_PDM_BCR						29
+#define GCC_TCSR_PCIE_BCR					30
+
+#endif

-- 
2.47.3

