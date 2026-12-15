Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331579;
	b=Ui+OXUGezpnUDweblPgkCcTOx46JgKrABP5b7o4UW5uwMhhY2aL5xdgdbiCT+RZKWKaj
	 8G687GbL7G+8w66ukEwtyWnt30DwtqKj1X5N/Wwv9omnEd79If8UAKa5MT8k4q4CgpG6J
	 yLgZvfy2530h1A8NAHmioi46lVNcy6wwRT9HimPyTsRqHLkW+95BfIid5xqpjPLMQP5cA
	 H3OSMANXRcGjdQHFkZUMcWknBxF6ZKlw9W4wq+YRUhSAbKyYUGxynv+YtoBCOc3eZjlqy
	 2QUZrKyn60sfpDpUtXlkLOY/XNYDd4DPFKdzgQazL2Z1xitZ44MMS3dxmKgIvrBkHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cq7ghAFT/qhrxh1dKRCukLIrFX03T/g80iFbq1yiEqo=;
	b=11BaSSj9ZR0u4inrKMoPkul2lkQM6QHQg7jExZc2b4ScOYpmGzMTnWuM0I7Q1wcLIx/A
	 r/4tM9/c/G9kjGO5LYEn420UwNSXnnFi5OXru0nrF68OslEnTvbWS7t5nrpNqNpdY556y
	 jBXKJZ92ZzFegHheAXWCBIL4ePK1qoktGjwoi18ggUr/sVOWbaAKJfpYSts3fAhF+yJL2
	 8yooMK2DHTlZHJL4SLr/c5IuKY8dYFWe0ekJ05+bJikFtW0elQtsWKsP0LkpOjji3E6f2
	 WTCNfgyJryrsHxOxOsvuYQtGbpWBekU9cvqRAeeYZu0L+b6hdVhXPlk7F+gHKhO9Xog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjwu4Z9v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bsrlscAU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB15606A334
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB15606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjwu4Z9v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bsrlscAU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8vqkN4125748
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:46:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cq7ghAFT/qhrxh1dKRCukL
	IrFX03T/g80iFbq1yiEqo=; b=bjwu4Z9vp5IhHkrfoz48ep3QTTmeF1NiOThzbX
	qnHQmQT/GSeq9RYCB6u5Z+BcuVVYlRz1ooYJS00JaPe5PiqcPyrTKj1cwq75DLaB
	+0pO4Y2oM3NSC6p9phfc5gkfzGdSYzWnb1TKYCf7IjO9MBzeKnclIFr/LiigbvNo
	IiIU8sJMi0BTkXmcPnCpXCPXaipqsP3A8NgAnNMie1w1tuN93VX7W9+n1uDOeW+6
	eJ1Eu5Hfj5YVUDL+VOuE+wah7BylvgJyVCEbEpyBLroUYRYvlrDkdrJpEe9Sf4K1
	jEpsrT+vuxsOwVLifQZpwD7UWzSHKMCjcPFiUtZ8+qSFT2eg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2asr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:46:17 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dbb4655b2eso88276137.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331576; x=1797936376; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cq7ghAFT/qhrxh1dKRCukLIrFX03T/g80iFbq1yiEqo=;
        b=bsrlscAUJp9Ey+gCtZ01mBwEXY9MbEJAMA7+2bYDpW09y4Mr6NfdSmFadWwIWZWIvC
         rRrSUsHmkqPJ2EtW09J9x0ROrtK8vwxqeOvD6itP1xBKi6Qa90+nLKRX2z/F/5GDr7sx
         3RB4IMsBNea7ekMg/ZGpRXGBhEdpLU5xfokWv7m+y+2bc7fpVBlFIULh2jHQsTLco9DA
         1BXi/4yNS7idnI8D38r7LeWEEVZ2olxWw3sGiXQCCGoboRQVfe1FmfIwnez6apJYbWzS
         2j1LEA5o31n/8ZHrnjyo5tLotzk/Rj48VO9xyD1v9weQI5idrC0b4xc0nsnmvXU8ThvG
         lGcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331576; x=1797936376;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cq7ghAFT/qhrxh1dKRCukLIrFX03T/g80iFbq1yiEqo=;
        b=zwOppDo6GOicJ2qEQB2WNICw1beuwrhOe2kFn9WfzmSDDqi0cYPCqWi1KptGEI1+6n
         FFJNdfTRKlVA5gxB7VR0EZw7F2wHsusgDZSJ0ddjc2kuLpQo+pNT6YX2xxSD8Yj/7qRu
         +UYyEoZ+ARSlwkWBYP/4PPmCHaDG13d1UOmnhvPZunUjk1Qfwb0/eZF8+VNTpyXflu1N
         N9FP/1we6NitQ2/0wToiHWiC1I+gZCTly6KR5idA3AQSf5nLny9yMBKIiPBM2ZsqUUR8
         FoZJZhqDgl4C68mrQVYBq9iWAPfIKcCywOmfCvFpKo3k8xWbhs+vQtbph40AjpqWgsh1
         hvWg==
X-Gm-Message-State: AB4q+uHOHxLOqb6lVDvWvI+cMzcWr/PQMSLJsX8B0MzR2fAcl9MYQh5Y
	iNYtFODFDaDnZU3Gqv5od785X+IUFDrWs7Yw9Y9loDS+t1R1wghVheDD0ARZqenm7vsMdurIZ6l
	Bd8UMm11Zz7gxMK9jNHkpFEz3drqj3yfRdCNMYlWPRsg+bPP+nLhU2HHnvdE=
