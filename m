Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.125.147.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995116;
	b=FCXpZIAXuYNaGXLxl2ipHb2VlCgn1MkuEkyesN4nSX/tKxtuQBW1leuBOxm7uRzLJvTz
	 janD89ny9hlu58vHTchDqozkcNyez2S+iszd41ZeNWN20QzU9byd6aiYInhdorGC7U+56
	 Xs9PogD6y19XDLWqh+CfoW1IS/2xMUbMz6XdN63MbOOXAAcASFnfwVNECYr7RJbmcid0+
	 172FY/L3OR4Hz9kN6MdJDIYYoujDj/LZtRiHJJIhrb/CxCvBiQvaoNQUqEdQ2qHJyrnwQ
	 wkW0cY79paL1k4Ku6L+3L/VF6XdO7nDDyxW6Doo8KTVHxqp4ESfRp2oYwcuijKfxuOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Citrus-Version:
	 X-Citrus-ID:X-Citrus-Virus-Scanned:X-Citrus-Spam-Score:
	 X-Citrus-Spam-Report:X-Citrus-Spam:X-Citrus-Trust;
	bh=g/zf1JrKVUHLVaso2U/o58sUA1QoDmifJv8EmSRrXGk=;
	b=ypkOsk//cMBEKGEItI/6IhHd0DsvPYbMjNnn2U98sHDDJO68GctTMeN+2vMSfXzuO/Oh
	 W09bFKIKmp4GflmmFHV/UCrudb1q3Soqnw8hVRRqX63kStOa37gzhSGq+2Nwa2cCz9rXo
	 nUG0jixq1LPC2rqLVNaV5N76yFCWzNu6lU3IlHYGxD2H9Ag55FI1h9mqvDfpRyPQIu0mk
	 EkAqKpj85yAAwVfef/LMWtFAxvAj0pN482AAM+YsG1KwFnPDZLhjoNMOrfbt9yptIcTiX
	 nkDYfzPMrxDsREipyOW5ZFoZ7LNFJkxqCicitOws5g9ZDozhaSpUVaz3TOq8GfMxbyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=VF++UNKM;
	arc=none smtp.remote-ip=141.125.147.104
