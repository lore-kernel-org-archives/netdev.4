Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324414;
	b=k6YRuB6qDBEzRWzb2f03jcjj1aEdQtAq4tZl53pixmDWZgnOpTtn7i27SvSmRq5E1PVZ
	 HzrZF1b2a6+RpgUzhQePQ08xTwxSOi1VL/p8zDY7YQDXx60TTRs7G8m2w+K6r9KpG3PyS
	 igsB59CfayFDJoIgZQHZB9uITzWOSF7QZ5ePUA1lQvxdjDhf3HYetDZ0oSNdLiIpU8SH3
	 Vi17RHKc+WOA6BWtmAWcPKNXi2XKPpa2/T3S+JSGBgy2cdMICYAaW3VNpdTeZpoC76D5O
	 4OhVIGntIAsnU/TTDJT7E5ZKtwWIXKg6lk1wqF41IHVPORxgMEgJj8wDQ2F5o+1erwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DTOlYo1BuyQtIF+c12CNBonoExMoovz2fOT1Uvg69fc=;
	b=y3XHdCbquhv8C4ZL1dUt9SrXjobaELGxcMUVbhAPrYnxg9jSkO9jRLu/3SkbjMnFIuj6
	 6sTSN24AMe2CeH5jn5mcOIbRygAeO8ocaQRJSFobPQjE3umQf3EMGwBPcHKdRh48r7gqM
	 tkvL0mE9XhlG+zFXKZq7ETCAZUIe1+tVSz6mXovLHOLSW8dnNOVcfuhPCf8yUejgWDZ9f
	 XNdZM5Jmg0nzYRagarQWQ+vj5GCqJ5+J1d/CioGDDvZ14gDezhrnlMhvPvYIhrFRvAOzw
	 UH1rbKUY7vfQZFPPi9pngblAphnhhWDlW4mvAiHhV/78c+UdLOq0x/V0zTsEuOzi/2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kiYPIt9U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FT918i2S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79174606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79174606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kiYPIt9U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FT918i2S
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5XtTB4029511
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DTOlYo1BuyQtIF+c12CNBo
	noExMoovz2fOT1Uvg69fc=; b=kiYPIt9UiNg3zDCMrawDJqk3hH9RG+2f/2fFmz
	M6T+n8n/YWt/6CDM6Q0QkpTvKlw9xC84nWJeKyvzJzD5iGK4WL76PJxHx1UMto0B
	tVTcp3mYM3JUEVBojTXtMQyiGAIGUidnzggpnw/OT2fju0qb4xNn9Ksmgj9dRlGa
	8eJLSMJ/fXloH/B1NeXWzmJh4BAraiQTHwXPGJcNfF7S/DwdLvcI7bQhVJpZHC1r
	MHVhiLJUVez2yc0IdIVU+c4cUNVal/++yLkd42GkZq1F1oQQwzoSIWWHZ9zZjvRe
	P8rPI84qJwargcK3StpWYUKOSIesANDqzF5YJXmFXlH2o09g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08qxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:46:53 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602505b32aso4485321cf.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324412; x=1797929212; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DTOlYo1BuyQtIF+c12CNBonoExMoovz2fOT1Uvg69fc=;
        b=FT918i2S6YxZVpjiWajlV0OajwnRx+S7WVKgmskLK6kOaJEVfRQ4I2HcJugGrHQmS8
         2P6QmkHlwJW4Y4vocfa2pzKbT8OKeffZjKo0tviaynEoeB5+35QajHPcwyxWLxZNnTzV
         13OH/MP1YxAbWfq3J8OyuU6TKEUeIskS7JVjJQ15OPcy0czEbBqbqXNPEGXHWhgN0uUW
         h/RnQBuJe5swDEFwyNlaEaT1KuUeBWgbXND35DMc5eXq/iJFmhGGrSn0adwwYIUrCHCZ
         o1ibUwb+UnhUfrUVtiogc3AyBSag+MxKgWr/JPNAWWpgxMACwkgsuL4vaFUeWU+z00ru
         c1fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324412; x=1797929212;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DTOlYo1BuyQtIF+c12CNBonoExMoovz2fOT1Uvg69fc=;
        b=dxT3dbK9NK8DL7Dk1pAuiVmDBdnA8qOucUEBgcFSixP1/Hdc588MjoalKltkSc8HI0
         jvGgVni/n9yejxvvd7KqpU4D/ToJd1K2z9yMYGPwdgiBGWi0cILPckfhmcS76i4livmj
         o0Q3+mO6mE87Hwg18xGCYWhTgn/6RMB0ZGaVLTSU5a8K1hwD6T9pcVVH0tC1LKEezff0
         bQ38xG5O7HxC3H82Wy2bg7sYn2pGn8jA5E3blWz7h6FBThIO/XxWq7qyvL5oJawZWAxy
         6h+FVFuQtCMwwGzH96V54l5DY/drLJ7bmLfgT7BJB1LlYOMKGgo9fca1eBflr/iE60Bg
         EBeA==
