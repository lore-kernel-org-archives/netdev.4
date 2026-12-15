Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331581;
	b=Y/l6ZXDULCEgEOPINkzeGJP79ulTWvaQpIsmLXL3IcN7Rl1Atz0VOONMUKywepTxauIr
	 UdBL/2y2MxDuC1SNLhdytqTWDJtOC+hUBfJzWtpisD6tM7UIz0KIFUCpQrrBc+xpZNSdC
	 OtYpKxr7O0FkNAHKBqS8/cX9Y4RiIT8deT/TEHRBUq+QiGQ+zCQQ8GNbYZKs+2tRVdmLT
	 3Bd9HjHcY/OUFZ1a2dwII47d203XCYp9Wn4xKgeA3Gw6q1R4yjja8DEH1NHTLQTyOmcvk
	 QM4yDRVOaWij/0WICsjf4RggUrMD0CK28qUwVPTIBvs/QN0Ncv51UeJy41Ui5zl32LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=;
	b=gKUJMWKAy6MFY7Q1NmC4VZFmCiUqj5en21RTIk7dQkWFTLITt1FksVfmzSYQTlgPgy83
	 MPp4jUyrVZTnBuVaZVY8uid6zxoasQlPUnxMoXxMiLDDkJTBJf9oGSl0qMwyr5+cLEW6j
	 4ehFPW/5A65KkeJy+HjzmIa4H1XXgG7i+Zfw5BkPlo5bx5Y9B4lNoYDEQnKtFwR583RCj
	 zfv5MXd+3fQ/UZHk9iWkIM4jmzA27DiSQsti1u2gbAQd+1+JZJEbls9Enkvpl0ACXEoN3
	 VKJDlLt9bc6/Vcnn+pvkXFpUsdTN/P/ZpE66JqR24ytttRSw43wW3f2qkRYOxWAXewA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZMjGKNZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqlmh5EE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5AE606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C5AE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZMjGKNZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqlmh5EE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U7wt2434273
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:46:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=; b=DZMjGKNZt36WWk9M
	pY1UH1ynhlzsL/fHVg/11JtzJUYPLk7vLWKtSEYt8tL07yo8yvZF2H+BNoaEUj3o
	9HUZeu8AhIiMNuV0+tttCnII44xObycsENFFz17rQpSZopE5zwjft5S4xHXtfFkI
	mz6Fu2JL/AY+m22AKbQSVcvwyuklsK55p9v4VanFj0lEXiMyi55iDvLIrqdOkgdv
	IgNM1fdOtmslSY62ogxOcTO7kPEu7zFVSz8zJmAstPaYxfSIXL0Zbcd/MbjJA1TV
	SLCdUD4vzn03ISFsH+MQ8G40U7tCHnk5URaIBpR4n5ZjdzA8avsXIC2zXY1bdWD6
	Uqh4ww==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0wp0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:46:20 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc4149b885so363709137.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331579; x=1797936379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=;
        b=kqlmh5EESnG/ZKXiJG5U3KONEuGCFzgAJZrP0gd2TC1CyZaSxu3B1KnPX19d/y9Q7A
         w/aNoq30NSk/kMJ8sAyJ70isq0JJmr2zNdIbmzSil6zA9G6zeVlj0iXJaJsXxP1m249M
         5wgPfUvOhhJhdoLMR2ZDfOhQor9UkBUC3XB0tocPIqurT92EyIAEuKfAahuA9rKvdiza
         Il5S7qPU27Qp0lctCOm/rBvxyUJRgNzNYEF7TDHyoYps3XZ5uwJ6d6VM7erZ8R9/gIs3
         ZsLlB4/fW1yq06tXAewa3vkbmAta3jnAM+uJSZ211Jtbb3Y26fOt/neLn1MF0nfhCthS
         E2Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331579; x=1797936379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=;
        b=2Ri4jKXIINAabK/nvlmtGgnK8/lj40pj+N8X4toHLzdBNbBy9/lqmeWV7es7fAbka/
         1n3t/tH0B6j4XEyRsPIWVyuLowZj1hcZ2wqMoiDQKHZ5813VcFY8iQUKcQWqUfdVcrv/
         I7xfygeBkISYHBYEYPb4ZoXaeQpTjLytumjSEbEyg1oAgdMigIKeLIqwZi2fPV7lwOwJ
         M6voYm0Tg3cyRrbu8mYJ91SToP6Bv4thFMzC/hIAiSD1FWOd3KZm/RoWkuCNHoAp3C2n
         ZIPFKO1rpoUGLuEOJt9BozbegB9iqCI7G1LnMFRF4p2goXjPxsRCxKI5XJxOjmk3vzXV
         5X1A==
X-Gm-Message-State: AB4q+uH9FAXErYWBeRDsuGaqvogJfPhU1HS/MFgNqryz04KooRUax59w
	ZOzEFS03x4RRLnuODKZ5r30kpwFGXioCsk/MkFO8HdlxiRAN4qphrMf4AtyxYmUrsIUdjXnZF73
	ZV39CSS3V4FtrMTS1ctijvkiG32g1GASHpsm9sbraJWHhmqHY5bkwGHysBSc=
X-Gm-Gg: AZFdTZfLWpgXI3sSEfQWa34qgMG2mlNqLt+VxIkNaL1QBE5jvEbZN4u0JwM32fKQyoT
	GQhMweTvQNPc0W47ewcgAil11hHW5XdgSlA4sJ/+8R5gdF0WuVYfR1aWDqx6Kc7Vum+2RGxmw81
	v6yZE06AE1NWuCRuKvjqr6ZurA9DWbt4Sg6FICuWVtOZqCx4NipE9WRPGDh1Wqtt2wo4a3EIcoC
	UjpvalWKydRzZjx3fkdhVFKDGt7nmHW/zMvJ5lK+24jCV6Y0v2j/oegNSOIEe1X3N9+2p6rshXZ
	KK8eqekzSaDJsuOiomVCzOXu7EM1w6flGardIcFQBWRNh9uvtgb2UDROYnSqUX5ZPNncMFjXJfd
	qU5b7whK+53FtSfgroFM7GCTQ1oT/72s0XdY9ppx2aBFxDbONiyIS7oj6ps+NVe7Hs89ymQeVoo
	E=
