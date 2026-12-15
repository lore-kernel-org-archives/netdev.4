Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.125.147.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377176;
	b=1hKYldztfyfuioSJJQYFVRxd2PUddATfhgaIcSnjM2M/pJ/3TGKDHjfTtOIpKOlL+5h6
	 dvW8/+cZlGNmG8JIH5ag7Vfev6RkVqhrDtmnPbInh1TBYsKnb4lJyhscmgcFLP17BDTJt
	 KrdP0QPwwRG18T6oZ1i/UZ5AuVkkQG/9KaYGyN2exmX/M3sFwrTcqbDwjiAIJEpdTig4T
	 tn63hf9n4VFkVCsCazAjdyH2Rr/0vh/SalWTy0XDZeND2MmjU4hr/xUNQ5jast8RK4OdO
	 586YkNDdrFRtctSKODeSXEMdp23AisZx9xNJX/XCz4sPa+BjQNMnvPyGZjKC26HgXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377176;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Citrus-Version:
	 X-Citrus-ID:X-Citrus-Virus-Scanned:X-Citrus-Spam-Score:
	 X-Citrus-Spam-Report:X-Citrus-Spam:X-Citrus-Trust;
	bh=Hmcfr5bk3/mcWC/xSZYeyz22CVHYvyoQ1ocm/2x9LTs=;
	b=hMVDYLzswoT4m5pbH4xUtLrhM0BAJLg1yanzxwxo8zcMZVtVV5OnqK06EfvJD1LDwSTu
	 aS7YyicYVFUq1ttWgbYS0t9D29DoIebFauL1jbzyND9ssQhdqFEdml/ONeCZhA7fo8XmT
	 CwPhcZP3uQQtAuoTpt+W3Zbt8EpMZvHWOyP5XKDkR5yOcFLMdXyCmKM5VnPM6W5/RZXb2
	 14VO48y3N0+tLnG4SzgsH99A3PHm9pst7450K5H0pIMcJsYV4PllO84Ov8yzEPQAWH12u
	 EJ2Yj6hvbvo0k+xotjhB+8I7NtSOB9FYejssaUkq9bOvo4EaO4hfKuHqellvRDjYhoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=PS90DMNV;
	arc=none smtp.remote-ip=141.125.147.104
