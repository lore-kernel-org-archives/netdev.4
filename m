Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759579;
	b=k1FizLLlt0lt6sB7r6ogbC/9LWjXcPgvg0Aui0W/OIPBNbWcfdg/pKbuZxW+BDZw1DEs
	 qNagvZ64w5wFgDJFg9WbwH+o9jZZHrgsvmkGcRGjfgplNV7p/tB9birWPR8ah30+onLMy
	 GHDoZdzhkkuKuwj2a5NKc4EGsp4lBVfFhUoqg+f5PdVCvUrwn9HBL/gYPU32AMpKVCpbA
	 0fKm85NE+Jksn/y28io6bEbzMLi+w9A4tMCJMgTPf2TbOE+xjtV00TQjITECudY6iaL1+
	 aCIqfVr5dhjBNr1JbXaFIZIHjihPNolMo6OoNWv87/ngNAee9WMIpA6nwMm3ubDZ6xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w4wisNu3hwjblU71dyYZf226SxZPJoY8tjRAMeBKtO0=;
	b=5oAkzFgLFEnE23RQXjEe5Amafqbr1e4mIsxf58jQ/flErEKLheAm005jVAY1SFlcw4ES
	 Izpz30wEwD3iVDMYuQkUQJYay4Qz2fXxpCADXglxGkfsPywRKrXZ0XHmrKR0kf3ohM7xh
	 ECOrH2rZFiKv3M9sOMC5KHvdjmBCKfxqAw7Nf3nJx9BxX2qEcCRWh92I98qLujzKItwrb
	 t/2pIUpuY4d7fXo92f3glnUQx/RdV2H42FkAhjyqtKwC28vlMNaFYAVX6byNcderFzFcZ
	 NWhQho+bJTbUgEYkEYDP2ayqoERqVOuJl5FQ1dSse7G1MakjMuec5Ll5VZBQUfh4uCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=U7vGk7rm;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BA0606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 23:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BA0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=U7vGk7rm
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso55156815e9.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798759577; x=1799364377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4wisNu3hwjblU71dyYZf226SxZPJoY8tjRAMeBKtO0=;
        b=U7vGk7rmx6DAzitYqlK6XAvkGpeJzU4wD0LNS2tsErIGIJCzhHZF+IZF+OCdZN2iGj
         nOSz28u7wmsEXPcV0/0ruR94aUazlzd+8tsvSZK3N8tN12+RguN1LOFgPxWGM7Kg2DMu
         Sybmujoudh3h5316eO4BMkDHqcZYoBUP9J0L9ND/h0ilxosv6JHY5KEnRbtP9iI1r7n8
         +Z7vlIyOkcfFImENlqJgdljzz3N3uz7JgUxmAXP4GUylAIeh7MpZyv0tTSWYG3Nr7qMC
         2kFPuJlA5DevkvDAlSocOK/UXJXe4XFQvSCZ3fj/uNG0j8P588+WxW1go/LsKNF183Pg
         gFfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798759577; x=1799364377;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w4wisNu3hwjblU71dyYZf226SxZPJoY8tjRAMeBKtO0=;
        b=pCsQc3foWtTUyxoMM8N40lyZbkl2kKD1w6FIotMTJ7GbyrPU3P0rHd1vASwbhBMzAw
         GHe3D8u5oXfYAozluCwMGywPVh1DcehQZ/JAak3mzb4gsdusz77Bd7ZgSyGHqeIV8t0I
         HvhrkRtptEQmniUgww9g8HRP/rNq7dRbjzoKpYSJF1T6ZJIQmu3gM/Nq2vKg2eVSmbxi
         Hiq52J7qWpQHd9bDSC9GqRJOp5mHPt2rG9T9ophZk92VK6kNxQ4SVR5zAkBeSg9mgg1L
         Qxe/AmzZ+ngxqE8UA3LVE8i/LFm8tPjXKmwxVmmsqo2F3+p+r7We58akLU+Cpr2Rv97q
         JgdQ==
X-Forwarded-Encrypted: i=1; AL+hErGVAjubXBLOXhZiHAaHiGDRFTsJXNfdMN20bF8mCIf2IkPaBZZuNRlI38e4JzEzTg+p7Z3r4NI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsKm1pJGTrI6ROusOsQ4CvgTocs4HyckI5yMqMQ1BBT/L8EMkI
	L1iaYsXveCy2X2PkOWNBy8PBMb7jsi/j4lfCfTXvkqcDA6t4yeDE2xPKfD9H3xf+BGQ=
