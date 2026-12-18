Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587787;
	b=E8BtRJqqO0VaXXtR/nB3UrjuZwndOMx9znkaM8jA6zO5Bvzm2mzVY77UkTCxvxb4/16m
	 8CP343JYPikgtF5goJStE55FRNoWwQVMBlvd4cPthFajp5J3q7cYKj8pr9FUevQGHCtwL
	 gzpKi7ojoq6YdzZ3lu66IzAjHGof1vbUCgrQefuiz4uHo65VAB8p9rPhqmpN577lzl6lL
	 cMaodvEgJIjaJBE7xlVa2oQ4gH7bFDwtoPSABiaiAV3UL4HUxFO1haGanF/XJ6KsJ41Se
	 vns8rjZXdFIE7/T19bFxrfOroY4dqikm9lYyz//14a+MzKJaXqbLoWqCDP4PUtheduQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
	b=pu+pfo9ntmQmw2X7S7C2NImXqxCtjwKxYZ6g/atdoj9DK+q3DSc3N8CIf19E10zTR1Ea
	 nviroCt6OznsrJSVhBsVM+MweKpPJ8rwrLuzy6UPKUoD0NbZyZ77thMj6zkztE32qHHmv
	 fnt+ZSJyJp+X4qlDts7eBY+Gtw7+6zYfuJ2rkF/WWZJdHojwHLXe0aYDxqPkx58e7FUSQ
	 XH5B/99CM0WoKMmJp/PAuXRhJ783sAOfyCxcG3hzlMtAdOgtUXvJ1/ydUFPVPr4IbWA2y
	 swwIpWC1i2tuvtjFP/aXJ4GGMrLkFTa115YL6y74PXQyldkn1CARLoUJbBzOllmnu4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g8d28aJK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwENIunf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DB2606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05DB2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g8d28aJK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwENIunf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7gK479595
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=; b=g8d28aJKOtr9FymG
	9ghLPDHrFgewHBlNbPOlSSvXuQHI2rjPO53sBs1LL3iMONcXpSp6vHR5D4yrymwb
	a/T5WDRZfA32XYYUXSr0dqZLKQw0eJcoYJ9mpAf9WNWsYsHArsoVxcVQYKDbHCqL
	jDsx8vk0NQ3bjH0ssz5OSJVGuHmOwGt8Cdewmkw4dNlcYBflKA0PkOyTP1ppgTnd
	Pe4YT3AUwlv6yxdqWlewCZ+QBMYEMVfucLkZHGdFcGE7+zAk2xXF52lW9NjGO/sT
	6BmTw2k2LWwd1qnTtB2Ktr1hbPp61q/i+GJBDLVo45W1gKOvn6ekeXp6lPI+/x2q
	xvaKqw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb2rk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:25 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53b32627eso26921555ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587785; x=1798192585; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=dwENIunf2ab1MmKMkb8A9ZDAhqe3p4Q8WQDq05ftw6sIB91DfwpTYSXTy+5tE52xmG
         /zRpQH0y1VGnntoZVLgGIQ5i+qbkoyPbXljXDde4zEdjmL1N7K7dUHeMpa2JpddZ7Efj
         t1IlqOUxrIWSP4z2TWCsJISyHGA/EAfSVDzmH/o+jHaSFKi8r81oK1Z+Tr6Q3b1JsMh4
         893TRlRCqyLZ92rFEyeUElmHHaen5gv8n7tiW92SCfsF5hvQcJ2CAucuSH3l2Qn4ooQ5
         ZDoAqFq10PfRol3m6OAGV14Znx5bfL2im9hXREutIS3XyF49lwfTfLIDR7zbWLYNZllk
         pZ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587785; x=1798192585;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=CbZnzhZQwjrMR++biscE+YKX3YFIP+n6RM6nNSgRoZ1RZERJuzwFyR2ANk2+eRXUJx
         +u3/7pnei1/Vt4RJJk8IzmxwhGrcZxublDAOXDpOCapyxwNV+3Z15lmanGZCYagBlUcG
         3yv97TyOwsoZ2exbSrc7gcY4L2KEo1XnqvlRVLXKsWbWqfxplXktXkqzGjmdMAY1ygWE
         XL0U9WBEU4WVfgDunis8SmPjVS49g5ULr+yVNG0OMyeYO5beECc2kVDAiexwatyz0Ch3
         SwHzuC0HxavlgP523ylbo9K4GJBRUu40h/cJ9/rwKzOzQLBIE6IE4p9VmWZqQ0JuoyhM
         NzBw==
