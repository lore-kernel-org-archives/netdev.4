Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587853;
	b=ML31Q9oW5Mqyw2OwZ+VkvkSJFFWOUd4wkl2ovXFEtSjWkRxIl3DbYdN6ktjZk/0sdFbp
	 Hd7iu8y8EjpSijlh1oIBkfrNxJvNDH6HSUztLyxbQNaygRTNLnjerMMu3o5cdW+dI60Fo
	 DgZBicXDjVZSuhegYpsnjvl4B67XBnDXFoYrA4+wEARd6eMU0r4qzF05VYY+TEs9J824Q
	 ITjIDsKbRepXTYu7H6yklVlWQRW/k5Ccd3g4WKe1ERtRlP4tNAVz78dVPFKQOfmJyGiQ0
	 ZS+Mmhx9g4vIzIQe/pDTyqD+SsvOMbWmS7eYkNv1mv+WNgx3Z7omnGhO0SVyW3tg0EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
	b=MHjqDWV+Z+DUegluNzk3mTxTyCoXh+61zYNo1/wCF1PNtsOjiN9+nsgj0DNKF63cBhPo
	 For+eeQYPzxZB/g7yHQR9w9cDuDIzARLwW1cBQv8BxFg4ZX70r1KMNdEjHuaS/STP6s1C
	 m6tXsMRRTNlv6dxRxeCj02tEPk7Zs8gp6BogcskXbCXYD3cU4SPyrUi3ZrOATQMPbf4N6
	 dIg1yaUB4XR8wDhkCrB/pzH0bYp3xxPBCFJIhBLnkOb9p/EKzLZypQ24I3wcD83HAGJlD
	 61CCIk7Edy4avyCGsPJJ03q3hOGgR+UUPZpks5AyvvVtD9eIao2T917wqbNkohR1vhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=paVOHImi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WK2glXmW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4632E606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4632E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=paVOHImi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WK2glXmW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNUF2637393
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=; b=paVOHImiLyrpkqVV
	TUA2w4F9/zgNRTwlE+Yu7uq0SPqNNJJarnGbufZQ2ewTL3RzcAY2LjprnHjt1TSb
	MdmLyN9CkvRko9zaYyQlyCTYNEPRMB0psNd5H3Fg+Mfledfvu1ffh3cNu+Iha+Us
	5Eq6YQJy0vkCHeFjxIc0Xq6yyG5MxnAPpV1Ic81wsRhLekRRSqIXJt1iWvTUS/5z
	g66KbqWIpOLFKResVn8eX3IGnU+0Zp4f2mH/y/SMp7EVBoepLkr1bkxv+e6doGua
	d3c42o4xgT9dBzj4NXAVeGcMLRXgTl1BrgRr8s716e23M0eh1XfyxTmMUeaXqX/6
	dP4ong==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8830mn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:57:32 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so16696285ad.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587851; x=1798192651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
        b=WK2glXmW7iT4IeBjKPjFaDkIdqLwD0mXyfoFapouWNHfCCUSnyucoUygxWtvmDJkyG
         Pg2R+byoyf/WWadI39I7ncvKnqzVXzPJwh61ES6RGOW7CTmyzrMPS+0pDADz/eqdAqI5
         58Sgq2dS+eXnq5eaCdFEpIH6+aTmRqz4Hb2dqUu0b5W0relQ7QQOqtQ0Xjd9i9+JzeJz
         D0MKkb3pMRbfSIaD1AC5HlhxQUHBsuWRsgahV/hmT7psF6aT7XHlj3aub4Sc+pLtvvBq
         wHq+wpSmS/sJ5tP9qvj6pdHgd4FkSscE+Bo5W77zXdV5akKUZlpencX4GV2NVp1IgEU2
         5qGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587851; x=1798192651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
        b=czcUHJ84qZFKmcwqIfNLuY2sKqRxUz7cVi0sko9jw9QwbsMM0c63QTH1Ze0CYDCz/L
         IdI0Qu8WuHFAPGjTPiwwFLD6+cQZpb4XFFiZYWY/4Em7ATUo13a2Ze4/P9dW5uOy+TzB
         TRwvJLELrQLQM0mpFw2pATwxcLT80NTNrcLWfnLjWW/aQ3Z7fFNxEPIyWRmbc0B6mRaX
         OytS5BgDV4yjip1JnA4Nn1FhwRvDwRUm/CTQXFmVagfpAbd+5wIfqZUDMQ+r3hjKePra
         LKlX1P8v3Qew00VX16QO3ZFmiu65tC2ARqzBHoWFoSA8PUvPQQkAqEDcSFyej3IQEIwc
         PH1Q==
X-Gm-Message-State: AB4q+uHtqBAFe8TVaUujscKASx1VvkYBupPauQtSEGBO3bwdHJhyVAKq
	6PE+YjipclPJ5LVKDF/bzpOUuckQNIpArEWAPktQAlGc/B/qFpZt27YFqkxrFBZEYVjEdKbv4Yi
	0o0iQocTM5smlE9wplBckgXyg6jen/nVZ2116tmidvS5AUhlASWijSj0gJtU=