X-Gm-Gg: AZFdTZd1oVjaTs+C6/vdaMQ7+1UFRSlSxAWearwB5vJGqwV6Maz9LxEDCeEr7es9HEm
	mx7e0oBq/c5CsAfm/o18VJHrXvCEOBrqnAaEyA/sqrTMR5nolFQssFYIpEod9b19lRE/leTs5lq
	YVQh8OFd4rpuX1DEO69JVO7hFGtm8o8RcAeAmKXGQmQj326/VIzKMHXZq9YEDiSpJyLNPBfkRhU
	ZYDNNXKmgsz5sK3b3d30uHg1qqwygau2Mb39hW7sCi9jBtDQ//N9dU+p7bcNN/31AnWDaNleYQW
	3xUx8ZeD7bVc84c9boZenaYQlemRoKxWquDGuwHhHxtWYvMLdNDE15KvgcdsoK396ivfQrf1ymJ
	fjwTpOt7+w0vPEJAuIHR3sp8C0mYuZQ4imiexaPXvoAmik+/fbV1llA3vWuL/As2RZFaW6awJNg
	i/Kkkb6cYJb8+RDw+YFw9lPfscOvff2G91YBoHIEyQMzyeJ410yCoWQ9wixY+lERz+1+GHqXBP5
	/bkVM5GjSVWozBcFARHbVwvX2Nl38FYBjteaMjdAWtkBpBitV0aAyKNxCuroMbABspnYqvHdA/1
	Hvg1r7/24T6ePz1+EIOYnt0KfZ66VLoiE7pYPiNfS2BA/Grfs6E19n6yAacs1mS+wcGkIrMrRw6
	h5ikRiyujmnhSuWgChS3we99lhizfPvY6+UZQb2juT/qx+76M6TndA9IEb4M+dy6l4weYM+zjZg
	prt7Phng+vbsMPFWfYrtqY3WtGH8jbTyvklSwbkCS7h44D
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr539251485e9.19.1798759577386;
        Thu, 31 Dec 2026 15:26:17 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1248171745e9.8.2026.12.31.15.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:26:17 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: daniel.machon@microchip.com,
	UNGLinuxDriver@microchip.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Steen.Hegelund@microchip.com,
	jensemil.schulzostergaard@microchip.com,
	lars.povlsen@microchip.com,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>,
	stable@vger.kernel.org
Subject: [PATCH net] net: sparx5: trap STP BPDUs and LLDP frames to the CPU
Date: Fri,  1 Jan 2027 00:23:47 +0100
Message-ID: <20261231232607.2686523-1-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sparx5 only programs the PAUSE discard action in the BPDU capture
register. The switch can flood STP BPDUs and LLDP frames to other
ports instead of delivering them to the CPU, leaving the Linux bridge
unable to see a superior root bridge.

Redirect the STP and LLDP destination addresses to the CPU and keep
discarding PAUSE frames. Leave the redirected frames unmarked in all
three RX paths so the bridge can forward BPDUs when STP is disabled
and LLDP when requested by the group forwarding mask. Other link-local
frames can still be forwarded in hardware and must retain their mark.

This follows the approach taken by Jens Emil Schulz Østergaard in the
Microchip BSP[1], but limits the exception to the two trapped addresses.

On a LAN9696 Tactical 1000, the bridge elected itself root instead of
the MikroTik CSS610. With the fix, it elected the CSS610 and forwarded
peer BPDUs only with STP disabled. LLDP crossed the bridge only with
bit 14 of group_fwd_mask set. Networking selftests were not run.

[1] Link: https://github.com/microchip-ung/linux/commit/c25834542b70c9951533

Fixes: d6fce5141929 ("net: sparx5: add switching support")
Cc: stable@vger.kernel.org
Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
 .../microchip/sparx5/lan969x/lan969x_fdma.c   |  4 +---
 .../ethernet/microchip/sparx5/sparx5_fdma.c   |  6 +-----
 .../ethernet/microchip/sparx5/sparx5_main.h   | 19 +++++++++++++++++++
 .../ethernet/microchip/sparx5/sparx5_packet.c |  7 +------
 .../ethernet/microchip/sparx5/sparx5_port.c   | 12 +++++++++---
 5 files changed, 31 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c b/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
