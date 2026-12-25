Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189188;
	b=2Z/rbG/JCwKynGNivm6/bITYBfihx0FB0dKtBaBHYkKo4N0XgMrct9NfwY3oiXDlt8S3
	 eP9gvYLZM3yXVR5a2vinKlfY+xVGWX/D9X5lykBI+6ObSXK1immlK5qtoUouWYO9HyqNr
	 Ib5BC/cPv1lHoZqqEAsd7qvwu2qV1bI7zpn7UxjFTGLj5ZYU9qJFADOEWXTE6yEGqpsz5
	 5AisbgcgtIipHJGtUceHaN6Avv9ZtnUI9mE6Ix8DTZm5Agzg2oziWkLhVJuTevL9wh+NG
	 FxVLl9a0JpUQcrANeRT9KyntWp42/WJPcQZXSbPY6Aq5AcelT6wxP9IbMjqFhAhBR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6XXEE0wrDcetqV7OAM55joEH/KgGH1y7OFeRYyTTlao=;
	b=3kEBoGZcVUxkFdzX9GbRyiehD+10jAs6/0q7cH7O9ra8eRWzq/cN4FKr37b/QsIX2+Tv
	 4e2334Ot7+AJziD6qdYNGg+N9KpMbFuJY366Wb7QIDTVyOQKyM1sM7hvZpISKgRAQEyDN
	 MAtKpXa5Xy0COx5aq8DUqT9UbegXZk1sEKPbIeZPnpODQd3l3zUt8lqqXp+o1JsJH3Wis
	 409zXv1ZYv7pxVdCpZRjQjCI55fV3a6HqTnMgj4cuRuNVhUqU9OZqtmOXj57IYO7NAENo
	 v63jqnraIkiCjyQZvgUEMcDuu3yYfp7ibjpjegTbOm73ZDzjEE8AM9Zg6woPt0dM35g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWiozThH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T5qNnS9H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6375606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6375606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWiozThH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T5qNnS9H
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP8680H731767
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:59:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6XXEE0wrDcetqV7OAM55jo
	EH/KgGH1y7OFeRYyTTlao=; b=OWiozThHLyJbrYv64kw/Sq17rLb455jt3aR+cr
	/XVcNgL4DwPLWALUrMNJFyeeqf6Kn5JYaGCzwtFVs4wbtNaoQI8874vK6kWC1Icy
	fEFmKZl4b+qjcGWNjHB3S2kFJk+4fWGl81VARpx4p0g0XshIaMvvlow0931sgaJY
	TxGe2h9rfg2UCVAdRDVavDH3iovGHcQF7BQ7zxirHZClVdm+rKPMwf3tT852L/1t
	7FmYew60RiKehRfa1ewusQp+rv+ipftgtjerilC3yOt9FmDiphnL+NC3WN7b9p/+
	4YEGjQO4Tfm3HQUfRF99en9dHRWTbSwt3i1eYcjaLlkhIoJw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wgbuq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:59:46 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso2815017b3a.3
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 00:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798189186; x=1798793986; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6XXEE0wrDcetqV7OAM55joEH/KgGH1y7OFeRYyTTlao=;
        b=T5qNnS9HLVes3ZyOuzYTqecsuLaT4+8iq3dmouMW789GmwN4QYip/MgWTgNKisFT2P
         5A90U+yKHzPwfa7iXyEWAZYiJf+nWLbir17xm0l38KYeKOY4j7YXMEigM4gBftCvdowp
         wkS2kOOXJH4sw0+BU24+USAWXy1Z83EHiegw45WPaEbfndCSa2DsM4V77YoDinVjxBE1
         x01DDOfPfoP23Norb9wPQ1O7OAsNN1qbQV8V2tUjIC5GSzIpjKWm++uCAa6ivEiweaAU
         ilwSr5YSETWvtR8Gwu/D2V3xcJm/UxGoLJfZXWPUtdBxOMQ7U8MQXvP1JKVxK4VNdNYg
         htCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189186; x=1798793986;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6XXEE0wrDcetqV7OAM55joEH/KgGH1y7OFeRYyTTlao=;
        b=S6ao60CusYO9Mx8Hy083pbbi718Nbqpb7fpevHlhI3fnTnvKtwfrbLVrPkV4Ke4wVU
         7nD4KhRnDZAcsmElFtlWIjVpDt5qKjL/MF0HC6VNwfQhgyx68IbnIu2w3sa0RFAZrFiO
         ti596zlJLMr8v5SY9zrwCW8KS6siwN5JB1Rk9UL3+jyGk1T8Vyo5ULt0a5f4oXgVfQbH
         rRfzomxmEP158VZOqSCRCgWs2IYb6enrdnIpyhfir9Q1iVX5p0EvQk/61qbMWi89TwwQ
         W5ErNlLL3u8mW/Q+uecNW8WRWo76J3xV2Rf3MYCrVaSg7r7HRjfg6XCSPjjPbMr+vg8a
         fQ3Q==
