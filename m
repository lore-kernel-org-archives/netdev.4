Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260056;
	b=0VsMPqoGPHZiHxNOkmriGUtgluQmLKGeCXRkuMJP5n8zKjYAYR+yV9eTfq7O49N+0Yfq
	 wur5N9Q8whZkMpPLpZ/K82P+3wJ2x9YMUzHt1wEQHFhS3QC2B6+I6u9x4ml9YHth9Gj0t
	 QIUJONKVjfb1Zi+3Oixy5E3HZy0kVqCWZdprsVzZWldhTQdaIExITGcL7THVeaVyMYBnw
	 RbIxpRMoX1379h85zgfKexzcgU98Fc+WE5WlxpeTTD+WxeCrF0QW5KDF6zXwO37athmiJ
	 AZs5QRKhnsYfLgBozBUCQc6hI7sacmGVFAr+UWLFh2VOx9OwAhTpQf9Och1R4deGZEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260056;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=;
	b=Uj2T+9vP2x/IPqtjH3lulRRXqtARalhewANLePj5V1K+sWf8DBUMHd/f4VJpVQm6dLB4
	 asxytA4CrS1me7pOoiFeaNDx15XWITCxqhxWPCHTY/+NISgf/FaiESUFhSRFB5hzruwL8
	 MpEWJgUK8yLKQFOg+pGIrsXVjOJlEjDcv0g6Y9Xurdw0cvXwigGgpxr9i0xNp4wqrGar6
	 TFDrHtS/UgsxKWFaEIwUK01ppjwlBBhzZm59mbbUFsUurVqAwqM+54UIpW/ALiIXBT+pv
	 20yAjayexDtwrPS2G4ZWZd6w6r5NC88Glyhnt2eUUBhW8OrKpl1lNnkx1lQvTbqiGHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PqoO6+Cg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDvqYK6O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E823606A689
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E823606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PqoO6+Cg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDvqYK6O
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk89L1920301
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=; b=PqoO6+CgdHp6uYXC
	HT+8p8OhnxRLL/Qwm6hjDBLXMqa/OtGZAqtBR9k88TJOBmNW0Te3WFVvtynSNPOD
	gRPyDHziUd7cGUU3xba+YB1eNdwSxTT/bK+gqv1aHG983ZldhqATwDgDKpjwfbF+
	vhtim5BcNrbMX0hgSFtKTd4Vn5WXlKlYTpm0P4b2g7XjPlUWfpBceAdW1+GcE+Mf
	DRAnjbQPg4aZchRnH9AkqdxOW/GuJLMYwnRio/7V2PEnkScn7HbZYRho6G6CoPkG
	9vt6tUy09SoUnolyTCvpLy5NVAzNXaRhWz5iXmR0qLGbZz1yKtYusvTL0TKKZXEX
	Jbgp2g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje989298-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:14 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4fa9a6f47so1337475ad.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260054; x=1797864854; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=;
        b=FDvqYK6OiDi2igN3wZXoXJ5FkZKtIvvSr/MX3b56dUjj4InITl6v5lugGp+PN6Vw1k
         7uNb4o5pR4XVbL2fjNVEkCwMfugNp7hgqRpJo70B03MHNcptq5vkKUQFjZ0S//gmPQXR
         9C4NDwHx4xRrrH34xQqjAXJ+wJCPwuzbZ1TVy3XSS2wXTHG+r61f2m5jCDQO6+8wlOH7
         Do5YjPPYug+NSVOWts+I7P4B7Q7vCUxss9TkWG9R+d0M59htV6aa/dS1Axx+bmyJUy+r
         TZnFhpz0X/cJkfxbpVLQ91I7Egm1nYjLbzmGYyD+jOSE9ZmsykEGgi+OjC5w/J1vyUUF
         qCng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260054; x=1797864854;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=;
        b=WIHZgTTuGzUrqEr76ZOCzY8P8PkRUpBVPhXChlMl47i0yPmsOpzEGQE6SAIX4Psgcg
         WZrMszeg740HQarQxMN9Qn6Kqrrz+cS8e7b8hHYQtxO45gvR3Yamfv8AnaSkv0K0V1r7
         7GoYPIamuYXxj5QvLs3MBVHmzo5RD9SPk0gNIkVekZ2+2GxDYlKFSz9YKB9NVIhcnXY3
         a+jnwWpuO+1sSHFfGdKfsZ5Ykf6iBK3Ta7fKMwC/JOW0VybXob96QA7EW/wru568KG47
         +oohGwEKcnTzx5qndn6XCvDMgUx7BlwWbzG8JUIIM7Abrj0me7rjAb5q7/dQAAwIML7U
         AMnw==
