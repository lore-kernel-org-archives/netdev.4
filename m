Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901026;
	b=YiKgWUzxhWKeCByJhi7dNBIXVsB7uSWYi2Wiqzn3MQGE1HJkhMQ49n5PCAdFWlrCZfG5
	 Bf2ldQS4wa9lpJkjokyqc261tLHonp1MXUvmMwFDdz/8ZK+mcmAATsFjFjtqYBkAecNWD
	 YFoIfIKu8t9kJ5qM8VjR8rdxBF0otVt/FSyGyrAhiuSLZwm9VKvmfD5pnSHv+R71+2t/9
	 V9C8WU3NnDBkLR7/qcaEbfouIzJLnM4eMUo5SH7QtgwfHLF2zo0TxDpr/FGz7dSlrc/zI
	 mcILzCy+vkOBoErfRha+8tchqp56Jb9UtpvDp+KcuXB8KcdMS3AMacM57xD93FoVr1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=;
	b=rKo0PhQBMCHxW4dnYDkzgjpE7AQ8xR41RHgGOn9L5cOxxxkgw2nQbTQs1cRpOuRBeeDS
	 jUs2lvcWTZy/ihaP0Os7ljzSOv7XUP2Z6X22oJ6w51oLj2QGRLHFK7PZcECP1PpeRj7aw
	 4Q9zRGF5Gy67JGVbn1PHGZnLh20WFo1AxlUHpDIj2NMe+I+1qmcjzldiJJK7imPoP8wGp
	 jy1l99IMoNmiouN2kNi4jRB073qXKeeUaDeIMRab6EedfYA81CGMi/8tM1F1+eCakkQvY
	 KXN6jBLWwzTyYyXUfx8tiS15yjPDkz31ATxBa5lcwwT/V1mEPilQ0jRdb9iV35Lsvww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kV5ZdBxL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZZJ/n2l9";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B158A606A681
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B158A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kV5ZdBxL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZJ/n2l9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SDlr3900656
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:10:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=; b=kV5ZdBxLadCGiHut
	9VRuQmPYslF242x2TFjT1YXNETyUhR2q6gMX+7mNQMtd9qoMAnJ18fj+d9k1j9+K
	kwp0k5SAujjok21gaKK2xl4OH6TLSGgHlqqTyMUrm0udji7vLCYVB4x9uiohHfwL
	JuBeaLSy0ph2AmimRB0SGSgtG7YphBbDZJ2O4/5Mhv906Fb46Dd2kLen0g1/2hNG
	YjBJIt2WhqxtQeUVAilUF3C4SOHab6eb1UZENLVQKIMgr4nOJ1ub3utfAtaFlYlA
	tSzVVq2oScxW/KkY22ZXMbGYbMG+Joty09MqzOEpJUrtBZrcTc4itD/CqaZOQGt2
	mEcVrA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgtgt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:10:24 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d65ae19133so1476611137.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901024; x=1797505824; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=;
        b=ZZJ/n2l90aVHgtCM3swKXRGnCnzGaZ6OkR/xNlzWn1KJMnt7ElHoQvv+O8OSLuhLPp
         wGHaiBknqKQyXe1lDKBJcyoNIJJKw3eZCZshF+KE8OlvSs8TnV3+eQ+EfbDNdtgh8qKo
         yZ1XxzkEyB/vkF9gqdK7FMMwQViWP4oGFJbM5O3iUJlcv5jeJ1/yJLj1aRL3YDsmYP3y
         q62eoIzhBLI3NQEAZF9mnTMUPzNo4bIyzt3YdwTbWKit4qbzVI3p5lTZSqghAZ0nd1wv
         gZ73ZJZuX5PyAk+4YWakRQ7wq2IfRfc3n/KzQFEoPVJs4E7GGCK1bTgcEgrKBab1F13g
         wuew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901024; x=1797505824;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=;
        b=Gpx5JFJMxu3E2wcgZxA6EyUSwYGLHaziEkFzIDMY7xp5yaU/brOC50oFXlCd033cfa
         MGOpLBpWQsRUF5JQlqWGuy7FLdEd5vUDhhBYVa9aqnmEnuf234vtSoZ8XzE29l+lYhiV
         1CyJGp43S158wgXwbNrL5ECGXe2nd6WsLuQFkt0Qml09/smARXL0s3GuwOUR7jm7PGjD
         Jsmy8gQXi5BNR8OmvVPFdQG2Y7eI9kjXOJdwrkhf6Qhvt13FNv8ZFXlBBcDtZLZ0oWp1
         yagYCgFURJoaZu0xBlPptbAx5Ol1dEwisRx93JU8uWiYgXQRqzIXus+WrmXBkIgfwKbK
         Oktg==
X-Gm-Message-State: AB4q+uEH55eBI+GJk56A7Wsxt7jFSkyUrjg4/z0htGQvOANyezWnb+w5
	eligL6+7esGpN9iee4OdsFHmzwLSOryJFZgPyZcJhUINES3uTcfZKdVOwBENjtVeasFYji8EE5V
	pp6uwpdJ51AD0HDtVe+KPW143hkmrhP4muk4Ka+tstPYfVAr1pk8eG6ZebaAJ/t7KgB0=