X-Gm-Message-State: AB4q+uEPnUHm1rqoM0pPZGkF1TS23e4w6S3u4aRNv5Z1+P9gUtFXGHWT
	NmNZWCVPglWw/5Jz7jTXsZF+3cWSSb+ZhtUs49E7SMIpYeq4qSH7ykIgT6mm0uNbEEIgGDkiCGA
	P6lSFWcmoG1WnjyoeK2hMYJDUDY3hcTv/Y1ORlJQ6DA9Va8+TpEOO+5vnP8U=
X-Gm-Gg: AZFdTZe8Awh07/AzX89sJXbO1lCCJ55CK+xkIHqm8iSRJzk+OuqqIiIrFyr4SvfcoQ9
	BQt39l4YVlGLbTQASLjySTHgub0E74IzcVhw0OJtE+MaLwPYWgzqeQboDZuUAdcnGmoZeT01uba
	Aw6VqxCqsO6cfdIc0O7qoA7LW/KmR9uCdtltPm2qitiuCDOvRzsTnikWNRk8e+Jt4ogh6aQ01FH
	z3Pa+ATnCEg8RQuBi0UqZkKHarAvw/wwqvlMCyvAh1PxsmGeznTh45F5kZ8LdFI0vYzSyqik5bU
	S72nVwTmXlLgfJS4hwlG8GVhdLqzO/4klnYR60RqT2sUjWU3w0hOeXyd8+jVwWslYt1FCjCx49F
	t15Ogu8GvLjwuki4uhVHmmIiRaPsxK7Tb/Hv7xkCMTLnZ/APJulltGhRMtaWMKt5kAbjGsTW3DJ
	DEzCSJfve79hzz
X-Received: by 2002:a17:903:240b:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f548cc549emr44709855ad.37.1797587784780;
        Fri, 18 Dec 2026 01:56:24 -0800 (PST)
X-Received: by 2002:a17:903:240b:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f548cc549emr44709565ad.37.1797587784245;
        Fri, 18 Dec 2026 01:56:24 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:23 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:45 +0530
Subject: [PATCH net-next v6 02/10] net: phy: dp83867: add regulator supply
 management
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
Message-Id: <20261218-shikra_ethernet-v6-2-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=3213;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jQNQlA9dq6kjGwrdhAwRCGfA6ud2KOs3osJw+oIMTK4=;
 b=Y8bJxlMFKoP8XDNDZu16ZuH1ArX2B/a3cMiifeN0dcJQwydeuRyR17IsJA3qRgdXEXdvXQ+VR
 CLMy7tTC3UUDkrTPejmpGD+IGTdm7itHb3WJNYYkmP4i4Cav5mNQNqF
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9NNzNIgBLkAG
 L2APRp/WE+GGH7nyJY5b39uNm2HjJZnqi2NRqNt9hkpYaMDtmd9r5wz+ySlN23jZ1p0o5Td9wAc
 jGBYJCKh4AbjYw5zRNzdDgH0SQv6AR149D2MQvFg1Mtj1zRxAMP6vlEJmgFZElmg7KAy6j6DCUN
 +q27GLL4WTclP92wq/uUBN8/Bxu/Y9jYM0ZGT84TLZ7PvAGdh1L+fQgLIzf5yDqOnqfRU2NvAxv
 VilJWi0mHPpj3jo1+8uokdmjX1GVReBMzLfgAtTXGDpen7hGM9ACBV4B3CM0iZ0ONB3h+rHEWed
 iERwM2iDL9Lq5EF4ZIsve9mHvxW/AxV4LAFlxnWg7DxbSucXvUBXDNrjcQLaIAt8192Ymd5cgdl
 8U+jD3LWaPMGHwGMMNGebL7gTSUXF/WYNECDWyPTEc0HCGf7UCFc+9ZIQGxFV94MH7KXSPRAXPO
 k1EUIdKILLXjUaH/cqQ==
