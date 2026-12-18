Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587821;
	b=NtWkDGmqVB3U0boa9Ll9E1hkvgJ5Elz26/x49nFlqgFWuV2JriN4HbRyw6cbR+4Jjjsb
	 5QyvpPjZwulXT776xAJeE5ObG0C224D0mOj5dCwGu1IZGN0VWa+xNarb2MxklmH8ep2sm
	 ToQz28co86fGIugCEJlJuBZsw+/DkVM2ThcgDiWZ9fm6HWD8Cr/VGN9KNL1uWDIkmlWMU
	 jYGo7r2A/SXxXeataXGTtturfnXkdYbsJBr5PM/Jebgg5j33JK2T9KwKYdi2EaFfDGlP+
	 KiV7IFiT18gjXgnz3YLugd6kykvvDZG3ollZAL6tbMxSiI1HQn5yvM6MUfMx7y/HBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
	b=5kXxh7fszV2raNQ5WYzlmKxTgLiGJsrbC90+XmgN88CYgSrVgd8mz53TaVg++55qXH8D
	 YxPL4tGqsfcRE4h4QNdpD/mfKRxXS47LLdf2zMkkn6xRZsi7yeWr/MQYEwQygXHPWiMis
	 PGiB+608PygzW7xkhtfZkzOrYCHsWH2f6bVj+6egucEAvuY9sD/vsulPvB7YHdTu5hRVT
	 Mqex2TPp95wLpJQTDRpOvQ/0ck18H/5JyMlsYI72CAUr+etJDFuik9S1Vg68utS6KyLTf
	 yRarZ2NJNmeRtAXon3uq+S/dGj5ZIP9wKSgpX0hCG+GPD6lvPQzO6z3FExu+6GWIs7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7Tgdy5Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjJImD0i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C46D606A690
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C46D606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7Tgdy5Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjJImD0i
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QXWU2638261
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=; b=h7Tgdy5QA2t3iC/V
	u6hjV5QcjM+lPflzujBEkyI7vo/UzYt+rQOdUospQ4zQrqX64nHYMuGhvF4N+8vI
	bFJJ3KfzQRX4c2JRMN0IIxMcyCUhNqDNmMg0MSUiTXG+1IefTF2d35+9p7LE9qyW
	CFyfGZWrQ7YwF5vC/ex86Lca2VkAOIs0u/gcxEfuqbF8AAEq7bHCdEm7XNcHjXGX
	N+H/767129OnqqxQff3aWgHWB71mFR6ywoQq10MjsNW9vXzml2yBo5dX5dZD22XQ
	FJLYMFrLiv3LSAWk0BcDAYrbY2VDMPPLH+U/AZOlXVuwUn6OA6O6kz8kYi9Pwtwl
	uC/0XA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8830gb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04580de55so14361345ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587818; x=1798192618; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
        b=GjJImD0iL9SIBj+xse0XR4LJPavS4/hQ+Y1tGW5tZH5myvh3lpUfIUcE6FfF35J0Oj
         M6RN2fwOFLCucQ3mzSrkslsU5D8PqeaSlWhbGROUmpWJG07pvg5nu6pEyShSz1yGNzUG
         8e6VGb8CaSXFkwM9oG/DT6qMCNLwjoIcJri0ub13dm9Im7SHBVW2QBX4hjMlMTav/y9N
         QyIbOQHioDsYtg4TlKdsXUYs0OvCpRgD+UbgJGGLpSvlKwmlI/lbNFs5NJjY23E6VYt4
         V1Uu6AoMsLz2IK4yJzDDkSnNcKziRUeP0sCbANjgVZxeELf7fAb333HKWYI9+0/zxZjn
         WxCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587818; x=1798192618;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
        b=i5Wqz5RPEPv1JfxxzdhIs+BubH7EF+X2K3wDZJBPInqGcK+MzfGjcBzwVyMS1hdFFN
         Js4SQwuQo4pDRkgQT43iuyROin2q6ITl75o1oDeUQwKdPy0mfEDCl+Z1zgSXNvxsQwWI
         /HDnvXjiCk3Bp2AFGx7ilHkPIHUCknQSFJXBaF4CWuWdEWVN16ckaRDgGOVy3TIecU6S
         Q5W/nxt07BIttlGJTD99nwZW+9Z0+xY/UZlp2JDdomhDxeX9sqQ2hCO71xxxIPU8hEsA
         hxYMkI88HfP0+SH0mVUrk3Y3bAt17FTPiAYZzmvb3KEOhUjmc++lZ0a2gjkcmzjU+lln
         afQg==
X-Gm-Message-State: AB4q+uHJg6KT2G7p9SFe22y9YGbWSYilQhBxgxOFhrOp1AcxewvU1nYa
	795Oxymf26TxMD1UDij0vrj1qqxWViqqB3ztwRc0X8lQlHHtgztc0OKYy37nhaQ1QOBfYRFm4Qd
	AYoZo66mBnaNOjagNH5MrYQ665AUp3vxceK8QX8RFhJlDNUfABzsrb4k0O5I=
