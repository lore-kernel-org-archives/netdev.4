Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735552;
	b=yfufgCouXkZjxYsnax0nyFnd4I7vjBKXcRONsjhKhei3mmnS+SIStaph1EeykyaWCqt1
	 1EpUpw3or65UfNjSsxd9Mwz8tf/qGecDsTAxWohxQrpM0R/OXMZCZs1nplrRy3JbHKb/m
	 OC1nSr71rwIoTClCAr2JouII/aQzX5b9q7B0DBqPcVh+ulaq2Hg9KeJMs1BKAJAXXXWrB
	 Cb/Lym30yOBoNm2eItZcQ74ytXE7MFhRgJD+zBS3ORRYIz566uBnpa1cTY4fsFZG/hqnb
	 g0MLxoNpeZwp0S+oJMjDsX27T9cFTWVJuVZ7Bf/NxLcRXKcTtQLNR8f2eTq0zugqy4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=qEVajiS/MJtdZgkXsWtHgd7I2wCELrDNuPyrzhS4aPI=;
	b=FJXd59HPw3z7V2J3tPICiRCxbFgQk37vy+HvvE1RvJz4syW78f0wg9OyEDeoKbXtkDMv
	 EazuQ1KngUdNvnDrePI89dofTV823Jnsh5VZzYghXyF2SsVzKJyT/3v0DNhF9mQD7WfhD
	 /7P00jh97+SLX2NPpfIKmYMNJkyB3YiDPuFT+jsCoS10+PHoZ7GymlUrv5szDCEsN37VV
	 23vpWIq6SLKQNv34SYAwSUzdh98X00vsNBPbShw0j9ibCgjyJGrdWro4MGdL2Sg8rHxfK
	 sL7XQf7urnq6+r+NMCgZ/1XdA6kZ90Ufa0QOpmzAC4PhJVQB5ocegbXvN0bpR2qcQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiNu3BKJ;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63809606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63809606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiNu3BKJ
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-866259bd6eeso2111577a34.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735550; x=1798340350; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEVajiS/MJtdZgkXsWtHgd7I2wCELrDNuPyrzhS4aPI=;
        b=kiNu3BKJzgerDfpHayo4g34pPVvjwxMEKVj293CUatNZ+rsk00PhGPa5opE/6SF+yK
         e3YTkQB8KNNRaveyMTVTdcNox7vuS/RAYp36llodOiAW1PQ+wTEHA8LPM8nDhlE5eYIB
         RLewI3XAhK5JlYBcMq7tIig9QzxYH+KiTwtWf96qYAlLvOST9Vryq85CpiiS2urU2q43
         BEDIe7vcXRLTxfpk7PAR64R20/7aP1XaekQLlIKovZ0kdDbMq9TQfCYVfSppEMvKZplr
         sIJzAHyTqMEaYHzlB6QGaduBSyTLkEv4KstlQcF7O3/pP0g9GfQHLp/0hr7MNFY3qjxm
         05pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735550; x=1798340350;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEVajiS/MJtdZgkXsWtHgd7I2wCELrDNuPyrzhS4aPI=;
        b=CcQGBbPvi6Ftkp9T83C4tXSGfcs476f9MQOLaxhYw1cR9IlorBnVJL4qO0FGik8VKm
         /CaXIhFJX0uG+4pcE9M99b1GwDx+5NnqIp0ORgjlQ5wccZNPafwO2pf2K+oL0bweQyBR
         lfEPc1+FaRO4rle1uNhQLeEYjWHoZlAAAhwjUrD0LPmjxCV1yfVyOy6C4YodttlM/Os9
         jiiIbPof/pacw8v9NZZIVMJCjUWKiIgRsKPyApahMIRhqXqQi7QP0BPun5I7/P/1gpuC
         kpnmagevOMOdzNGbzKJB6UVmCQp8ZU3y7Lyk7ofad5vD4c5UaRx/AbyT1tsIDoSGkBOf
         r6CQ==
X-Gm-Message-State: AB4q+uHs+O6fxiUqOoXbFSJrA3sJC9C5QD0D8tlphQUmgb7hUAqv295c
	Mh+MOTUgT0J349p2FKFRFeKadIYNRsmeMQ3OpwipF7JqbyvV6r08d/is