X-Received: by 2002:a05:6102:f82:b0:7db:142f:23a5 with SMTP id ada2fe7eead31-7db8e1b1131mr4454013137.33.1797331579442;
        Tue, 15 Dec 2026 02:46:19 -0800 (PST)
X-Received: by 2002:a05:6102:f82:b0:7db:142f:23a5 with SMTP id ada2fe7eead31-7db8e1b1131mr4454001137.33.1797331578949;
        Tue, 15 Dec 2026 02:46:18 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e51e8a1sm2896496f8f.17.2026.12.15.02.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:46:18 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:46:02 +0100
Subject: [PATCH net-next v3 2/3] net: stmmac: selftests: program the RX
 filter synchronously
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
Message-Id: <20261215-stmmac-rxc-clock-fix-p0-v3-2-1abd8c0394ad@oss.qualcomm.com>
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
In-Reply-To: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXzK6VbS0lsrTg
 b7pdQ/Wz2KVad4pJJDAbZuVM9BUj+15z1FhXb/tHsGf/SH63KQmZ0Yf8jig9Rm720TdR8JP2uj2
 pYJNxS4+MR6errg3H4+bJsVcQpNEwfo=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b211a7c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=RlGpcuvizu8YOXPi07cA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: 3aeJPix6Fr0Rxh6ksGdaiIs909T8iHDK
X-Proofpoint-GUID: 3aeJPix6Fr0Rxh6ksGdaiIs909T8iHDK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX08X2PoIT/PTw
 qH9vWpgJ9WEkdIWR+EXnmDP6QqEyiTvJJ5Gk8/4UCDNguNoaa+fAR1GGb+oIp7lefPQJ08h1Cub
 YhJR0CKEWN33ddP7i8e0FPknrMmf6w/khXwhgtaUyoE+KKyRTnQKCMdOGzr2hpO8kyvJiZ3IgKr
 LyxlAeyl18D82pgEj9iZFyvRQyIBAhAGcW0wKJGgeGcilUyISZx1kYbEv70OJrYL4i8JuGJP+gW
 /9eCwtCXtJX7o3q6a8bZ+2PNDZNxwA/aU68GJy9TPmG2SvLhl7XeXZ4/Tco2aKlH92nODMh2OK7
 lFz8qy/amPRTbZj6ApQ2et/mxd6nO8UdpVM/wQ+51Jtrq29SNQKACMPsRCf6ue1DI1DBM3b/6xi
 Mt1ZLVtyAB1jThrtV9q3tNYOpxIxzOPOCC6rIhfHjq24PCSA1JiL4dCQi6XY7b70jdsS3XAwLQ3
 4SOYKWRKDzW0Vc2kaWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

After the switch to ndo_set_rx_mode_async(), the rx-mode update triggered
by dev_{uc,mc}_{add,del}() is deferred to the netdev work, which runs
under RTNL. The selftests run with RTNL held (ethtool -t), so the
deferred update cannot run before the loopback checks: the MAC filter
tests (hfilt, pfilt, mcfilt and ucfilt) time out, and an address removed
in a test cleanup stays in the hardware filter for the following tests.
The flowctrl test is not affected, since dev_set_promiscuity() already
programs the filter synchronously.

Make stmmac_set_rx_mode() non-static and call it after each address list
change, so the hardware filter is up to date before the loopback checks
and before the next test runs. RTNL is already held by the ethtool core,
as stmmac_set_rx_mode() requires. The rx-mode update queued by the core
still runs once RTNL is released and reprograms the same filter, which
is harmless.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h           | 1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c      | 2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 8 ++++++++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index db5d144adbc9..d682c5dc3d83 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -425,6 +425,7 @@ int stmmac_get_phy_intf_sel(phy_interface_t interface);
 int stmmac_resume(struct device *dev);
 int stmmac_suspend(struct device *dev);
 void stmmac_dvr_remove(struct device *dev);
+void stmmac_set_rx_mode(struct net_device *dev);
 int stmmac_dvr_probe(struct device *device,
 		     struct plat_stmmacenet_data *plat_dat,
 		     struct stmmac_resources *res);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 10ad63211c1e..38d34d6d47d8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6341,7 +6341,7 @@ static int stmmac_set_rx_mode_async(struct net_device *dev,
 	return 0;
 }
 
-static void stmmac_set_rx_mode(struct net_device *dev)
+void stmmac_set_rx_mode(struct net_device *dev)
 {
 	struct stmmac_priv *priv = netdev_priv(dev);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
index df696e2c1528..4e07752ea9e2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
@@ -621,6 +621,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = gd_addr;
 
 	/* Shall receive packet */
@@ -636,6 +637,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_mc_del(priv->dev, gd_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 
@@ -665,6 +667,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = gd_addr;
 
 	/* Shall receive packet */
@@ -680,6 +683,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_uc_del(priv->dev, gd_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 
@@ -711,6 +715,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = uc_addr;
 
 	/* Shall receive packet */
@@ -726,6 +731,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_uc_del(priv->dev, uc_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 
@@ -757,6 +763,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = mc_addr;
 
 	/* Shall receive packet */
@@ -772,6 +779,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_mc_del(priv->dev, mc_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 

-- 
2.56.1

