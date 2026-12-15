Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331583;
	b=WqCcHLmgIS1T6bWD1kb+aSrDjXGAjkzwnLe5h5THxVm2rdchOAY2b0GHspWi+ahIdh/4
	 a+BGeJBUcrVKtIuK+Td8/yffcwNqkxwwXFeq1PHGuzCn/AUXgcDss9bi3/97BQbkkVKdR
	 YGqrjaxCgQhT2TxCsKUJcDQJO+aotUt2aHz2XBCqVNJBIzjbPJ1pJ4KdDxoejtxvKm5mI
	 IDcGuxz3rw5nojCukovZVqeVa4FBEv82cO+y01Rh4aTHEf+CgZyMS9FDOSpYjaByaWrpl
	 xElKMZkaqr85vLu0mkgJKhfvuWBM9+ul5TwwSwTwJfHP86vRVK9xzdHYffwontD41Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=;
	b=y1rgFUUV3dp8VZueymaajL6iDCH6fnguIsuo3lrs95swS1Dxsv8v80BCMHyCg5JBxheZ
	 MIHEwu2AFNewuYKCwPSMF2siVth6H2MyL+MrO7qU6r5bCUDZT9Ujl9+0f01qUEY0/oogN
	 smmqHM4pUMmxnt0WaNrqThIzgOF7OJ2QnptpAYGmY74hpRJ5Ae51CVqkrRzx8QkbHK2K7
	 gixqRlGRUVM/7TvvUo0soD/zU1KAjleobsVOdNramOIDLpL8fch/jY++k3d0CoblnbF+j
	 R1vnuixIMLv5y4la/xz3FAEk/1XQ9xdC98+BbDdPoaExon11OsbTprUKJbMl10cjCPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wwrcjy8b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+NAC0jg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B45B606A327
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B45B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wwrcjy8b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+NAC0jg
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xmNl4125710
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=; b=Wwrcjy8bd5A4aMIt
	fs9vBWWrGu8lja6+iRdRy0Ps414jh9hk5g7DGK8xcT4HFZp1UN2l5SXyUszPVgZp
	UPGZ6i7pDJXx0mHqZa2kbBZNQQ03IO3aDwka26XN2LWqhiagvMffqGJtQvJn1ekh
	xLoZZFDQlfXTpqYJ+ZGRwT3hXyeCpH0GWELcmUE6GEhiDmTbIRpuTCzVEyyQOGiP
	X4alfzeBrIemDzRcSxGmOk5zyrpv7pE8hIH3yl8hMz00mW5RZgBPB6Cf4Nj81r+Z
	ykjpbI27DdiSwBe60I3Hvvj+obVDcS2f7c5o6p9/UTDeHCGOM02+Lspp/+llmf6D
	GM1Clg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2atb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:46:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363b06bcb2so9108251cf.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331581; x=1797936381; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=;
        b=L+NAC0jgQaUXNTdFlIeuAb7pKjtqcVlFfqsPtvmdqJwe2Ed6wV3/fRpbG+9NU1bJ0z
         wTMu8KSOocMJn+IOj4aDkg8xMCUCLqllsVoXQauQDI1J6Ux3nd/yKRW389USxPfTlmex
         vatmZUjxNh7FGLZIs3fogWWUguz+hmztI4biEmvnuRNyTi+qLFBhEosmb6NaN1Zd2tQg
         PDFS1/3RhUTM6hzAc42TpVQpWdRVI8l0XwKHiS6Xb4JgYCAPoNVsW7BU+2/aQUlJD26R
         wTKxJAyiujoxxW2S2o/gGdjDUw8jefchV/0IZ8MQpLofUm+LbYTgBbi72bOgPQJmOAHg
         xxNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331581; x=1797936381;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=;
        b=RBAFVoGoPtvQAE8DQu5ivtajVEIsUZxYJkMdYQcXD+La5T8S7JdIjmZGxxJSxgGrDr
         JmChy2wfvOo/zblK6/ETM5hmWEnX+1wHwWMH5Gh7/S0/laBDUzQ8cTu43yFbb3n0oOi4
         bhp8X+ZqHe0tZGq7KMcjZ97rE8iMdZQ8UD51V1JlvOrKU1Tcl+vaFzuUoCsJvHXI1iHT
         h7ylxCoTfQ2lRNhBsFBWWqXwmhpytBG64+pjdEHDMkFdspHucleYOsXzGXwlgVLdwyWA
         M7j332VzgPK6gTzgD2Wr2NtrgQqDrcrr/UHx7DXfeVHAggai2aiZOK2DfMCWIxehK2mK
         AT2w==