X-Gm-Gg: AZFdTZfyFmXYI8LnZ9YYqCFkHWFHM9AEAdq5XRZIjMwhXfazlHypxvOoGDy0aMjXuIt
	WhjTv0Fp3ZPNPQZDhePS83S3SrwiNb/eqp4Ol61jvasCPK6XiO0TcJlXoOKsvSJstuli2hXdJZC
	YjH3WIIf2CHEiikf1+qM/zEnvmqS7vNAX9bGmnxjl2VMSdtN2a5bR5RDftygwQcJLntzTUB8qCn
	Rm2OMixDVgjkMmjhwdlWxNC7j8VT6N9BhqedDksSVAzIkoEupAi5wLKsiqcsmGwxRS3a5jG0O4l
	v5VhPIzsaacZSO8GnGaIjEkqLH8mbdwS/QEEvCmsqJqrlFt4/oGBvlRKP7E+aClUQ2Y5Uh4SH9n
	HcQ1IUeKK7My26tMrFKrRQgxiD6mWNjZPBhzKIJrY2FhsODKwCXCYUb0nAbCFvEfrtFwMxxJw11
	foTlhXNsIReUEo
X-Received: by 2002:a17:902:d988:b0:2ef:ee3d:895a with SMTP id d9443c01a7336-2f548fefc9fmr38555885ad.59.1797587851160;
        Fri, 18 Dec 2026 01:57:31 -0800 (PST)
X-Received: by 2002:a17:902:d988:b0:2ef:ee3d:895a with SMTP id d9443c01a7336-2f548fefc9fmr38555575ad.59.1797587850589;
        Fri, 18 Dec 2026 01:57:30 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.57.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:30 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:53 +0530
Subject: [PATCH net-next v6 10/10] net: stmmac: qcom-ethqos: add QCS615
 EMAC support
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
Message-Id: <20261218-shikra_ethernet-v6-10-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=2581;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=v/1PihsJc5hcQ5NNN4iqj50G36r7ZJQG1++NE/maVUI=;
 b=IENjx1iG8w0mEfYP2WQpVJmbgawmF5Br9bcTPzpO451hXIi+iC91a5Etar48ghvk3Q67kg0d9
 pYmgv3G6ZkZBIQ4RMGeNB+AGsT5jjXT23WLJGJYLRQsZq0gmwId7SEs
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: RhPfn09eou_9RWKavEXbg0TC4oiFPd1w
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b25038c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=xWMM28fyptsBQFLFCwEA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXx+I/vNxfFFxm
 D5YJlectkyJ0WyCOl8Juk7mcrbZzjD1NE1+zc9di2fCNuJsPuBaln4K0fss73K3DhxDCUtImEPt
 tyYsH065+M86PxfarouLd7ezbYmVdQKe99owH1ZP8VQ8RkLI5QOWhBQr4dR0S7/3BBhPdPxBQac
 OPQ+cUPrLxZ92IU6jSxKAthvRWLLXaN0Jb5GZgDbvtoefTJo8LtFEWJFLANRyhcPQ7YULRmIcqf
 JCU0QBwR9zmnV0OAjM2FCskEL3uHQ/TZQqioImFYJSjEzYtxRcSBHu3Cu77QdPWlL21sZSkv2BP
 T3STgu+Qxijot7Lfa/+sefh622/m3aJ/aZcwCiNkSXRMgZky3u4fECBkJNcB8ln2x1vEQ+AISKy
 Kv/WuctPgN15JZvGWahHnqmzD5196wpEeanszxQSl9ejHlv7BOK5vrw+7VFWZaDbJCfBSMp/70n
 gowV5Cc1jl4KMrYk7gA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2IAgcdXXFaRX
 qAlXoG9KsAuo/G+uWTkdJ4k93EqLmrF2A7gyzqybTtWNnMTL8hLFfWNl9oLMKbW2AGKFsAVRq1R
 OHo4UZhCWtDLir6RKZ4i18Xg1f4UCVI=
X-Proofpoint-GUID: RhPfn09eou_9RWKavEXbg0TC4oiFPd1w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

QCS615 (Talos) uses an ETHQOS controller which is extremely similar to
the QCS404 version, but unlike QCS404 its RGMII clock source supports
the 25 MHz and 2.5 MHz rates used at 100M and 10M with PHY-managed
delays.

Add a dedicated qcom,qcs615-ethqos match and descriptor and enable
phy_managed_delays so rgmii-id uses the DLL-bypass configuration. The
descriptor supports RGMII_ID and does not use the QCS404 POR table.
Other RGMII modes produce the shared probe warning; their initialisation
is not implemented by this descriptor.

The bypass sequence has been tested on three QCS615 board designs,
two with a Micrel KSZ9031 PHY and one with a TI DP83867 PHY. The
existing compatible binding and qcom,qcs404-ethqos fallback remain
unchanged.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: clarify the dedicated descriptor's RGMII_ID support and POR
omission. Other RGMII modes are covered by the shared probe warning.

v4: this is a new commit which ensures that the phy managed delays only
affect actually tested hardware (Shikra and QCS615).
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 73ae0797ada6..144dfadb5afa 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -249,6 +249,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct ethqos_emac_driver_data qcs615_data = {
+	.rgmii_config_loopback_en = true,
+	.phy_managed_delays = true,
+	.has_emac_ge_3 = false,
+	.setup = ethqos_hlos_setup,
+};
+
 static const struct ethqos_emac_por emac_v2_1_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40C01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642C },
@@ -1117,6 +1124,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
+	{ .compatible = "qcom,qcs615-ethqos", .data = &qcs615_data},
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},

-- 
2.34.1