X-Gm-Message-State: APuU4Z/jQmMhOHjUuSDDi/7Wx10rIzqxgId9st6u/Ke3Rc5+tweZCcUx
	y0iVXv9vhP93S1gDbjKw1rCPiZLJzZgR8wmOpocaXFysEesw27dMlmcavrAn1v7od2ZU7HL7+DL
	2HYrMEu2OREMZ4HjLXbcGrT6jMN4PFBlFoH0htR43NzkBq/YhEcPucZJ2t30=
X-Gm-Gg: AZFdTZeOXobFFjbp8GK100KEjU69QBx13OmUPWSJX4a2JxEaTLuQ90F94AKBriuf+KT
	LfmmQlJEBwebRDXzVx9WKMc4CLNfYKm7L4PP7CNg7PcySmWOdtwmoVMsCny6pGU37tqZKGDHfZ+
	ZRKnl4LrQhQwhuD2KQWJd9j9shNZaXZ3z7S6hUgX+/Sde6qa4vGiHbauPkmAtZoeK9b5QCygNFd
	I3ZKiS8NHlSX0CVpvQgQNzOS8ttyvPMqww879pmeYrVglPu5RwjnxUIyusEFzUgFBFmB5MjOpZW
	u7XL04jHCWpA2L5LCBSKaBr/DQB0fPXNG09Ff0ykZYxvvIIzvzDFvBmD3+UduBfFotvUdd3LkMY
	hoVLYD3fOqXiIJFgSuVHhm5o7t/gqjJNyDkkeg8mFc5/rO258GPvZtz4fFwR0+ApdMdGaFSyuTq
	0=
X-Received: by 2002:a05:622a:8c5:b0:560:2aa9:f7c5 with SMTP id d75a77b69052e-5602aa9faf0mr63810531cf.36.1797324412141;
        Tue, 15 Dec 2026 00:46:52 -0800 (PST)
X-Received: by 2002:a05:622a:8c5:b0:560:2aa9:f7c5 with SMTP id d75a77b69052e-5602aa9faf0mr63810351cf.36.1797324411513;
        Tue, 15 Dec 2026 00:46:51 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69f4sm2176137f8f.34.2026.12.15.00.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:46:50 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:46:23 +0100
Subject: [PATCH net v3] net: stmmac: bound XDP TX buffers to the descriptor
 length limits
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
Message-Id: <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNSwrDIBRA0a3IG8fgMz+aUfdRihg1rVBjqkZSQ
 vZeyKiDlo4vnLtBNMGaCD3ZIJhso/UT9KQqCKi7nG6GWg09Ac54i5x1NCbnpBKrnkVaxTI5OYv
 RrlR1gxzb6sQGbKAgMAcz2vWQLzCZBNeCwN3G5MPruGU80l84I0XKWux4rXXd8vrsYyyfi3wo7
 1ypvDvozD84ZL85TpFqNlZKN7oxg/nC7fv+BmIS5+AZAQAA