X-Gm-Gg: AZFdTZdbxtMePWyx7z2h2YPDlqjH05Dwv1jQpKkVfZQz6Q5VnviciLyic81vAcI9b/F
	JDRhDpASUHp/5GYbqbSxC4ifVjJ6gcKphKi4z0b4jD8dIMmI3bVKKJN1Yub+N4hpOVOl4+gTbWw
	xdmn6CdZVP4XuwvBzbeWhnygTnxNjbFyqLzq8SDsKDuscJ7qgmgFG29//45SW5BNnDr2IAfshem
	ifnfUHZMHUda/J/Dy4iK2HdfbA3MN3cNiHoog8Ir5KCSoox9egwfuq8Un9tOHLIvkTxoI/IOmlg
	E2Kemlg8J62C6sXgnDwXzemKrXNv4u5fP+JPE1aZaA4SeQtKpts+cWkJLxj64ziy/Q3RSbjTPHC
	XXs1j0GxnN5BbUqJykj4GqZqNq/HkNH6kLlNr+od2OkKzHz25Dw7PB/m1JJ+PlCc2lHDINY5Zun
	cUsKGZRYci5ObgBCBZiGBV9O2PrINZKRB0lr6WiezMwoNYBjFFAKP2wYPJUH5D7qGHd4gpzqNoa
	a45osmo+4GD6xcfVAkNzXU7kE2XfwFjH10nFwF2xghuHrzDMhI8MguCYxkEoGZliKmUU8eKmAls
	L5E4Mu7krBzRvaPjuDHlVYhA+BmlGfhZAi4vCPhjrlEr1CNNcFls+YRDfsVcg2W/6w+RbnYigcB
	BPg0EkUs8xnhP/6uJK1Tx/1h2lj/3hcen1uh7ITdUcBfjTE13KJw+uiwWzFNkrYPo6Y+gh/mJz6
	TRyElkeibRFAwWe3gd+HT4YVeWBemnRaF3g4rwhK0whzpuGeIvLvrazLb/1FJc51AeH9ya1GP/w
	co=
X-Received: by 2002:a05:6820:a283:10b0:726:ab41:4f95 with SMTP id 006d021491bc7-72ec8a492c1mr1758879eaf.53.1797735550238;
        Sat, 19 Dec 2026 18:59:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:58:57 -0700
Subject: [PATCH net-next v7 2/7] net: stmmac: dwmac-sun8i: deliver RX
 checksum errors to the stack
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
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-2-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

The sun8i MAC drops packets with a bad IP or transport checksum before
packet sockets or the protocol stack can see them, even with RX checksum
offload disabled. Its error-forwarding bit controls Ethernet and IP
errors together.

On H616, IPv4 and IPv6 UDP frames with a valid checksum had RX status
bit 5 set and bits 7 and 0 clear. Sending the same frames with a bad UDP
checksum also set bit 0. This matches the checksum status encoding in
the Allwinner driver. With error forwarding enabled, the old decoder
discarded all 100 bad-checksum frames in each IP version.

Enable error forwarding and decode the sun8i RX status in both receive
paths. Give checksum failures and unchecked packets to the stack with
CHECKSUM_NONE. Continue to discard Ethernet errors, incomplete frames
and lengths that cannot fit in the receive buffer.

The H616 manual specifies that the MAC records source-address
mismatches even when source filtering is disabled. In promiscuous
EMAC_RX_FRM_FLT.RX_ALL mode, it admits destination-address misses and
records that result in the descriptor. These bits cannot be used as
additional drop conditions for a frame already passed to DMA,
including one with a checksum error. VLAN status is metadata too.

Count a runt once even if the MAC omits the length-error bit. A short
frame alone does not explain an error summary.

Have both stmmac_rx() and stmmac_rx_zc() use the optional MAC-specific
RX status decoder when present. Only sun8i supplies one; the other MACs
continue to use their descriptor-format decoder selected by the HW
interface and its quirks.

Set EMAC_RX_DO_CRC when enabling the receiver instead of setting it in
the rx_ipc() callback. As before, the checker stays on when RXCSUM is
disabled, so turning reporting back on can use the result already
recorded in queued descriptors.