X-Gm-Message-State: APuU4Z9HELHtXAz0nPtnCrl9qrPx5hLfO/imSQWBjQIEzQL35tlKLoi3
	Ui6K7XJAuloxiYpklzQ1r5PKCczg7/rKQRyrB4vthewrKR3Ssk/MfaPpxlAc9qb+hOKCGa6Kmy/
	MmqhVoQrBCJvNZ6AWAxFeA6V89Y1c8sbIGzcKvFApAzIJ6qNtffXwJdwh+hw=
X-Gm-Gg: AZFdTZd8yRNqLBWT9a21ONMwdjhCZVrED+l1kpdisSMpb29tU737eHVgwikb0E9T04x
	ndlVEJTf+XdPg7VJEWjmQX4T9ftE4mSJHvK2PCl4HZOFaZqIIeDD/07J8TpdC2w0NcPITm+4dOp
	stxUAcZm7pqANzApUzbMb+PFp63NTzfzTJ5a52IKcvx7tacQd+U2Ug5H0e8/SbWbUHkibxRsVZv
	J3zWy5fFOsugqVfTIx34PfSqWtvhkx6hOb/qnfSIFuUnim92OCG4nezfobIKpni8y4wH/ohUjga
	8MXn6+phNBfkArVV3hjKfal2W41mAbh5QgqegxsC9vl4Z9Q8BQlNk4gJmOyRYaMU83SDLzoPPl5
	7rXEESZk25t/inuPfLouAn+2WS72U+CpBoiH+6Wh90hxdvpl4yx4+0KBcnhNFYZQx8ZkXSuZyGN
	A=
X-Received: by 2002:ac8:5f0b:0:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-5602fe0f227mr40043181cf.62.1797331581208;
        Tue, 15 Dec 2026 02:46:21 -0800 (PST)
X-Received: by 2002:ac8:5f0b:0:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-5602fe0f227mr40042641cf.62.1797331580594;
        Tue, 15 Dec 2026 02:46:20 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm63112065e9.14.2026.12.15.02.46.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:46:19 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:46:03 +0100
Subject: [PATCH net-next v3 3/3] net: stmmac: keep RXC running while
 accessing VLAN registers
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
Message-Id: <20261215-stmmac-rxc-clock-fix-p0-v3-3-1abd8c0394ad@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b211a7e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=tbja9Ao7gvFCYPBMrzIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 9znTBD7TOZoaZjJBmbBcNF4zw9ntOXw_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX6lpQqAiuKW6x
 y43W3JpwRmi8zZ56fjwyzEj6FhZvFgvdG0c/B2i59phGnq/yZzEAQjYPGJMQiEC5kG01gDmAtua
 9fmXKoXp2riJdpVArA/18kbLt8SdMuLtVawU89tPJ91CiO5kQb7UqQFgxU9SebIsqcWoVfS7MvZ
 QIk1AMhI0Q9rj6dME3IGF4ripzspBktu/IH9xUKKqcvqf2LHhQruFbyZjhvtqgtam8Pfi3KfL1e
 JviqXqF9k44LXQoMbAw3X3OjckoMvLITKx6saGlJecc6xjWQD52eOrd2255m/opNcNFogjIzlsC
 iUNe88TYIE9+zsaMZI5sxH2ygj7qj553xS61VLx+L1nCR/s+pon2faUIGOFSp6smCNuHtstt+LJ
 YN90iBe2YnwoyIrCczLi6753q2LFntkx1Nb4GjjFbi7gPo8yV20ALwVUOJ4wSAV9DBGLwLWSOSy
 XVO0AprTIX4shd1c6hQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX/fGwe+ZsG6w8
 tgESsDgeR+hiojCdgPT6QjH7c3WWd1OOWwaE9trjiezSAt0XH6Hu8lsryxJwE621UA1mTaWIMrc
 3D883otesUaETPz4vm3XcAKQxaUug6E=