X-Gm-Message-State: AB4q+uF0u7RygGQTHjw2DOUja0E0qGlBePovWS7HO8DPRCqpni7NTIwu
	PPYH/NCX0Q9cOlmDKQamlv9CBqxcvCIPYwavwzgUEJZ/+6iPw0LAQ1RAyWyP+AgFPu3ymRFr53M
	HfX3lcEXEjfMG2HOdCACxzBdJJKxEsSap/Hml7x1xe3vGtf53oEM/xjVbgHY=
X-Gm-Gg: AZFdTZcc1ubCp9uVpzdyTDMtaHQ8SNlFsfN3qhEpDJEh+WDUj+QvPDmVUZ5wEDhsux+
	PH91VXuRlYBZyLu73kO8YCKa6hEp/AJj2E8GFl6WKK1lBsMW8bf3wDSTpIhiuyWpRp9W5Qw5mmu
	t3tFBvVL7+9sF+jV9vgmMZ30+L6jyp3rpZHAUUxZHpGTGUad29cBlbvZERBEVCsnxY5gSZzt8P5
	Yo8WYYFMXh2SPzW1lMMTt+fLEDhGH6FyGlSTL/KvSv2ATZekU5+KlG1Fe0GckgaiY9md3rWakif
	adHSU0EwaNFg6a1o/3YLLs9tDx845322wwjyq1/ZPYFdESac/MlRv6FCihwJD/hP118F/hhw2g0
	JJo9FrumIC1KhFS0tt5jcqlpfM3agT6MzPJaDc2JmjW2rJ1VtPlOsjc0yVEeWQfUKt4OTAtyaS+
	kbdjkTiwc5jHX5xNSt
X-Received: by 2002:a05:6a00:2ea3:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f274ba1d02mr9633772b3a.1.1798189186174;
        Fri, 25 Dec 2026 00:59:46 -0800 (PST)
X-Received: by 2002:a05:6a00:2ea3:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f274ba1d02mr9633732b3a.1.1798189185445;
        Fri, 25 Dec 2026 00:59:45 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm14546611b3a.12.2026.12.25.00.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:59:45 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 16:59:22 +0800
Subject: [PATCH net] net: stmmac: xgmac: add missing dma_rmb() after RX
 descriptor OWN check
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
Message-Id: <20261225-stmmac-fix-dma-own-v1-1-d09d20abf9f2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGkwLmsC/yWMyw6CMBBFf4XM2klkDA34K8ZFH6OMSYvpFDAh/
 DtVl+fenLOBchZWuDYbZF5EZUoV2lMDfrTpySihMtCZTEtEqCVG6/EhHwzR4rQm9GYIjs3g+u4
 CVXxnrvcveoPEBe7/UWf3Yl++Odj3AwiIlzF7AAAA
