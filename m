Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960070;
	b=WdTkrxa8HOR8RDYs/D/KsSdH5dNXVbwzr+Cx35T/WhjiUFrzujJA5Jf2t99MXaAEy78d
	 UQnN9FWi/OgU7wMDBfLn8MLCxLQw/eNbUbZsNSNpNgcO9jZlOVk8DuiwkOrZLn2ByH+8t
	 yzJ6Xfua2d7s5ajt6QbsmAGe/4JoftOm93NKHd0pP00PKmp5/Qzh0nZPZe+mZKll8o1Nf
	 QxZ+uiOmfLV/5BIIZ2eoi/RRIPtej/MLvVrndxxNgZFqqeLNFbovmLQ2mf+Jjo3QX+T3i
	 VnoqSwS3AuvsdIRaHkNoQX/10JXMRK6GBMDlryq0RouBhkpVeUbG35dKWFe8gudQmCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
	b=RKNZx6p2Awotn1nDrrJns2TxYorcrDzrZ07SB+EUBs0Gsd2wwqZcwptr22zuRx+D3xH3
	 rrnXa79Rvj/IeZxLqHoitfxLwm2X/8UtPEo7dfonVjGBjfU9ped6VJzpNBLbIH0Vih6l4
	 3GUsWmj3AAhvC6q9whDz32098yHjZzXtn5IuhJ/Z0D2zbW3wmtoiOJKzz0MIbv176UDck
	 3cFqoi+4N3HB2z35GlizKudG+//WIbTDGnoocm5PPdf2oB4K1LJr3S60D/eAyggFhBtuq
	 2dS1UmKyFopLztnOVKZG/XSv6VmV9G1v69P/9G9vmFIngaJ9HcdaFDMNyYY6VxInkDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWiWX+nM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VR+rgJNZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5D6606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D5D6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWiWX+nM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VR+rgJNZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4MJb3091629
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:21:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=; b=EWiWX+nMakiZJ9QS
	P4+tjHo4udk8zLdAlGn7OX1HnRIBjBMZsAMdRrN85yAohapIRJWyx8o/agfe97TG
	AtFRnQCV5qjtlSjt/PFVNvDGGhEVCpo7FTX08ov34gdcj0dMy14JkgsdfzzycjM7
	JIK8o2lHkXfMygfjb/yF/T+3ckTEkO7O97LiW5kycCzX3CCqSoSzzYJPtRjWwSLJ
	wCaVWVJ2+CYB6cbvIA8oqstA/xSPG0J6ym/NH8Kkv9ktSaPCbfLjWxB6X6/ARe/M
	J0ER9L5c3qtJx13pPQt377d8/0S3Kk++Rl/C0bQzAtimWvTAzKzifW79T5HRJYFm
	W4nUlg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj0gj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:21:08 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1214125a91.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960068; x=1798564868; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
        b=VR+rgJNZVsX79bbUfI11LE/mezCohpZzjmC1f3spoHn36bognNEOviuAXx9q2Nve/Y
         +DiT1RJygMIwLxXYwz42wLSLnqzkQe1GuZrzqSBTXMkboeSa6KOUCLZF6DyHrV/pLTUv
         uN9wj3XDsYAKxpy+ugN7AX8F6FE7lyGCwQfPQ+8GA/2YrgX8fuxAI3nCXN6qK3gpW0ri
         nW/VPTrBgp+Ne1N8HH7IcRfTwBf67ApJ2jM5QIg4wGS9jrwci7NcmxmboZRtFy/FddJm
         MtarQvMUZKaV4+r1Yy500qpYqFfVGcGL3QNHP7J9E8hIzJnycS6yHD5PIC78rJ7tAFIz
         A8Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960068; x=1798564868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
        b=EeLs+vD1eaprtNuEnrbdSuLqgO0P2KnnNxvnX5XXBIy045jZ6UUToMV6qp33k1UEM8
         NRxnkmqUrB0DeIvC0H/xT1bR3kvjg8o12kTFrOr6JB8wZlso3nzpcRFDDt4kJzstmDWd
         Cf8pY/a5idRpUkgItcU48aF7elIvmh9aoGjp6TOnq4I4h0xoCrnJWfYKdYGx0FH+8IWK
         05aQ5cJWlgscZAx4wCqEwGivOroxoLHsPSRXRmhaFsHJdCKLYk1GI8jSpfbBvgJL2Ej1
         RTiNwgSlt7BKaaeYy5IQiBZv+me4jWbHJQyEFdgUxoLBzWF5RRJVKb+Z/DrX2lHYwpnj
         FpnA==
X-Gm-Message-State: AB4q+uE5Rf1KEkIqkjJN+VsrBqnBLjXoqE7CioWwogP8GgrFep76bTzI
	ZZsXlus1/s5LkUUMusFMzlduqF5cV3pchxRhtYAQjdI9UyT0jdIJCjHaUmnHxepUCImcJhzGSqf
	At1yCoK/PIHHcvGNvhDBWlmKe3WtROXIJ0/uF6XIAOIJCdGhGMiBDD4Xrc4U=