X-Proofpoint-ORIG-GUID: 9znTBD7TOZoaZjJBmbBcNF4zw9ntOXw_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042

The DesignWare MAC needs the receive clock to be running when the VLAN
filter registers (MAC_VLAN_Tag_Filter, MAC_VLAN_Hash_Table and
MAC_VLAN_Tag) are accessed. If the PHY stops RXC during EEE LPI, a VLAN
add or delete issued at that point can time out and leave the hardware
filter out of sync with the software VLAN state.

This is currently worked around by commit c171e679ee66 ("net: stmmac:
Disable EEE RX clock stop when VLAN is enabled"), which disables EEE RX
clock stop whenever VLAN features are present. That keeps the receive
clock running, but it also prevents EEE from saving power on links with
VLAN enabled. We want to remove that workaround and instead keep RXC
running only for the register accesses that need it.

That commit states that VLAN add/delete may be invoked with bottom halves
disabled. On the current tree this is not the case: ndo_vlan_rx_add_vid()
and ndo_vlan_rx_kill_vid() are only reached via vlan_vid_add()/
vlan_vid_del() and the NETDEV_{C,S}VLAN_FILTER_{PUSH,DROP}_INFO
notifiers, all of which run in process context under RTNL (vlan_vid_add()
and vlan_vid_del() assert it), and the stmmac callbacks already call
pm_runtime_resume_and_get(), which may sleep. The PHY RXC clock-stop can
therefore be blocked there with phylink_rx_clk_stop_block()/unblock().

Block clock-stop around the VLAN hash update, the per-VID filter
programming in stmmac_vlan_rx_add_vid()/kill_vid() and the restore done
from open/resume. Also hold a single block across the whole
stmmac_hw_setup() so that its VLAN, RX parser and RSS register writes are
covered, instead of the two narrow windows around the DMA reset and the
VLAN mode setup, and route its error paths through a single unblock
label.

The VLAN workaround in stmmac_phylink_setup() is still in place, so with
CONFIG_VLAN_8021Q enabled the new guards have no effect on the PHY yet.
With CONFIG_VLAN_8021Q disabled the workaround never triggers, because
the VLAN features are not set, and EEE RX clock stop is enabled on
platforms without STMMAC_FLAG_RX_CLK_RUNS_IN_LPI. There, the VLAN guards
are still no-ops: the add/kill callbacks are not reached and
stmmac_vlan_restore() returns early. Widening the stmmac_hw_setup()
window does change behaviour, though. RXC is now kept running for the
whole hardware setup, including core init, MTL/RSS, RX parser, MMC and
TSO/SPH/TBS setup, instead of only around the DMA reset and the VLAN
mode setup, and the PHY clock-stop setting is toggled once per setup
instead of twice.

The workaround can be removed once the remaining RXC-sensitive paths
(e.g. stmmac_set_rxfh() and tc_config_knode()) are guarded as well.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 39 +++++++++++------------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 38d34d6d47d8..951ff618d1a9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3771,15 +3771,13 @@ static int stmmac_hw_setup(struct net_device *dev)
 	/* DMA initialization and SW reset */
 	ret = stmmac_init_dma_engine(priv);
 	if (ret < 0) {
-		phylink_rx_clk_stop_unblock(priv->phylink);
 		netdev_err(priv->dev, "%s: DMA engine initialization failed\n",
 			   __func__);
-		return ret;
+		goto clk_unblock;
 	}
 
 	/* Copy the MAC addr into the HW  */
 	stmmac_set_umac_addr(priv, priv->hw, dev->dev_addr, 0);
-	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	/* Initialize the MAC Core */
 	stmmac_core_init(priv, priv->hw, dev);
@@ -3792,7 +3790,7 @@ static int stmmac_hw_setup(struct net_device *dev)
 		ret = stmmac_rxp_config(priv, priv->hw->pcsr, priv->tc_entries,
 					priv->tc_entries_max);
 		if (ret)
-			return ret;
+			goto clk_unblock;
 	}
 
 	/* Initialize Safety Features */