X-Proofpoint-ORIG-GUID: q_HJlIsE15vZrKMflLZh7BZ6nvn69ajM
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250349 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8 a=y6wJ1eYo4dAahB2yVe8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX06Htcn7Yp2es
 XRvd/1XGx60nanw2MlehbVTOGoYkj6A/+FbVq3zWnVAZ820Hm/wNpC8DhOFoGFKHnr1qLDzioNY
 XbIKGwRwANbu/pSWE3s6te0/idj9JVI=
X-Proofpoint-GUID: q_HJlIsE15vZrKMflLZh7BZ6nvn69ajM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Some embedded board designs use GPIO-controlled regulators for the
DP83867 power rails. Add dp83867_power_on() to enable all four supply
domains at probe time. Absent supplies are silently skipped, so boards
that do not describe them are unaffected.

When any supply is acquired and enabled the driver sleeps for 200 ms
before returning. The enable vote does not tell us whether the rail
was already on, so the delay covers both cases. This satisfies the
post power-up stabilisation requirement mentioned in section 6.6 of
the DP83867E/IS/CS datasheet. No delay is added when no supplies are
acquired or CONFIG_REGULATOR is disabled.

The PHY driver can only enable these supplies after PHY discovery.
Boards where the PHY cannot respond on MDIO until it is powered must
provide an explicit PHY-ID compatible so discovery does not depend on
reading the unpowered PHY.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Andrew Davis <afd@ti.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: made the commit message more verbose to cover concerns around PHY
discovery and supply-enabled delay which were raised by AI review.
No code changes.

v4: Sashiko suggested adding a check to skip dp83867_power_on if
CONFIG_REGULATOR was not enabled, to avoid unintentional delay due to
its code stub.
I have kept the Acked- and Reviewed-by tags since it's a small if check
requested by the AI review. I can drop them if required, please let me
know.
---
 drivers/net/phy/dp83867.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
index b4b4931c6f8c..ed8b3089e8e0 100644
--- a/drivers/net/phy/dp83867.c
+++ b/drivers/net/phy/dp83867.c
@@ -16,6 +16,7 @@
 #include <linux/etherdevice.h>
 #include <linux/bitfield.h>
 #include <linux/nvmem-consumer.h>
+#include <linux/regulator/consumer.h>
 
 #include <dt-bindings/net/ti-dp83867.h>
 
@@ -730,11 +731,45 @@ static int dp83867_resume(struct phy_device *phydev)
 	return 0;
 }
 
+static int dp83867_power_on(struct phy_device *phydev)
+{
+	static const char * const supply_names[] = {
+		"vdda-2p5", "vdd-1p0", "vdda-1p8", "vddio",
+	};
+	struct device *dev = &phydev->mdio.dev;
+	bool supplies_enabled = false;
+	int i, ret;
+
+	if (!IS_ENABLED(CONFIG_REGULATOR))
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(supply_names); i++) {
+		ret = devm_regulator_get_enable_optional(dev, supply_names[i]);
+		if (ret == -ENODEV)
+			continue;
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to enable %s supply\n",
+					     supply_names[i]);
+		supplies_enabled = true;
+	}
+
+	/* Datasheet section 6.6 suggests a 200ms post power-up stabilization */
+	if (supplies_enabled)
+		fsleep(200000);
+
+	return 0;
+}
+
 static int dp83867_probe(struct phy_device *phydev)
 {
 	struct dp83867_private *dp83867;
 	int ret;
 
+	ret = dp83867_power_on(phydev);
+	if (ret)
+		return ret;
+
 	dp83867 = devm_kzalloc_obj(&phydev->mdio.dev, *dp83867);
 	if (!dp83867)
 		return -ENOMEM;

-- 
2.34.1