Received: from mail.citrus-it.net (scorpion.citrus-it.net [141.125.147.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697E5606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 697E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=VF++UNKM
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1796995072;
	bh=1FEo7yWkWSc89FRUfMDBIvKSO/NgaP49Nl0faLGrBow=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=VF++UNKMAmVbDx7wYqZWkgR8hOaTcOu3ed6Ddk779t8nrc7IK0pJJF9ix+iwZIh5h
	 gGH5l5drpIiuzFmZ8FsasxfEKe0vZfd6gnTWZ5m1M6DTMsM7QmhkOP6cM6/nnHz0h8
	 JgZt7MbsZek/ASQGlIB7oDMp9/3MWbHYTUY27/LQ=
Received: from ibm2-cl8012-fil-03.pve.eticore.cloud (99.b5.089f.ip4.static.sl-reverse.com [159.8.181.153])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6BBDHnHe023600
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 13:17:52 GMT
From: Duncan Austin <da@citrus-it.co.uk>
To: steffen.klassert@secunet.com, herbert@gondor.apana.org.au
Cc: davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
        ipsec@lists.linux.dev
Subject: [PATCH ipsec v2] xfrm: iptfs: don't take the sequence number's upper half from skb->cb
Date: Fri, 11 Dec 2026 13:17:47 +0000
Message-ID: <20261211131747.730553-1-da@citrus-it.co.uk>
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
X-Citrus-ID: 116BBDHnHe023600
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -3.7
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3,TXREP -0.386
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

Recompute the upper half with xfrm_replay_seqhi(), as xfrm_input()
does before it stores it (it returns 0 without ESN).

Tested on Ubuntu 7.0.0-44-generic, where this code is the same as
mainline, with an equivalent change and a counter of packets whose
cb value was not the expected one: over 190 million packets, the only
ones were packets with a corrupted ESP trailer (from a separate sender
bug), each of which cost that packet only. Before the change, one such
packet with next header 146 made an SA drop all traffic until it was
replaced. Only non-ESN SAs were tested. The mainline version builds
without warnings (W=1) but has not been run.

The cause was found and this patch written with an AI assistant
(Claude, by Anthropic), working from our bpftrace probes and the
source; the testing is ours.

Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner packets")
Signed-off-by: Duncan Austin <da@citrus-it.co.uk>
---
v2: no code changes. Resent with git send-email: v1 was line-wrapped by
my mail client and did not apply. Rebased onto ipsec master.
v1: https://lore.kernel.org/all/58edfdb35c1e4293e0e3f420a2d31e0a@citrus-it.co.uk/

 net/xfrm/xfrm_iptfs.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 1e286403929..6e6fd30d304 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -219,11 +219,17 @@ static u32 __trace_ip_proto_seq(struct iphdr *iph)
 }
 #endif /*TRACEPOINTS_ENABLED*/
 
-static u64 __esp_seq(struct sk_buff *skb)
+/* The 64-bit ESP sequence number of an input skb. The upper half is not
+ * taken from XFRM_SKB_CB(skb)->seq.input.hi: those cb bytes are shared with
+ * XFRM_MODE_SKB_CB()'s ihl/tos/ttl/protocol, and xfrm_input() has stored the
+ * ESP next header in ->protocol before calling the mode's input. Recompute
+ * it from the replay state instead (0 without ESN).
+ */
+static u64 __esp_seq(struct xfrm_state *x, struct sk_buff *skb)
 {
-	u64 seq = ntohl(XFRM_SKB_CB(skb)->seq.input.low);
+	__be32 low = XFRM_SKB_CB(skb)->seq.input.low;
 
-	return seq | (u64)ntohl(XFRM_SKB_CB(skb)->seq.input.hi) << 32;
+	return (u64)xfrm_replay_seqhi(x, low) << 32 | ntohl(low);
 }
 
 /* ======================= */
@@ -993,7 +999,7 @@ static bool __input_process_payload(struct xfrm_state *x, u32 data,
 	first_skb = NULL;
 	defer = NULL;
 
-	seq = __esp_seq(skb);
+	seq = __esp_seq(x, skb);
 
 	/* Save the old mac header if set */
 	old_mac = skb_mac_header_was_set(skb) ? skb_mac_header(skb) : NULL;
@@ -1263,7 +1269,7 @@ static void iptfs_input_ordered(struct xfrm_state *x, struct sk_buff *skb)
 	xtfs = x->mode_data;
 	net = xs_net(x);
 
-	seq = __esp_seq(skb);
+	seq = __esp_seq(x, skb);
 
 	/* Large enough to hold both types of header */
 	ipth = (struct ip_iptfs_hdr *)&iptcch;
@@ -1458,7 +1464,7 @@ static void __reorder_future_fits(struct xfrm_iptfs_data *xtfs,
 				  struct sk_buff *inskb,
 				  struct list_head *freelist)
 {
-	const u64 inseq = __esp_seq(inskb);
+	const u64 inseq = __esp_seq(xtfs->x, inskb);
 	const u64 wantseq = xtfs->w_wantseq;
 	const u64 distance = inseq - wantseq;
 	const u32 savedlen = xtfs->w_savedlen;
@@ -1509,7 +1515,7 @@ static void __reorder_future_shifts(struct xfrm_iptfs_data *xtfs,
 				    struct list_head *list)
 {
 	const u32 nslots = xtfs->cfg.reorder_win_size + 1;
-	const u64 inseq = __esp_seq(inskb);
+	const u64 inseq = __esp_seq(xtfs->x, inskb);
 	u32 savedlen = xtfs->w_savedlen;
 	u64 wantseq = xtfs->w_wantseq;
 	struct skb_wseq *wnext;
@@ -1655,7 +1661,7 @@ static void iptfs_input_reorder(struct xfrm_iptfs_data *xtfs,
 				struct list_head *freelist)
 {
 	const u32 nslots = xtfs->cfg.reorder_win_size + 1;
-	u64 inseq = __esp_seq(inskb);
+	u64 inseq = __esp_seq(xtfs->x, inskb);
 	u64 wantseq;
 
 	assert_spin_locked(&xtfs->drop_lock);
-- 
2.43.0