X-Gm-Gg: AZFdTZfqWJVMoeKiWqJK+mFbkRag0Xr6poNHgBG1A8hm2hJKDN+SB77MDRkO+EKC+FG
	R0O8dllSS9rwFS6Hpx//qbvRObZs1Y5pi1V8eKTQWedampKsaWxai0lw6OygENIbR+EfDr4o9K2
	gw1l5fijZWspETkHD3iUMFOSJdBi9xLwPwUbbDgh0Sh0DCKINIvab8gspe0qIPTAfcvikIccVLE
	QbEsl2K5KLDGN0tUBjFWY5oevhUvCgSkztGkSvsrLvaJpsGeLr+Ky/LjHv7RMcCmbAsIKEhKJy7
	UeWBuN+XZFtM9aaeVbaOURzu3X/6hDO2tGlkE9GQuTCC++26X1elJePeiGU9RQ63o02iVk3AxYx
	SSxLK5w9gpFNJ/FnjrBAmADHAnZcuX+AyAVWfTlJxUNIeyT8ixhx+brXJ9yhMewXrlKr0RaqK8w
	F8ofufFWimN+1U
X-Received: by 2002:a17:902:d4c1:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f548b69f85mr48098705ad.11.1797587817867;
        Fri, 18 Dec 2026 01:56:57 -0800 (PST)
X-Received: by 2002:a17:902:d4c1:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f548b69f85mr48098445ad.11.1797587817326;
        Fri, 18 Dec 2026 01:56:57 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:56 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:49 +0530
Subject: [PATCH net-next v6 06/10] net: stmmac: qcom-ethqos: set initial
 RGMII link clock to lowest speed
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
Message-Id: <20261218-shikra_ethernet-v6-6-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=1578;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Q4CC/jsFOoJCCbmovqUWM2FWM3MYuIPA9ncYg2gBbsg=;
 b=BGX+0k9bT1DeswL6050YNOm7G8158+QnXM5W+Rnb4oNj+oYX7qqUJ25pvJWQkO3VChYQmRqd9
 v/sHRCigf4UDbYBu5MPILZEkUZFr3Gc5IX1ue9NHnKb5I/h4XtehoJc
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: --IemP97fEVbB8SD3_lwl96HRacycM71
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b25036b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=pwD1iIOGdNV7nma60yEA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5JFh7G0XzdiL
 vEeZVbGO4vGZGxzyLcSR987ce0a0srAdkpFQK9wBC2NlgrTsqefAQ8BUIPqYTUtNWQtNG5UOiLk
 uaMsAH1yuV/D2JFhGDV6qSIj7HuUX+f7Qh4xJeFJThuRgQDckCqCOYjfndNCQTzpa7A506Sz7j+
 ja4iyLCypFFIBB6CyrH9S47x9Dsp0rLVMIj41oRv9/qUfok0VUuZaVPuBay03WUdwmH3o/SgWik
 lL2HTxyXnT1JQkacaN0GpUFYYXLsDSw4sI+X8yx+XW7VQP9Mn2Fk9AkEpdZ37xbnqDxhiVcr+HM
 K7ZQdC0c9D1hOjuuEDNIP0u8PZMJRfMXh1W9tUnI4bYJ2+ciU8W9j8TTuc7RW3X3hn8ksbo6hCH
 06E9KjY/QZTvSZYmLqIkChWjEGWMQJOPCbbRccGds3BM++oejo8oVH077fsk8umAW20B40JwyZT
 g6DxMRwazOv6CDWTE2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX3cC4AS+L6xqn
 3GGvjxyMIbTZnZIFQm82rtYGj/8fq5jVoWnBmPEUrUAufoDkZGr/iAulRCXm+2fxeshBWNBtvdC
 JDUXLPGQ//17yv2irQqehz5FdNcCw6U=
X-Proofpoint-GUID: --IemP97fEVbB8SD3_lwl96HRacycM71
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On probe the RGMII link clock is initialised at SPEED_1000, which
translates to a 250 MHz source clock even when no PHY link is present,
drawing unnecessary power.

Initialise at SPEED_10 instead; set_clk_tx_rate updates the rate once
a link is established.

The DLL locking is not affected by the current clock rate. This has
been confirmed with actual hardware testing as well as the fact that
the existing code performs the DLL lock first before changing the clock
rate when the link speed changes.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v4: add some details in the commit message to address concerns raised
by Sashiko.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 3d9117481639..48864b9b06ff 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -828,7 +828,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	if (ret)
 		return ret;
 
-	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
+	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);
 	qcom_ethqos_set_sgmii_loopback(ethqos, true);
 	ethqos_set_func_clk_en(ethqos);
 

-- 
2.34.1