X-Gm-Gg: AZFdTZetYjHuHXmkfNvG+DVgTRvqgO4+eymzKB/yBpk4KrMj2bTb0h/JOE/wScGpMDa
	lldJMZX/v7VDYxk3akbgyghdEbTknvpLorte/FCCcLfi6aqmqqArbkij2t6SucDPPAHSZHptfVX
	IcPkUwehEZHSMriMoV4n0yQfxLKNysiS5EyCRKZUGXSYOUooym4DfXpnpQOzAJBb6Zus9Sb4zae
	f7UbSPUez9S8OSkrEbZ8W2sDL5PdGEL11qYKQns6T8SuDVTiOnshpAkVeiMtGsQphAogwRds8r0
	saNb3wvsQ8KssO3YRW8xzZpTJL0tBHd9rC6WG0OIjn8a6LoTxC6d20LpzWvCs7GOP+YqIB3vgkn
	hwje34R0dnluJiKINMC2vPV9GYZbuwDbY0Ko9eXLp3VpNbYkrqWTZoo/VWO5agBY=
X-Received: by 2002:a05:6102:54a4:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7db48fc0872mr3126695137.26.1796901023537;
        Thu, 10 Dec 2026 03:10:23 -0800 (PST)
X-Received: by 2002:a05:6102:54a4:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7db48fc0872mr3126654137.26.1796901022918;
        Thu, 10 Dec 2026 03:10:22 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm12568730f8f.4.2026.12.10.03.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:10:22 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:10:03 +0100
Subject: [PATCH net-next v2 2/2] net: stmmac: keep RXC running while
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
Message-Id: <20261210-stmmac-rxc-clock-fix-p0-v2-2-eded2a70d723@oss.qualcomm.com>
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
In-Reply-To: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: Fk_mSYFJcDh7E5mpzXo2q_pxXs8aBEUQ
X-Proofpoint-ORIG-GUID: Fk_mSYFJcDh7E5mpzXo2q_pxXs8aBEUQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX2YBAWS800e1U
 Fo4+N91xzyKwje/pRSsmGtEI9YAr1SN2mQvtAyvbUOh31Q3P2cF6rFlpSLonenkn5K/JOsMJG+K
 /Oz7iH8fAyifozQPzYuSfcICQFjSlo0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX11KZqUKI/8iR
 bGEwP8KXsTgP34bvsRr144JNjg8wYwKdgIqmHiaqjnIPAhSQe8o6yaCBYETgI6HvmgvY4vgB9Kr
 KcK7Uj6DGAGBbOqHAetuo1iY2EnQk95xrIhO277n0L1B7dYh3OOIAfwX5kVwaUV/JeTxv4fFPOm
 CvVqrBDpNRp663iunZmmCNQC1T+5B47FCRjlHUwxt3amhpMFp+AvE/xsziGXgo9rLW6pLR3f7Y+
 pJSHKm9yU9XxDB9EZC19ju8K06qxCDaH/G5rJT90ntoATJmU+cgPczNz9BbcKNlEwXHvj1bgfTN
 dhDX10bDbRZNEFhgJnSYjzIoS9Yag023j1FZKQLjaA25JdwP86no85zvKlPUD1HgEjRFDjASKe8
 5/xhGytXj3mky+hZZTxzu8T5BvBsExUoWL/Sr4TUyaCuue6oP55RXDshu0c+NZ20V69x6o8DyAb
 Uzn427d/vpuvLhdMj6Q==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a88a0 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=NC2Npl3w7f36wP3xWMcA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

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

This is preparatory: the VLAN workaround in stmmac_phylink_setup() is
still in place, so the new guards have no effect on the PHY yet. It can
be removed once the remaining RXC-sensitive paths (e.g.
stmmac_set_rxfh() and tc_config_knode()) are guarded as well.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 42 ++++++++++-------------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index e9eda9235b24..79f9d5f9c567 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3772,15 +3772,13 @@ static int stmmac_hw_setup(struct net_device *dev)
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
@@ -3793,14 +3791,13 @@ static int stmmac_hw_setup(struct net_device *dev)
 		ret = stmmac_rxp_config(priv, priv->hw->pcsr, priv->tc_entries,
 					priv->tc_entries_max);
 		if (ret)
-			return ret;
+			goto clk_unblock;
 	}
 
 	/* Initialize Safety Features */
 	stmmac_safety_feat_configuration(priv);
 
-	ret = stmmac_rx_ipc(priv, priv->hw);
-	if (!ret) {
+	if (!stmmac_rx_ipc(priv, priv->hw)) {
 		netdev_warn(priv->dev, "RX IPC Checksum Offload disabled\n");
 		priv->plat->rx_coe = STMMAC_RX_COE_NONE;
 		priv->hw->rx_csum = 0;
@@ -3863,12 +3860,11 @@ static int stmmac_hw_setup(struct net_device *dev)
 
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
@@ -7115,9 +7111,6 @@ static int stmmac_vlan_update(struct stmmac_priv *priv, bool is_svlan)
 	return stmmac_update_vlan_hash(priv, priv->hw, hash, is_svlan);
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7132,12 +7125,14 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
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
@@ -7145,21 +7140,18 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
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
@@ -7174,12 +7166,14 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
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
@@ -7187,13 +7181,13 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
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
@@ -7204,10 +7198,12 @@ static void stmmac_vlan_restore(struct stmmac_priv *priv)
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