X-Gm-Gg: AZFdTZcu70MmM55Z87yEjRFjm495HqVCy4GJ55iE7hbGZ1M/nkt+1zhKC5EF5Q9qqbd
	SBvFcbyA/UQxIoewFGWVOi4FwKI4BjXJcf5C6b3oQM7v2ElXM/OZRiTKuBrQOcBq3mYcoHiVBM5
	A6fvkQ/b0VTirBUIxX7UzlegCm3rddrj6iWlcMVHfrGeozJ+2TANfC8kwLXLroUvZsAyTTk6txR
	IvY//FLReZdNWyxSZiNyIcwN3E0dazXQ3gt9pMKvP/3GL773TSCafgAmZJV38Mkv+VjsK25uY+u
	LgzEn2xMxFp23HftGsIRwnxCOggsiE/PC2BLZn1KW4LpPUnddGuk3hiuSQI9SjSk9+47Ivj4aft
	VXJSUCLPspjNzVlC/ZqhqvY5Wxx94zm3cXt2y8gLIlrHwAxOwh74q3lZu7ZMFEwyseiKhZTUl0l
	1nc8NmFDbZHiwLBQ==
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr1872352a91.54.1797960067663;
        Tue, 22 Dec 2026 09:21:07 -0800 (PST)
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr1872311a91.54.1797960067016;
        Tue, 22 Dec 2026 09:21:07 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:06 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:49 +0530
Subject: [PATCH RFC net-next v2 03/11] net: pcs: xpcs: separate platform
 data from device identity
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-3-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2125;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=ezvSNGbK5oVVKlDsFCBkCR9VkFIj0YPQZ/pArX7EMUs=;
 b=qjyD97E0nCqssaz66qHpbqs0GQG+0qqo6zsKNflFjdRT+lsUJs/u8riZWQkUwq+AZVAbchfql
 EUteK/kMpxUBA5DBays21S23nVTtz/eM+/uncQqnevn8C2QxJznea6A
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2ab184 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=6CRklW3AbHPCHm2wk4YA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: CDkr-MQWD4yLEs1dvE3b5f-W6XPdbljJ
X-Proofpoint-ORIG-GUID: CDkr-MQWD4yLEs1dvE3b5f-W6XPdbljJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXz0AUWhRJvvYg
 2JEKGw102zzg8hgo6h1VJMjELRBUbRJqkDlzG3HRKCYG1QDRSRzbusEeK1sHIwZqG3P3e1UaNYz
 aE+UJL1XlE6DJRvzl0acNRtgGEOqxGs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXwtOcxOMmOJ5u
 MlxaVZS7pkqeHcZbfT+7y1EMF5aAnj1u8KY63zRcA1dKDSSIWbIBAx9AiX6g6K0ht3dNZ/B6cX7
 7IVKWBodDrAR9yV8K2QeEq+7gBpxOsmnHy9KoKmAGHesJNhGxgfsVo0ipIy+smze5vVY6M5d50d
 Umol37ce9XAySA76XFKFwvRqyqKr5TW/MJ6LkbxpRjfSv+r4padvTDdK9PGA6ItfJYfR5qXCXj1
 +s8lQn4cpDXYZ2+M2fYJMjNyQ+OhggOpWFJw3Ys0KhB01xtHkL3TD4sELUBzOLL2IjEbPxHw0BY
 Sm14Wd7kFTIL6feQxpYHdIVVNwOtl8pIHfqCj3DNkz/xDYbHG4d7lmBtggMnRJqxzd+qZqxokOR
 xr4mNXgpoLXQlCgjgCpz+QjJzfaouz4YLjWyMcUhMSLsRJYqidoPxOTdtwWfQJa5yVaCnXoF8Iv
 iWRojeossgmAZx8sjmQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053

Allow platform XPCS drivers to provide platform-specific flags
separately from the PCS and PMA device identity.

The Qualcomm XPCS driver will use this to select Clause 37 USXGMII
instead of the existing Clause 73 implementation.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/pcs/pcs-xpcs.c | 10 ++++++----
 drivers/net/pcs/pcs-xpcs.h | 10 +++++++++-
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index 34307fe689a7..3ecba4c57a9a 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -1597,14 +1597,16 @@ static void xpcs_clear_clks(struct dw_xpcs *xpcs)
 
 static int xpcs_init_id(struct dw_xpcs *xpcs)
 {
-	const struct dw_xpcs_info *info;
+	const struct dw_xpcs_platform_data *pdata;
 
-	info = dev_get_platdata(&xpcs->mdiodev->dev);
-	if (!info) {
+	pdata = dev_get_platdata(&xpcs->mdiodev->dev);
+	if (!pdata) {
 		xpcs->info.pcs = DW_XPCS_ID_NATIVE;
 		xpcs->info.pma = DW_XPCS_PMA_ID_NATIVE;
+		xpcs->flags = 0;
 	} else {
-		xpcs->info = *info;
+		xpcs->info = pdata->info;
+		xpcs->flags = pdata->flags;
 	}
 
 	return xpcs_identify(xpcs);
diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
index 929fa238445e..bd99de569833 100644
--- a/drivers/net/pcs/pcs-xpcs.h
+++ b/drivers/net/pcs/pcs-xpcs.h
@@ -94,8 +94,15 @@
 #define DW_VR_MII_DIG_CTRL2_TX_POL_INV		BIT(4)
 #define DW_VR_MII_DIG_CTRL2_RX_POL_INV		BIT(0)
 
+struct dw_xpcs_platform_data {
+	struct dw_xpcs_info info;
+	unsigned long flags;
+};
+
 #define DW_XPCS_INFO_DECLARE(_name, _pcs, _pma)				\
-	static const struct dw_xpcs_info _name = { .pcs = _pcs, .pma = _pma }
+	static const struct dw_xpcs_platform_data _name = {		\
+		.info = { .pcs = _pcs, .pma = _pma },			\
+	}
 
 struct dw_xpcs_desc;
 
@@ -107,6 +114,7 @@ enum dw_xpcs_clock {
 
 struct dw_xpcs {
 	struct dw_xpcs_info info;
+	unsigned long flags;
 	const struct dw_xpcs_desc *desc;
 	struct mdio_device *mdiodev;
 	struct clk_bulk_data clks[DW_XPCS_NUM_CLKS];

-- 
2.34.1