Backports need commit ee0aace5f844 ("net: stmmac: Correctly handle Rx
checksum offload errors") so the skb path honors CHECKSUM_NONE. Trees
with the AF_XDP zero-copy receive path also need commit fcfc52fcf89a
("net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path").
Without the corresponding handoff fix, the stack can treat a forwarded
packet with a bad checksum as already verified.

Backports also need commit 834ec9530832 ("net: stmmac: drop split frames
on AF_XDP zero-copy RX") or equivalent handling. The sun8i decoder
returns discard_frame | rx_not_ls for a non-last descriptor. Both RX
paths must test the discard bit and drop the remaining descriptors
through the end of the frame. Count a split frame as one length error
and retain the other error indications on its last descriptor.

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
Cc: <stable+noautosel@kernel.org> # Depends on checksum and split-frame handling
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 105 +++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |  12 ++-
 3 files changed, 106 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index e1cd070914f0..91188b72d71f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -197,6 +197,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
 #define EMAC_RX_TH_64		(0x1 << 4)
@@ -657,6 +658,9 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 
 	v = (8 << EMAC_BURSTLEN_SHIFT); /* burst len */
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
+
+	/* Forward checksum failures to software before starting RX. */
+	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
 }
 
 static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
@@ -667,7 +671,7 @@ static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
 	r = readl(ioaddr + EMAC_RX_CTL0);
 	if (enable) {
 		t |= EMAC_TX_TRANSMITTER_EN;
-		r |= EMAC_RX_RECEIVER_EN;
+		r |= EMAC_RX_RECEIVER_EN | EMAC_RX_DO_CRC;
 	} else {
 		t &= ~EMAC_TX_TRANSMITTER_EN;
 		r &= ~EMAC_RX_RECEIVER_EN;
@@ -711,16 +715,9 @@ static void sun8i_dwmac_get_umac_addr(struct mac_device_info *hw,
 			    EMAC_MACADDR_LO(reg_n));
 }
 
-/* caution this function must return non 0 to work */
-static int sun8i_dwmac_rx_ipc_enable(struct mac_device_info *hw)
+static int sun8i_dwmac_rx_ipc(struct mac_device_info *hw)
 {
-	void __iomem *ioaddr = hw->pcsr;
-	u32 v;
-
-	v = readl(ioaddr + EMAC_RX_CTL0);
-	v |= EMAC_RX_DO_CRC;
-	writel(v, ioaddr + EMAC_RX_CTL0);
-
+	/* The receiver always records the checksum result, even with RXCSUM off. */
 	return 1;
 }
 
@@ -1077,11 +1074,97 @@ static void sun8i_dwmac_set_mac_loopback(void __iomem *ioaddr, bool enable)
 	writel(value, ioaddr + EMAC_BASIC_CTL0);
 }
 