X-Change-ID: 20261222-stmmac-fix-dma-own-c69dbe69b853
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
        Rohan G Thomas <rohan.g.thomas@altera.com>,
        Jacob Keller <jacob.e.keller@intel.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, hongmei.xu@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        abhishek.chauhan@oss.qualcomm.com, stable@vger.kernel.org,
        Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798189179; l=2614;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=wIVqQONSFAjTq25fqTMmRwKz9CeFnZSLB7gulU7CEGI=;
 b=oMKTaHA/B3oRKLf8NNwWDgFXw08CWeA7Zv42sKq6PSIizEABRsr0npgQ81kNGuNPTqn94Hu1L
 VrN1XWg+fBVBtA/LH5PVt8EebeAeoJBzHny7Gc7vlbRCT6H1mJf8hMH
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: Gad5vLa7Et-mRl0JwWLVlz-6OmlT0XYD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNSBTYWx0ZWRfXzNjJXceuabee
 BrXDsGggbTBmvJ9SYgX0yrEzJRFGgpLhi38+lHbB3LGfr0IFDzdOlP9IcJW07Ccb0aaZ85CUCz9
 V3Xuwyj9AiXTF5h1rQMm4L+gzqraKcWIpIPnSQz/0UYt9AfNmfKZ4d/kMhI+WUSycrPbas7Ptq7
 kKOoo4GDdSFNmKa45jh5o6vd6nniq2c41TXyDV8AOH8QH7uPMBHeyNqqsZwUu2fdD+9a+WHwbxj
 mtkyBy5/+KIE9c5z1zgIqKShWXoLlCTVebz8OgKZSjKDreRgdpHPacdYJhQw0TuKj0+uh+YJnY+
 88OsRLaCHa5KktHNOqeChULKOAa700H1p4BFW6DDsPBvwX0LZ3jhH/OZUfC2hLvVsFxqdi+im28
 yXYUBeX5jZcQPPa/4Zb8xPxZd7IAP7KxCJkAVZWk5c8tosY5u8o8S9cNeV3mNZQOgK0IuCyJ3mc
 2GOrh1GvHkDZ0vP0PZA==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e3082 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FSO4RzhUsW31MTrQ83wA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: Gad5vLa7Et-mRl0JwWLVlz-6OmlT0XYD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNSBTYWx0ZWRfXyRfuJEl4yc5G
 wMKGszFufEycJuRmNYOr7F6JeQ65PQZoOMuzbQ8+e1QYW1D28Czk76Mz1EFs/BpU07Or6nIkwRW
 XVsRQ5La+hlnQ4OQGuubQVwp4sEQxCM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1011 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250035

dwxgmac2_get_rx_status() checks the OWN bit in RDES3 with no dma_rmb()
after it, and since commit 903db046d557 ("net: stmmac: xgmac: report
L3/L4 filter match count in ethtool stats") it also reads RDES2 before
the check. stmmac_rx() and stmmac_rx_zc() then read more words of the
descriptor, such as RDES1 and RDES2, and the packet data in the RX
buffer, without a dma_rmb() in between. Documentation/memory-barriers.txt
says "do not read data until we own descriptor", so these reads can
return stale data.

On SA8797P, IEEE 1722 audio stream tests showed corrupted frames that
were longer than expected on the receiver in about 1 out of 50 runs.
PCAPs on both ends showed that the frames were sent correctly and were
corrupted on the receive path.

Add a dma_rmb() after the OWN check and move the RDES2 read after it.
This also orders the reads done by the callers.

Tested on SA8797P with a downstream kernel, where the same dma_rmb()
fixed the corruption.

Fixes: 874dfb65a484 ("net: stmmac: Add descriptor related callbacks for XGMAC2")
Fixes: 903db046d557 ("net: stmmac: xgmac: report L3/L4 filter match count in ethtool stats")
Cc: stable@vger.kernel.org
Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
index c9231948dc33..f9dd0d2e667f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
@@ -27,10 +27,14 @@ static int dwxgmac2_get_rx_status(struct stmmac_extra_stats *x,
 				  struct dma_desc *p)
 {
 	u32 rdes3 = le32_to_cpu(p->des3);
-	u32 rdes2 = le32_to_cpu(p->des2);
+	u32 rdes2;
 
 	if (unlikely(rdes3 & XGMAC_RDES3_OWN))
 		return dma_own;
+
+	/* Make sure the other descriptor fields are read after the OWN bit. */
+	dma_rmb();
+
 	if (unlikely(rdes3 & XGMAC_RDES3_CTXT))
 		return discard_frame;
 	if (likely(!(rdes3 & XGMAC_RDES3_LD)))
@@ -38,6 +42,7 @@ static int dwxgmac2_get_rx_status(struct stmmac_extra_stats *x,
 	if (unlikely((rdes3 & XGMAC_RDES3_ES) && (rdes3 & XGMAC_RDES3_LD)))
 		return discard_frame;
 
+	rdes2 = le32_to_cpu(p->des2);
 	if (rdes2 & XGMAC_RDES2_L3FM)
 		x->l3_filter_match++;
 	if (rdes2 & XGMAC_RDES2_L4FM)

---
base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
change-id: 20261222-stmmac-fix-dma-own-c69dbe69b853

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>

