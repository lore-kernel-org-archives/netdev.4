Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543287;
	b=19HAZYXeRT9Jt/CcJOV6yCtrdvoqLMihMrm3PMkuie89r9v8fi7M0tD2ZQFYD+YAkn0m
	 981hzWgBafzEgnCDuu2DgcdjODpLy8cscp8U6Fl9g6ZB3MZKnq36KU2AQzYlK+4IQQl6n
	 D74aUzpI9nFsl2X86UYvlEfFLriWb6zTEFyAsT9oLV4fC3oyF5dBLqN0ae0lKBbNyF7ct
	 1C/VnvA96xBl9XcpOM4bRjfqAMY7gh8BZOHWYNY+ORYz/+SqZUiyVV5XY7TiTm4YWuHi/
	 RGEuOSw3ehgtAsJG0E7d22CEHwpsjaD5dV+xx/398byfPRlo38yoXwlriuxjtphDYhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543287;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1/Wmp5QpXKRyLYKMWzmZ8uyDLYWnEPWpcFCNzN0b/S0=;
	b=W5DSRvWYHQyVeogmvuICV9sOcu4Ir5xP5K+qeChRxiO0KwjiY1zw93zHHt69EiGauQvH
	 xpx8wlHA9CjLiDxLAdoRwW7/SCNxZr6ZfbPkBaeqoyaBXROpOhBtZhtnUk+AxPB2fQSoN
	 /zZrb8Kuc0TnnWDMW5Ed9z0F9HOSAN8ZPAp4uqS0SJEXYFBOmYeJxrE+mO4kPv7Cp0rXn
	 /8Bom0q9c0z/qHIKM/D7xNWkDjZ+sxp0cbY0PBAMjvz5AjdnD4jfM4A40WdraZ9qDeJkN
	 VQUwNoamhT+eRjnY5u+g+BZkyV6YChZRdqQLzAn5vlksfjmzi7Rh1GffpO9rNSjzeGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jqbryHbq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d1g8Vf3X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029CA606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jqbryHbq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d1g8Vf3X
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7krZR3742000
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:21:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1/Wmp5QpXKRyLYKMWzmZ8uyDLYWnEPWpcFCNzN0b/S0=; b=jqbryHbqXylRo/KO
	WCMYCDgQxF8txzQ6wVBlY+8p+saFsm+yiAdPyCczcGxi86mnwh9YCrG1Ec0MTIfe
	w1nKg9Z7gA4fB37U/fSWEVeyXA2RcMNznQN49kqMPO+XrZpDhR77sVPuytp5D18X
	sOxuFqIe3VVL+O3MUYBiglg5bM84z9SxIms+IOEcjgVvRHkpWHcbiOdQRqQgCR+3
	Eru6odx0tD98s8WD0Euul4utJ5R+/06wZiDVPjN/AaxS6JuZySY4rZVEfcDj/wNS
	EsPHNhuN3UaeeRuOyN7vWMkdP5/OgDZnEMd1pZA+ruSvCGw88QNFswqEkd9q515h
	0Em3ww==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn3qg4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:21:25 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f716ab12f6so76485235ad.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543285; x=1799148085; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/Wmp5QpXKRyLYKMWzmZ8uyDLYWnEPWpcFCNzN0b/S0=;
        b=d1g8Vf3X3kLt5pIYzMVP1fthJdGss888zURWjSvBWmte2NyXvzGBPUknCtW+KZgfUE
         Bw5JiLnQtyovhu9vHe90HQjsSILuAX9d7VK+QozLWUpL6M6boci9qVAnQx94dz8AN1nL
         dXEIu2DJ/rap2GJlZoajm3IaATbTVblZQEGKeqApIWonm43C7lB/MeQsdRfQa1yLL0Fd
         4shpQraH2LcBPPrqDpjWvmtMSvhE+AoJ77X6g86qZkooiuWLwwKvUm3yTJMeHEBGWfF3
         etOEDsveGugzRPPsL5bz8xZ+ybOQnU8TwxjfcVEoUF/NKfII7NM5WwJFeEASS/AsYUtU
         RWVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543285; x=1799148085;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/Wmp5QpXKRyLYKMWzmZ8uyDLYWnEPWpcFCNzN0b/S0=;
        b=rrQqw9XpX41J8hxmXbZhc91SxiyvXQ6W9yi/WYSVMnS2whnM6e8em7eq0AqXoFTfYz
         18Grp7RNFvAloHo9sku92DNs07CTSjf/+E9G3woA3AFzHgDplk38cnoJwSzwTSkwORwQ
         icP7oAOPOWkYd7AkTpSUSi8hjpxFPTyfnCjF7kzgAnSQodN2zcZLU7xfsXScTsXechyh
         U9eKihxbkmyu+EYNul/E0DwxucL1sQPStaeOwfjkyJa2ZFeCBcEyH2qvTl3MCeLbwEH8
         5uyUmMpK6+dMTVlA6kDFjv8W+btVPs+DXiNRAasJO6eXdPP12f+oryMdR2pxVj9lCd2s
         30zg==
X-Forwarded-Encrypted: i=1; AL+hErHWU6F7fILuTOHBmZIqN/ZY+bDyr+jorn5hVdkwDckE/GZJfB/VGOvnjITMHnpb2e8kQr0ltbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLNXv1/Exp0LtMiEXzeg+ubEg4t2I3XIrcrxQzaYFiNxNpLx0K
	FZeWZuAjCjRVGxJ+JkPudbSa+Px0U1NWnuhrL7WLT06fykN5GUoct4Ga8z7b+LtkvPDl2zc37vJ
	nGT/j+QEQSomdfrJqQNsxme7AkJ4wcR0F01zodqn1WNJnFjEn+uNfMua2c0E=