Received: from mail.citrus-it.net (scorpion.citrus-it.net [141.125.147.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B01606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=PS90DMNV
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1797377134;
	bh=75Y75kdwgZ26258Rh7V/8v3ciOl6GPFnr3Y2bgBlUVQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=PS90DMNVWpFifpr79pFqHLfCPC4skizzauQ8+JM83C4leBFTs+I7rJ5vrsaC8Xyna
	 dGXpgyjBbwa9fKcEGUr69BuoRFW3FrNenmHvBV/tH4sMM9baNlLMpwwhgXwEjA5rZ5
	 Gj3G4iXB3OGxIo6yJt4OFS8LcHvXrki1q1cLKFdA=
Received: from ibm2-cl8012-fil-03.pve.eticore.cloud (99.b5.089f.ip4.static.sl-reverse.com [159.8.181.153])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6BFNPTkF013559
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 23:25:34 GMT
From: Duncan Austin <da@citrus-it.co.uk>
To: steffen.klassert@secunet.com, herbert@gondor.apana.org.au
Cc: davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
        ipsec@lists.linux.dev
Subject: [PATCH ipsec v3] xfrm: iptfs: keep the sequence number's upper half for the mode input
Date: Tue, 15 Dec 2026 23:25:16 +0000
Message-ID: <20261215232516.3878841-1-da@citrus-it.co.uk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Citrus-Version: 6.0.708f41c
X-Citrus-ID: 116BFNPTkF013559
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -3.9
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3,TXREP -0.571
X-Citrus-Spam: False
X-Citrus-Trust: Trusted

__esp_seq() builds the 64-bit ESP sequence number that IP-TFS's
reorder window works with from XFRM_SKB_CB(skb)->seq.input.low and
->seq.input.hi. By the time IP-TFS's input runs, ->seq.input.hi no
longer holds what xfrm_input() stored there: in skb->cb it overlaps
XFRM_MODE_SKB_CB()'s ihl, tos, ttl and protocol, and xfrm_input() sets
->protocol to the ESP next header just before calling the mode input.

Without ESN, every sequence number therefore has 0x90 (IPPROTO_AGGFRAG)
in its upper half. That is harmless while it stays constant, but a
packet that decrypts to a different next header moves the window: a
lower value makes that packet look old, a higher one makes every
following packet look old, and the SA silently drops everything until
it is replaced. With ESN, the low byte of the upper half is replaced
in the same way.

Have xfrm_input() keep a copy of the upper half it computed and checked
in a new XFRM_MODE_SKB_CB() field, seq_hi, that the mode fields do not
overlap, before it sets ->protocol, and have __esp_seq() read it from
there. The struct grows from 44 to 48 bytes, the size of skb->cb (a
BUILD_BUG_ON checks it).

v2 recomputed the upper half from the live replay state instead. That
is only right while the packet is still inside the replay window, and
IP-TFS can process a packet it held for reordering after the window
has moved further than that (a loss burst longer than the replay
window, or other CPUs advancing the SA), so on ESN SAs it could make
the upper half one too high.

Tested on ipsec master under QEMU: two network namespaces, IP-TFS SAs
(reorder window 4, drop time 3 s, 500-byte outer packets, replay window
32), and 1428-byte pings every 20 ms over an SA that loses ESP sequence
100 and 102-143, so that 101 is held while the replay window moves past
it. Of 80 pings, the 12 whose packets were dropped are lost with the
current code, with v2 without ESN, and with this patch, with and
without ESN. With v2 and ESN, 56 are lost; over 300 pings, 137 against
12 with this patch: the SA passes nothing until the reassembly drop
timer clears the partial packet. The runt case that would not recover
was not reproduced.

On Ubuntu 7.0.0-44/48, an equivalent of v2 has run on our non-ESN
production SAs since 2026-12-08 (over 190 million packets) with a
counter of packets whose cb value was not the expected one: the only
ones were packets with a corrupted ESP trailer (from a separate sender
bug), each of which cost that packet only. Before the change, one such
packet with next header 146 made an SA drop all traffic until it was
replaced.

The cause was found and this patch written with an AI assistant
(Claude, by Anthropic), working from our bpftrace probes and the
source; v3 follows the Sashiko review of v2. The testing is ours.

Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner packets")
Signed-off-by: Duncan Austin <da@citrus-it.co.uk>
---
v3: keep the upper half xfrm_input() computed and checked in a new
    XFRM_MODE_SKB_CB() field instead of recomputing it from the replay
    state, which the Sashiko review of v2 showed can be one too high on
    ESN SAs for a packet held in the reorder window. Now touches
    include/net/xfrm.h and xfrm_input.c as well.
v2: https://lore.kernel.org/all/20261211131747.730553-1-da@citrus-it.co.uk/
v1: https://lore.kernel.org/all/58edfdb35c1e4293e0e3f420a2d31e0a@citrus-it.co.uk/

 include/net/xfrm.h    | 7 +++++++
 net/xfrm/xfrm_input.c | 3 +++
 net/xfrm/xfrm_iptfs.c | 6 +++++-
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea..70afdd76c 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -805,6 +805,13 @@ struct xfrm_mode_skb_cb {
 
 	/* Used by IPv6 only, zero for IPv4. */
 	u8 flow_lbl[3];
+
+	/* Input only: the upper half of the ESP sequence number that
+	 * xfrm_input() checked (0 without ESN). XFRM_SKB_CB()'s
+	 * seq.input.hi shares its bytes with ihl, tos, ttl and protocol
+	 * above, so xfrm_input() keeps a copy here for the mode's input.
+	 */
+	__be32 seq_hi;
 };
 
 #define XFRM_MODE_SKB_CB(__skb) ((struct xfrm_mode_skb_cb *)&((__skb)->cb[0]))
diff --git a/net/xfrm/xfrm_input.c b/net/xfrm/xfrm_input.c
index 5ed87d513..9343491f5 100644
--- a/net/xfrm/xfrm_input.c
+++ b/net/xfrm/xfrm_input.c
@@ -700,6 +700,9 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 
 		spin_unlock(&x->lock);
 
+		/* ->protocol overwrites the low byte of seq.input.hi */
+		BUILD_BUG_ON(sizeof(struct xfrm_mode_skb_cb) > sizeof(skb->cb));
+		XFRM_MODE_SKB_CB(skb)->seq_hi = XFRM_SKB_CB(skb)->seq.input.hi;
 		XFRM_MODE_SKB_CB(skb)->protocol = nexthdr;
 
 		err = xfrm_inner_mode_input(x, skb);
diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index b5957d013..74e78bf4a 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -219,11 +219,15 @@ static u32 __trace_ip_proto_seq(struct iphdr *iph)
 }
 #endif /*TRACEPOINTS_ENABLED*/
 
+/* The 64-bit ESP sequence number of an input skb. The upper half is the
+ * copy xfrm_input() keeps in XFRM_MODE_SKB_CB(): by the time the mode's input
+ * runs, XFRM_SKB_CB()'s seq.input.hi has been overwritten by ->protocol.
+ */
 static u64 __esp_seq(struct sk_buff *skb)
 {
 	u64 seq = ntohl(XFRM_SKB_CB(skb)->seq.input.low);
 
-	return seq | (u64)ntohl(XFRM_SKB_CB(skb)->seq.input.hi) << 32;
+	return seq | (u64)ntohl(XFRM_MODE_SKB_CB(skb)->seq_hi) << 32;
 }
 
 /* ======================= */

base-commit: bc86677763374a47d1722270f7bc5d37d586708a
-- 
2.43.0