+static void sun8i_dwmac_rx_error_stats(struct stmmac_extra_stats *x, u32 status)
+{
+	if (status & RDES0_DESCRIPTOR_ERROR)
+		x->rx_desc++;
+	if (status & RDES0_OVERFLOW_ERROR)
+		x->overflow_error++;
+	if (status & RDES0_RECEIVE_WATCHDOG)
+		x->rx_watchdog++;
+	if (status & RDES0_SA_FILTER_FAIL)
+		x->sa_filter_fail++;
+	if ((status & RDES0_FRAME_TYPE) && (status & RDES0_IPC_CSUM_ERROR))
+		x->ipc_csum_error++;
+	if (status & RDES0_COLLISION)
+		x->rx_collision++;
+	if (status & RDES0_CRC_ERROR)
+		x->rx_crc_errors++;
+	if (status & RDES0_MII_ERROR)
+		x->rx_mii++;
+	if (status & RDES0_LENGTH_ERROR)
+		x->rx_length++;
+}
+
+static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *p)
+{
+	const u32 csum_mask = RDES0_IPC_CSUM_ERROR | RDES0_PAYLOAD_CSUM_ERR;
+	const u32 dma_errors = RDES0_DESCRIPTOR_ERROR | RDES0_OVERFLOW_ERROR;
+	const u32 wire_errors = RDES0_CRC_ERROR | RDES0_MII_ERROR |
+				RDES0_RECEIVE_WATCHDOG | RDES0_COLLISION |
+				RDES0_LENGTH_ERROR;
+	u32 status = le32_to_cpu(READ_ONCE(p->des0));
+	u32 len = FIELD_GET(RDES0_FRAME_LEN_MASK, status);
+	bool runt = len < ETH_ZLEN + ETH_FCS_LEN;
+	bool fits;
+
+	if (unlikely(status & RDES0_OWN))
+		return dma_own;
+	if (unlikely(!(status & RDES0_LAST_DESCRIPTOR)))
+		return discard_frame | rx_not_ls;
+
+#ifdef STMMAC_VLAN_TAG_USED
+	if (status & RDES0_VLAN_TAG)
+		x->vlan_tag++;
+#endif
+	if (unlikely(status & RDES0_DRIBBLING))
+		x->dribbling_bit++;
+	if (unlikely(!(status & RDES0_FIRST_DESCRIPTOR))) {
+		/* A split frame counts as one length error. */
+		sun8i_dwmac_rx_error_stats(x, status | RDES0_LENGTH_ERROR);
+		return discard_frame;
+	}
+
+	/* One buffer per chain descriptor; the reported length includes FCS. */
+	fits = len <= FIELD_GET(RDES1_BUFFER1_SIZE_MASK, le32_to_cpu(p->des1));
+	if (unlikely(runt && fits && !(status & (dma_errors | RDES0_LENGTH_ERROR))))
+		x->rx_length++;
+
+	/*
+	 * A source-address miss is reported even with source filtering disabled.
+	 * EMAC_FRM_FLT_RXALL accepts destination misses and reports them too.
+	 * Neither filter-result bit requires a software drop.
+	 */
+	if (unlikely(status & (RDES0_ERROR_SUMMARY | wire_errors | dma_errors))) {
+		sun8i_dwmac_rx_error_stats(x, status);
+		if (status & dma_errors)
+			return discard_frame;
+		/* An unexplained error summary is not a checksum verdict. */
+		if (!(status & wire_errors) &&
+		    (!(status & RDES0_FRAME_TYPE) || !(status & csum_mask)))
+			return discard_frame;
+	}
+
+	if (unlikely(!fits)) {
+		x->rx_desc++;
+		return discard_frame;
+	}
+	if (unlikely(runt || (status & wire_errors)))
+		return discard_frame;
+
+	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */
+	if (!(status & RDES0_FRAME_TYPE) || (status & (csum_mask | RDES0_DRIBBLING)))
+		return csum_none;
+
+	return good_frame;
+}
+
 static const struct stmmac_ops sun8i_dwmac_ops = {
 	.core_init = sun8i_dwmac_core_init,
 	.set_mac = sun8i_dwmac_set_mac,
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
-	.rx_ipc = sun8i_dwmac_rx_ipc_enable,
+	.rx_ipc = sun8i_dwmac_rx_ipc,
+	.rx_status = sun8i_dwmac_rx_status,
 	.set_filter = sun8i_dwmac_set_filter,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index ee139725dac2..f9a3494236a7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -323,6 +323,8 @@ struct stmmac_ops {
 	void (*set_mac)(void __iomem *ioaddr, bool enable);
 	/* Enable and verify that the IPC module is supported */
 	int (*rx_ipc)(struct mac_device_info *hw);
+	/* Override the descriptor format's RX status decoder if needed */
+	int (*rx_status)(struct stmmac_extra_stats *x, struct dma_desc *p);
 	/* Enable RX Queues */
 	void (*rx_queue_enable)(struct mac_device_info *hw, u8 mode, u32 queue);
 	/* RX Queues Priority */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index fde12a5f0ad7..7efead8d9ec8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5712,6 +5712,14 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
 	return (struct stmmac_xdp_buff *)xdp;
 }
 
+static int stmmac_get_rx_status(struct stmmac_priv *priv, struct dma_desc *p)
+{
+	if (priv->hw->mac->rx_status)
+		return priv->hw->mac->rx_status(&priv->xstats, p);
+
+	return stmmac_rx_status(priv, &priv->xstats, p);
+}
+
 static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 {
 	struct stmmac_rxq_stats *rxq_stats = &priv->xstats.rxq_stats[queue];
@@ -5775,7 +5783,7 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
-		status = stmmac_rx_status(priv, &priv->xstats, p);
+		status = stmmac_get_rx_status(priv, p);
 		/* check if managed by the DMA otherwise go ahead */
 		if (unlikely(status & dma_own))
 			break;
@@ -5976,7 +5984,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
-		status = stmmac_rx_status(priv, &priv->xstats, p);
+		status = stmmac_get_rx_status(priv, p);
 		/* check if managed by the DMA otherwise go ahead */
 		if (unlikely(status & dma_own))
 			break;

-- 
2.53.0