X-Gm-Gg: AZFdTZeYtkLACiLf2OWN9YpOYKdVxa3Rk7HdIJfP2NQz47SVkXpZ7bBv85QZtj/0ieM
	vVeYYkqc0hgKtOevH7TfQwxPjR7moeVRh3T0K2m/YD4bGyjDeRdr4gDDLwxnjQABVXgvubUI1nF
	8tNEYmHL/aauZcsBssOt2DblZdr+m9fHUSQS/h8gBwuGCfaPhunJSBmJs3+UjUeS1gLs+t7eUMs
	STPZPFJnGufV5hJj8MyLWZE5uj7p7nLRUIjy+InBvKKftm3APTUQBGCJfUuylDmV59HShcXysxX
	j2i3YdOQ3XR/UfquMIj800nJ7r9CVQpB7gZxsQ+alqA5qRG3fXTj9326xEL1+6/VB8yVqz7awfX
	3NnCIoeYK1ckqwQdAyXkIkBSMZRYg9gjSBFdeMChVWw/RKrHKN4C/q5YE0fE4gAjYlDgIt/S5PE
	s=
X-Received: by 2002:a67:e713:0:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7db8e167df3mr3661383137.28.1797331576197;
        Tue, 15 Dec 2026 02:46:16 -0800 (PST)
X-Received: by 2002:a67:e713:0:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7db8e167df3mr3661374137.28.1797331575648;
        Tue, 15 Dec 2026 02:46:15 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29591fsm2904724f8f.54.2026.12.15.02.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:46:14 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v3 0/3] net: stmmac: preliminary RXC gating fixes
Date: Tue, 15 Dec 2026 11:46:00 +0100
Message-Id: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KuEv3YgiSI2VyldhHG0Q2uUJEhAv
 Huh7wDvQpGsUhDMhSynFt0Tguk7A37HtArpjGDgrR+dd45K3bbIlBsTf3f+0KKNDktD5HHurTy
 mOKEzOLIs2v7zE0kqJWkVr/v+AWGUyGZzAAAA
X-Change-ID: 20261211-stmmac-rxc-clock-fix-p0-4ac6d30e98a8
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b211a79 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GSZ_aaFr9CW_KNNNJI0A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: RuSRt6pN0qE45Y-Vvaoawx_p3tXH2uax
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX4UYjlhXUuPlj
 Hn6CeBpwS6KRzt3mJQk7zJdX2Y97zFP+YgteDUA+r2Db558UlBSGGY0VCZ/HEig3VsLSTm6beSS
 Yfswvi+icx+Vr4oVlVM+ydKyqDkpeR2oSFXW4OwfMMftxSyFidlFT9fu6DUCc7Ea20cWH9c75YK
 m5er6rzhoQ6tORHunMedpqwNm8+m8RQJYYtlAjl+Nu473Xtpw/wTFzOvjRp9bqKqAPVF9Z3MqT9
 9jdjldh82ISeM1B3rebe0g0hfoB4bSp+l89YYrDQqbDhMrvApML1Y1+CNqR6wW79U5YBPN514bc
 3/1xbUFc9QeVG7Iik1Zs743aslZLgWnv/GIWRzmLQiHXo2ICQxD3HrhZFatcQKApQlYjN6PwaVu
 F8XaoiMWlYau0UaHVTQ8t2vU7HxnD0Gc+B4FYnNWXO+b9o5K3csdq5QV2JbeopRuxfXMfAR2dO/
 RbRt8qo2dIkchob/9zw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX/3GUvnThNw5b
 UlZCdb26XHUI3a+DkP/l7J8zn/ZLKDB44MP44n3o9XUOHNVe3/OCDn5PdsRRKiuYfH7olWcEDeE
 a/+6P9Clb1JmckyUND9Hz28CY9FBtY0=
X-Proofpoint-ORIG-GUID: RuSRt6pN0qE45Y-Vvaoawx_p3tXH2uax
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042

This is a preliminary series to fix MAC/DMA registers configuration
while RXC clock is gated. Please note EST and PTP configurations
are not fixed yet.

---
Changes in v3:
- Fix possible race between stmmac_suspend() and
  stmmac_set_rx_mode_async()
- Rely on stmmac_set_rx_mode() in stmmac selftests
- Move selftest changes in a dedicated patch
- Link to v2: https://lore.kernel.org/netdev/20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com/

Changes in v2:
- Fix rx filter selftests, including syncing rx_mode after the
  promiscuity change in the flow control test
- Drop Fixes tags: net-next preparatory work, not intended for stable
- Link to v1: https://lore.kernel.org/r/20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com

---
Lorenzo Bianconi (3):
      net: stmmac: implement ndo_set_rx_mode_async callback
      net: stmmac: selftests: program the RX filter synchronously
      net: stmmac: keep RXC running while accessing VLAN registers

 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 +++--
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +--
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 ++--
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 81 +++++++++++-----------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c |  8 +++
 9 files changed, 96 insertions(+), 69 deletions(-)
---
base-commit: 8985a8c567cbc71b6645b7c24dc20b5d1df8886e
change-id: 20261211-stmmac-rxc-clock-fix-p0-4ac6d30e98a8

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