X-Change-ID: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX6sOiRrNYhgeq
 IQXbKq9zALpKnWAbtURZby0Hip3ARLyoq0jgBRYdGQYa7a3up+HP62Xw0wxKHKZ5U8RWyUxkSg1
 w5WM1QRt3qLL+P85KAHDFWS2JtUoepyvuXLAIbe31YIf6obDZF/YxBXI7XwOy5jaxMUAzsUrxMQ
 UfgwOJbpOia4BkkDecdXZzh8JTinSjf4VxjWK5pZ19y43N3Ns3dGZYeUw0SZQyCbUu1WTPDfrKK
 FxBXSjKugWtlK6dJoGLhyq6J/7iM8XkXsLteKAd8z/biUD/yB3RmKkGznk+/qiHdF2nGDUFbIn1
 ujtJU7wSsv39MvK523r2cBhAFlWH37j9+ssrK0i1ykufBHCTtv9jKk35hy4e9BxPqgDPc5KYBiU
 5oh2C//7wR2r2zIVfhLKcQVlYSfDHE031u8g6IId6OeULJ6m+tsYZ7XasCG5Qd+7PLK1u8duyTX
 fnORKnEqc0i9RGzSCGg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20fe7d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=B-hbbbUf9gRVdXzWTMgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX7YGL9JTGDwAx
 G14Lau8U7Dut79Azm71UnY/uHjBDE2SdHChT4YD/mVrhK4TaKweC6dJaAlCBDRFgrf5InA1yi4a
 Ge396zTX0x6Oow9W2/q6vlsJU2wymnc=
X-Proofpoint-ORIG-GUID: feuNSvW-FwqT1fd78y6lHvnyEH0dFUcI
X-Proofpoint-GUID: feuNSvW-FwqT1fd78y6lHvnyEH0dFUcI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

The XDP TX path programs each buffer into a single TX descriptor and
stores its length in the buffer1 length field. The width of that field,
and whether a second buffer is usable, depends on the descriptor type and
DMA mode:

 - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
 - Legacy enhanced descriptors use 13 bits in chain mode, capped at
   BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is split
   into buffer1/buffer2, but the XDP path never programs des3 (the buffer2
   DMA address), so the DMA would read buffer2 from a stale or zero
   address.
 - Legacy normal descriptors only have 11 bits (TDES1_BUFFER1_SIZE_MASK),
   and ring mode has the same buffer2 problem.

stmmac_xdp_xmit_xdpf() does not enforce these limits, so lengths that are
too large are silently truncated (chain mode, GMAC4/XGMAC) or
misprogrammed (ring mode). An XDP_TX program can grow a frame with
bpf_xdp_adjust_tail() up to the RX page size, which exceeds the
normal-descriptor limit with 4K pages and every limit with 64K pages.
A devmap egress program can grow the head of a redirected frame the same
way, up to the source device's frame size, after the MTU check in
xdp_ok_fwd_dev() has already run.

Check the head and every fragment against the maximum buffer length for
the current descriptor setup. If one does not fit, drop the frame and
roll back the descriptors already programmed. For normal descriptors, cap
the length at min(BUF_SIZE_2KiB, TDES1_BUFFER1_SIZE_MASK), so the limit
stays within the field and the ring-mode buffer1 split threshold whether
or not BUF_SIZE_2KiB is aligned to the bus width. On GMAC4/XGMAC, also
reject frames whose total length does not fit in the 15-bit TDES3
packet-size field, as a defensive check.

This patch only fixes the XDP_TX and ndo_xdp_xmit paths handled by
stmmac_xdp_xmit_xdpf() (page_pool backed XDP_TX and redirected
xdp_frames). The AF_XDP zero-copy TX path, stmmac_xdp_xmit_zc(), is not
covered and will be addressed separately.

Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
Fixes: 8b278a5b69a2 ("net: stmmac: Add support for XDP_REDIRECT action")
Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX side")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
Changes in v3:
- Drop XSK fix for the moment.
- Link to v2: https://lore.kernel.org/r/20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com