X-Gm-Message-State: AB4q+uGvqvZ0q3az22sICz6Z8GH/UgVWyvjagCyom3G0LEGxccAEYfB5
	IY5uXikybM8Ah4iSf9dxi4y/GpeHBhX+97owTl6mNEOwHARlLhoD8KpIMlTbbmIl8oJKWzPKU0q
	up1io6cWq3jdhyausCLOGfRD36GIZSRzKezUnc4YPrF2ZNsfJBOH/wyl7s0ppl8Vk7+k=
X-Gm-Gg: AZFdTZfpTE44CbCQv8eGkcV9S3QqfsBmxNCYGM+1bRUsN99ihmTVPRdH18tfmRbFRVe
	y+LgK5Fv0Flgwf2VVY5RjNO/Gui5v8i24m8UwPIzmfAV7DLyXzT8yr4cwGbA6nEGFRHBSLAdUVO
	A8G6Qk7ba/vAGnOTaU+kMS5wf5UzWEBLXxiZwg+uM9VIQW4Y91OPbJiqOJAWtMFRIyFPlXFOWFx
	SaVK3DcRdycz9xCQTncoboV7fXOGuCLwlQ6fgrK6fEMkHXFEui/TFguHVkcN83Xl7SCCCXGANar
	F0eKAxyZT2Ai9yrqKEZdqcQFZazkaj/iewj7IeSSQ0dhBW3XKnpymS0imjhwfUBxNMh3cm+nDkl
	3Xi2drGEFkbip7KU1lknz4Dhcouf1VENiFQRYMdrfExvVpbAlwMNoU4GG0b9NTR0n9N2vT2C21O
	U+PyQ=
X-Received: by 2002:a17:90a:e7cc:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b8e03ed35dmr6070339a91.4.1797260054117;
        Mon, 14 Dec 2026 06:54:14 -0800 (PST)
X-Received: by 2002:a17:90a:e7cc:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b8e03ed35dmr6070303a91.4.1797260053616;
        Mon, 14 Dec 2026 06:54:13 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:13 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:13 +0530
Subject: [PATCH net-next v5 06/10] net: stmmac: qcom-ethqos: set initial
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
Message-Id: <20261214-shikra_ethernet-v5-6-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=1578;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=SZhdWkREp+gYqEenWqqnebY/A6g+ulHtjenTMoiKavg=;
 b=VOtmvfSIW3JeA0KRrEfdxB9dABqOL2CqB2Dg/7Y+DD1GMe4hox77N7PHLu6rlrlp9DuDPO6kD
 5/3SSpui19KC0b/QUKImI8s++g9eL5xvL9VT7X1tKpeBc+A0JqtM7/f
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b200316 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=pwD1iIOGdNV7nma60yEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: mONVXRb_R6qJSctotzvQXO7YmJiPrGLk
X-Proofpoint-ORIG-GUID: mONVXRb_R6qJSctotzvQXO7YmJiPrGLk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX3nhBNnxwUwNQ
 3ZKljE4IH4Ny+2m3M6K3lxP8YVJBNWM9hmXvf8E332ueaqsxLxpu4YuNxsnu8yEPvkBkaqGVGtn
 mosZsccA1e2psu/+Vg0QYeD68xfRGzP8PKufsikbGqACEr7Wediuu/8GdmZhWtcFa6LrVdqhHqK
 zr8YNsQuylTEkw58yaBTjMdMGhrh9FC81NeDLSxAANeXnBtKNYI8zBm5Ai20Sx8mna9Fd3yErPO
 0bHKI8j8DK8vg+SJ0Egk36GFy7aklVgUrA5I8MoNDXqzt2b76e9bzpPMH2a6hpBn3/juYTt3CVd
 UB1y0+WkjvhcJDviZHJxY0vT2UzvWTzAuZOiTfPqIWVF6/CAFwzi6M9HWjvAD8o4hibZ4G0Bhlv
 HM00LpMmqmAeH4TaGi35yNuI+aLLSQ6kkCk7mkspq8YVZpOpdVEKJI5GbIVd+sZtbXOjS1bvGli
 /Hz93oq8XFfcyza3qow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8urmigYm0phb
 cm1kPJkR8kAbu6nsPS8fisLWsU4O7ZL9jAKGjCOqrMDJZoKxoT3MWho1Qp6AnUpyYlI/F6i1/Qv
 wSAwZGcshv4db+TWyIU46gVgr5Uo2JY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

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
index d14bfbcabbdf..3c5b0acbb2dd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -829,7 +829,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	if (ret)
 		return ret;
 
-	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
+	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);
 	qcom_ethqos_set_sgmii_loopback(ethqos, true);
 	ethqos_set_func_clk_en(ethqos);
 

-- 
2.34.1