index 4123455e9bfa7..181978a469a4b 100644
--- a/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
@@ -149,9 +149,7 @@ static struct sk_buff *lan969x_fdma_rx_get_frame(struct sparx5 *sparx5,
 
 	sparx5_ptp_rxtstamp(sparx5, skb, fi.timestamp);
 	skb->protocol = eth_type_trans(skb, skb->dev);
-
-	if (test_bit(port->portno, sparx5->bridge_mask))
-		skb->offload_fwd_mark = 1;
+	skb->offload_fwd_mark = sparx5_skb_offloaded(port, skb);
 
 	skb->dev->stats.rx_bytes += skb->len;
 	skb->dev->stats.rx_packets++;
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c b/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
index 6c6387cb8a505..86e3c8a44c7ab 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
@@ -181,11 +181,7 @@ static bool sparx5_fdma_rx_get_frame(struct sparx5 *sparx5, struct sparx5_rx *rx
 
 	sparx5_ptp_rxtstamp(sparx5, skb, fi.timestamp);
 	skb->protocol = eth_type_trans(skb, skb->dev);
-	/* Everything we see on an interface that is in the HW bridge
-	 * has already been forwarded
-	 */
-	if (test_bit(port->portno, sparx5->bridge_mask))
-		skb->offload_fwd_mark = 1;
+	skb->offload_fwd_mark = sparx5_skb_offloaded(port, skb);
 	skb->dev->stats.rx_bytes += skb->len;
 	skb->dev->stats.rx_packets++;
 	rx->packets++;
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_main.h b/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
index a5bcbfc67ecf2..44347f426a254 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
@@ -10,6 +10,7 @@
 #include <linux/types.h>
 #include <linux/phy/phy.h>
 #include <linux/netdevice.h>
+#include <linux/etherdevice.h>
 #include <linux/phy.h>
 #include <linux/if_vlan.h>
 #include <linux/bitmap.h>
@@ -116,6 +117,11 @@ enum sparx5_feature {
 #define XTR_QUEUE     0
 #define INJ_QUEUE     0
 
+/* Last octet of the reserved 01:80:c2:00:00:0x destination address. */
+#define SPX5_BPDU_STP		0x00
+#define SPX5_BPDU_PAUSE		0x01
+#define SPX5_BPDU_LLDP		0x0e
+
 #define FDMA_XTR_CHANNEL		6
 #define FDMA_INJ_CHANNEL		0
 #define FDMA_DCB_MAX			64
@@ -843,6 +849,19 @@ void sparx5_mirror_del(struct sparx5_mall_entry *entry);
 void sparx5_mirror_stats(struct sparx5_mall_entry *entry,
 			 struct flow_stats *fstats);
 
+static inline bool sparx5_skb_offloaded(const struct sparx5_port *port,
+					const struct sk_buff *skb)
+{
+	const u8 *dest = eth_hdr(skb)->h_dest;
+
+	/* The switch redirects these frames instead of forwarding them. */
+	if (unlikely(is_link_local_ether_addr(dest)) &&
+	    (dest[5] == SPX5_BPDU_STP || dest[5] == SPX5_BPDU_LLDP))
+		return false;
+
+	return test_bit(port->portno, port->sparx5->bridge_mask);
+}
+
 /* Clock period in picoseconds */
 static inline u32 sparx5_clk_period(enum sparx5_core_clockfreq cclock)
 {
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c b/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c
index 14c9ae673e354..9bc0222a91c42 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c
@@ -148,17 +148,12 @@ static void sparx5_xtr_grp(struct sparx5 *sparx5, u8 grp, bool byte_swap)
 		return;
 	}
 
-	/* Everything we see on an interface that is in the HW bridge
-	 * has already been forwarded
-	 */
-	if (test_bit(port->portno, sparx5->bridge_mask))
-		skb->offload_fwd_mark = 1;
-
 	/* Finish up skb */
 	skb_put(skb, byte_cnt - ETH_FCS_LEN);
 	eth_skb_pad(skb);
 	sparx5_ptp_rxtstamp(sparx5, skb, fi.timestamp);
 	skb->protocol = eth_type_trans(skb, netdev);
+	skb->offload_fwd_mark = sparx5_skb_offloaded(port, skb);
 	netdev->stats.rx_bytes += skb->len;
 	netdev->stats.rx_packets++;
 	netif_rx(skb);
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_port.c b/drivers/net/ethernet/microchip/sparx5/sparx5_port.c
index 87aa0b7841359..9ece8a0ac5883 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_port.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_port.c
@@ -24,7 +24,10 @@ enum port_error {
 	SPX5_PERR_IFTYPE,
 };
 
-#define PAUSE_DISCARD        0xC
+/* ANA_CL_CAPTURE_BPDU_CFG has a two-bit action per address. */
+#define SPX5_BPDU_REDIR(slot)	BIT(2 * (slot))
+#define SPX5_BPDU_DISCARD(slot)	(3U << (2 * (slot)))
+
 #define ETH_MAXLEN           (ETH_DATA_LEN + ETH_HLEN + ETH_FCS_LEN)
 
 static void decode_sgmii_word(u16 lp_abil, struct sparx5_port_status *status)
@@ -1156,8 +1159,11 @@ int sparx5_port_init(struct sparx5 *sparx5,
 		 sparx5,
 		 QSYS_PAUSE_CFG(port->portno));
 
-	/* Discard pause frame 01-80-C2-00-00-01 */
-	spx5_wr(PAUSE_DISCARD, sparx5, ANA_CL_CAPTURE_BPDU_CFG(port->portno));
+	/* Redirect STP BPDUs and LLDP to the CPU and discard PAUSE frames. */
+	spx5_wr(SPX5_BPDU_REDIR(SPX5_BPDU_STP) |
+		SPX5_BPDU_DISCARD(SPX5_BPDU_PAUSE) |
+		SPX5_BPDU_REDIR(SPX5_BPDU_LLDP),
+		sparx5, ANA_CL_CAPTURE_BPDU_CFG(port->portno));
 
 	/* Discard SMAC multicast */
 	spx5_rmw(ANA_CL_FILTER_CTRL_FILTER_SMAC_MC_DIS_SET(0),
-- 
2.98.0