Changes in v2:
- Add missing TX max buffer length check in AF_XDP path.
- Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 36 +++++++++++++++++++++--
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..150be5492e39 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -82,6 +82,9 @@ MODULE_PARM_DESC(phyaddr, "Physical device address");
 
 #define STMMAC_TX_THRESH(x)	((x)->dma_conf.dma_tx_size / 4)
 
+/* Maximum frame length encoded in the TDES3 packet size field (GMAC4/XGMAC) */
+#define STMMAC_TX_MAX_FRAME_LEN	GENMASK(14, 0)
+
 /* Limit to make sure XDP TX and slow path can coexist */
 #define STMMAC_XSK_TX_BUDGET_MAX	256
 #define STMMAC_TX_XSK_AVAIL		16
@@ -5294,19 +5297,31 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
 	return plen > len ? plen - len : 0;
 }
 
+static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
+{
+	if (dwmac_is_xmac(priv->plat->core_type))
+		return BUF_SIZE_16KiB;
+
+	if (!priv->plat->enh_desc)
+		return min_t(int, BUF_SIZE_2KiB, TDES1_BUFFER1_SIZE_MASK);
+
+	return priv->descriptor_mode == STMMAC_RING_MODE ? BUF_SIZE_4KiB
+							 : BUF_SIZE_8KiB;
+}
+
 static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 				struct xdp_frame *xdpf, bool dma_map)
 {
 	struct skb_shared_info *sinfo = xdp_get_shared_info_from_frame(xdpf);
 	struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[queue];
 	bool csum = !priv->plat->tx_queues_cfg[queue].coe_unsupported;
+	int i = 0, max_buf_len = stmmac_xdp_max_buf_len(priv);
 	unsigned int txq_thr = STMMAC_TX_THRESH(priv);
 	unsigned int first_entry = tx_q->cur_tx;
 	unsigned int entry = tx_q->cur_tx;
 	unsigned int num_frames = 1;
 	struct dma_desc *desc;
 	u32 tx_coal;
-	int i = 0;
 
 	if (unlikely(xdp_frame_has_frags(xdpf)))
 		num_frames += sinfo->nr_frags;
@@ -5321,6 +5336,18 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		return STMMAC_XDP_CONSUMED;
 	}
 
+	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
+	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
+	 * This cannot overflow today: XDP_TX frames are linear and the frags
+	 * of redirected frames are bounded by the MTU in xdp_ok_fwd_dev(),
+	 * so with the head capped by the per-buffer check below the total
+	 * always fits. Keep it as a defensive check in case larger
+	 * multi-buffer frames become possible.
+	 */
+	if (dwmac_is_xmac(priv->plat->core_type) &&
+	    xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN)
+		return STMMAC_XDP_CONSUMED;
+
 	/* Disable TX checksum offload for jumbo frames on cores where
 	 * checksum insertion is broken for oversized frames, matching the
 	 * stmmac_fix_features() workaround used by the skb path.
@@ -5336,6 +5363,9 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		enum stmmac_txbuf_type buf_type;
 		dma_addr_t dma_addr;
 
+		if (len > max_buf_len)
+			goto error_drop;
+
 		desc = stmmac_get_tx_desc(priv, tx_q, entry);
 		if (dma_map) {
 			if (frag)
@@ -5347,7 +5377,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 							  xdpf->data, len,
 							  DMA_TO_DEVICE);
 			if (dma_mapping_error(priv->device, dma_addr))
-				goto error_dma_unmap;
+				goto error_drop;
 
 			buf_type = STMMAC_TXBUF_T_XDP_NDO;
 		} else {
@@ -5407,7 +5437,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 
 	return STMMAC_XDP_TX;
 
-error_dma_unmap:
+error_drop:
 	while (first_entry != entry) {
 		desc = stmmac_get_tx_desc(priv, tx_q, first_entry);
 		stmmac_release_tx_desc(priv, desc, priv->descriptor_mode);

---
base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
change-id: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