X-Gm-Gg: AZFdTZcotgVR2kI+UoJIwykXPQ5x48fOQIpiTT11r8CJuwzYkH+M/2qCi87QHDU/7Qr
	I3z4VDKVy64891WYBtV3/d8qZLmGQ8DY8uhUysnQAdaCzobA0lCKKj74hUW7+sFVU2eTEacsH7h
	UZdWyKkGwMWzgwENSRJm8owfHe4hVvrr0JyMCEvd3cxAxAUGuTN0NfOfx6M9Z7yEM9FjqyvqylY
	bROGdSgSVIoe9WewlATSPLWn0gn6daZ/wD/HFOAvbre4HadqxCdZm6ldmXf0ksF1fzzWA9u8uc8
	ccZ2+rfvxsoKNsECBoKNTqEeUnZ3SEuFqpaQr/cAJejbbXnHQYWQ6J8wyOKHZ0p+UfizdBFnKqk
	i19yjsXR7qqpOgankBeBmdFudqDy+gnigE7vxSzvHuDLcED+h+d7pD+xXQTOUeTtXo3ZDjGeJ+c
	3OSndiKiz1Ke1vgokD
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr190266235ad.43.1798543284740;
        Tue, 29 Dec 2026 03:21:24 -0800 (PST)
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr190266085ad.43.1798543284257;
        Tue, 29 Dec 2026 03:21:24 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7a4f45381sm113590845ad.14.2026.12.29.03.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:21:23 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:21:11 +0800
Subject: [PATCH net 1/2] net: stmmac: re-enable DMA IRQs after tc block
 setup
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
Message-Id: <20261229-stmmac_tc_fixup-v1-1-d3f8e69453ed@oss.qualcomm.com>
References: <20261229-stmmac_tc_fixup-v1-0-d3f8e69453ed@oss.qualcomm.com>
In-Reply-To: <20261229-stmmac_tc_fixup-v1-0-d3f8e69453ed@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Richard Cochran <richardcochran@gmail.com>
Cc: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798543275; l=1606;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=91MBvFvvHpYo9etZHoYC/0YhL48QBB1Gq9FTlfdTf1c=;
 b=CVyMQEsbmgrnbtjDDVSUau39kShopl1u4eMGp9GUJfPuIfR4NWmIEtizrYFTvl/tCtiBHz4uJ
 10QfFP0rOZsAq/DfaYP6rVrjPvv8EaF06k4mp378BbepB4gGDYznSnQ
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX2TYYnaWGLdCL
 yaAi9OgGNqiLgFj1hUpVZ/enUo7h8U/ewB9UNJKMZgXmuBh+mb9F2hzk9fUku2zIhidJ7sJvHr3
 blVVYmUpCqoP1Gtu63hKrpozyz7OCNpqyCT1VoS9d6Y9n0ECfjwkjon3G09YpQcT/bNwhpQAnLM
 us2SE2Fppjp3L+5rSaMXvJgiVzM+zl4h42eiaovpYhvHUeVwIdPRgr85pZuh0jAmwZfks3Yv03r
 L+h8vg/5jBuM1RK4DIhdlFuXpPn1DqfM4FHFNcSFILvL8YieORvuON4X+gcZVIgjIVBoUoqVGlz
 Cn7CQerkvCrErHCCojo2+De5CZ6OaQuO656JvCDEJ+zpUtbQ74lfezBW2gunfVdvyg+0NDtivV8
 YGHKX0Xit7Jout2U2Y8+uON3hMzXyW/s4cxwhPfn+JWFXr1WvPstEf4HE9lUfsh8uh3dAsrUlpU
 d30mVgMe1+ytyYAw5hw==
X-Proofpoint-GUID: PYu3Ps5ToZCMaB8TUuczIGkJs2AEcS1P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX/scnzJAU3/f3
 Jevb/UHIqWTYppy2d0KWavahpJ4sCHcaWupMIv8xhyNK0mO8B1iSIoxpyruPXjQAUNfuF5R1CCO
 rBusFHD8WuBIfnIuEDG5M5KSqZxQ6Mk=
X-Proofpoint-ORIG-GUID: PYu3Ps5ToZCMaB8TUuczIGkJs2AEcS1P
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b3397b5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=a_kFHQQ-FGFnWVu_IfQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290045

stmmac_setup_tc_block_cb() disables and re-enables all NAPI contexts
around tc offload programming. If an RX poll consumes its full budget
while napi_disable() is pending, __napi_poll() completes it via
napi_complete() and the driver never re-enables the DMA RX IRQ. After
napi_enable() nothing reschedules the poll, the RX ring fills and the
MAC FIFO overflows, leaving RX dead until the interface is reset.

This is easily triggered on a Qualcomm SA8797 SoC by adding/deleting a
tc flower filter in a loop while line-rate UDP traffic is received:
the RX channel is left with RIE/RBUE masked in DMA_CH_INT_EN, the ring
exhausted and mmc_rx_fifo_overflow incrementing on every incoming frame.

Re-enable all DMA channel interrupts after re-enabling the NAPI contexts
so any channel left masked by an interrupted poll gets its RX/TX IRQs
unmasked again.

Fixes: 4dbbe8dde848 ("net: stmmac: Add support for U32 TC filter using Flexible RX Parser")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 725479c0fdc6..afa5b9e0a495 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6639,6 +6639,7 @@ static int stmmac_setup_tc_block_cb(enum tc_setup_type type, void *type_data,
 	}
 
 	stmmac_enable_all_queues(priv);
+	stmmac_enable_all_dma_irq(priv);
 	return ret;
 }
 

-- 
2.34.1