@@ -3862,12 +3860,11 @@ static int stmmac_hw_setup(struct net_device *dev)
 
 	/* Start the ball rolling... */
 	stmmac_start_all_dma(priv);
-
-	phylink_rx_clk_stop_block(priv->phylink);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
+clk_unblock:
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
-	return 0;
+	return ret;
 }
 
 static void stmmac_free_irq(struct net_device *dev,
@@ -7103,9 +7100,6 @@ static int stmmac_vlan_update(struct stmmac_priv *priv, bool is_svlan)
 	return stmmac_update_vlan_hash(priv, priv->hw, hash, is_svlan);
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7120,12 +7114,14 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
 	if (be16_to_cpu(proto) == ETH_P_8021AD)
 		is_svlan = true;
 
+	phylink_rx_clk_stop_block(priv->phylink);
+
 	set_bit(vid, priv->active_vlans);
 	num_svlans = priv->num_svlans + is_svlan;
 	ret = stmmac_vlan_update(priv, num_svlans);
 	if (ret) {
 		clear_bit(vid, priv->active_vlans);
-		goto err_pm_put;
+		goto error_phy_rx_clk_unblock;
 	}
 
 	if (priv->hw->num_vlan) {
@@ -7133,21 +7129,18 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
 		if (ret) {
 			clear_bit(vid, priv->active_vlans);
 			stmmac_vlan_update(priv, priv->num_svlans);
-			goto err_pm_put;
+			goto error_phy_rx_clk_unblock;
 		}
 	}
 
 	priv->num_svlans = num_svlans;
-
-err_pm_put:
+error_phy_rx_clk_unblock:
+	phylink_rx_clk_stop_unblock(priv->phylink);
 	pm_runtime_put(priv->device);
 
 	return ret;
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7162,12 +7155,14 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
 	if (be16_to_cpu(proto) == ETH_P_8021AD)
 		is_svlan = true;
 
+	phylink_rx_clk_stop_block(priv->phylink);
+
 	clear_bit(vid, priv->active_vlans);
 	num_svlans = priv->num_svlans - is_svlan;
 	ret = stmmac_vlan_update(priv, num_svlans);
 	if (ret) {
 		set_bit(vid, priv->active_vlans);
-		goto del_vlan_error;
+		goto error_phy_rx_clk_unblock;
 	}
 
 	if (priv->hw->num_vlan) {
@@ -7175,13 +7170,13 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
 		if (ret) {
 			set_bit(vid, priv->active_vlans);
 			stmmac_vlan_update(priv, priv->num_svlans);
-			goto del_vlan_error;
+			goto error_phy_rx_clk_unblock;
 		}
 	}
 
 	priv->num_svlans = num_svlans;
-
-del_vlan_error:
+error_phy_rx_clk_unblock:
+	phylink_rx_clk_stop_unblock(priv->phylink);
 	pm_runtime_put(priv->device);
 
 	return ret;
@@ -7192,10 +7187,12 @@ static void stmmac_vlan_restore(struct stmmac_priv *priv)
 	if (!(priv->dev->features & NETIF_F_VLAN_FEATURES))
 		return;
 
+	phylink_rx_clk_stop_block(priv->phylink);
 	if (priv->hw->num_vlan)
 		stmmac_restore_hw_vlan_rx_fltr(priv, priv->dev, priv->hw);
 
 	stmmac_vlan_update(priv, priv->num_svlans);
+	phylink_rx_clk_stop_unblock(priv->phylink);
 }
 
 static int stmmac_bpf(struct net_device *dev, struct netdev_bpf *bpf)

-- 
2.56.1

