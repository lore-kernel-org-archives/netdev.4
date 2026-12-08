Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.8.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738833;
	b=0ye19RMEhuvwEl3QrxyrY1Mgi7iQmD9g5JH5//lQD6qSSppKNQ8nOWWoKDdP4j03cVn4
	 EOLnDFdmoQhGoUbVg1xOKe9WFlzSXhfZ5o5Fcq08+MjLojM/XX/KuWfrz5WKy117Wn+ga
	 seUn2OCW9QNEcdQtSCb/K4z7htnR3pWBiIYtfIisD5/NAxHA0f/REIX4SztA1PITFUiOb
	 0TX7maxvTOR64OpyzFWdIwlMis5/6jY2/3zsfa91gINoIKyv0qEzU6QCWGNQEhdT0imid
	 rBpJ+kFli0hrIaNyIfUU+Cpw6zr8iqV4fOI7vGHmLFMsvM0vznmo4bL+MOXuBtyfJsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738833;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding:
	 X-Citrus-Version:X-Citrus-ID:X-Citrus-Virus-Scanned:
	 X-Citrus-Spam-Score:X-Citrus-Spam-Report:X-Citrus-Spam:
	 X-Citrus-Trust;
	bh=HJZt0ICRtERXtXlmvdyqfcBX/wgSCyCmcGx5/nds/uk=;
	b=SRJrWIttaPzQPy3zuU4x7WT6kKKK56DkWi1OuC2+9XEL41snsUUJmv3845muidwG3sAx
	 bZYbmMiLigw/dV0HuD73tWBDe/ePdjr0CIACqwpE1cDLYEUD23JPMq0dON4DafC8nTpL/
	 YjYDQdknhxnkmAHELoIlskJsGpzw1ka2PVGjwWx9hxH5YKNOm9E/u8K8XYeYlEV2XbMSa
	 WVsoN+KfU6JYlK7SW9ljxzSEfv7zLD2/kLv9BcHnqwusyOgXxqLzrVnNg1OKgwFjEmJG1
	 dEFU6WC7X/IUPmTnrID0Z+lklKojJXoUxSZ19sPVplJ8nDLIpR0dQvklngpao2Nx0PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=IJmmLVrj;
	arc=none smtp.remote-ip=159.8.160.46
Received: from mail.citrus-it.net (trinidad.citrus-it.net [159.8.160.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7976D606A6A8
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7976D606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=IJmmLVrj
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1796738808;
	bh=7WU9jW42vZPzzWTQ6KyTzTyTlpmFphYFSJifhYmcoKI=;
	h=MIME-Version:Date:From:To:Cc:Subject:Message-ID:X-Sender:
	 Content-Transfer-Encoding:Content-Type;
	b=IJmmLVrjrVcz7hOxcZg8oURfPqBJJwSX+1j9aLcxTCmj+BBkLXVzFFyckle3yMiTG
	 BYIsexbIaXQd3xongWq1DacbZwmhS32dcq8uFMjv1KvVDNUUxnXwj5CnCvIxm8fKlD
	 JagqpTRhZjPAbhW1KaDdUy6Ru2qUA8r5II9ljAHs=
Received: from webmail.citrus-it.net (scorpion.citrus-it.net [141.125.147.104])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6B8E6lcn009015
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 14:06:47 GMT
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:06:47 +0000
From: da@citrus-it.co.uk
To: da@citrus-it.co.uk, steffen.klassert@secunet.com,
        herbert@gondor.apana.org.au
Cc: davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, willemb@google.com, horms@kernel.org,
        netdev@vger.kernel.org, ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: iptfs: don't take the sequence number's upper
 half from skb->cb
Message-ID: <58edfdb35c1e4293e0e3f420a2d31e0a@citrus-it.co.uk>
X-Sender: da@citrus-it.co.uk
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Citrus-Version: 6.0.708f41c
X-Citrus-ID: 106B8E6lcn009015
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -4.1
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3,TXREP -0.78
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

Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner
packets")
Signed-off-by: Duncan Austin <da@citrus-it.co.uk>
---
 net/xfrm/xfrm_iptfs.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a182..494ac0aabea 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -219,11 +219,17 @@ static u32 __trace_ip_proto_seq(struct iphdr *iph)
 }
 #endif /*TRACEPOINTS_ENABLED*/
 
-static u64 __esp_seq(struct sk_buff *skb)
+/* The 64-bit ESP sequence number of an input skb. The upper half is
not
+ * taken from XFRM_SKB_CB(skb)->seq.input.hi: those cb bytes are shared
with
+ * XFRM_MODE_SKB_CB()'s ihl/tos/ttl/protocol, and xfrm_input() has
stored the
+ * ESP next header in ->protocol before calling the mode's input.
Recompute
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
@@ -978,7 +984,7 @@ static bool __input_process_payload(struct
xfrm_state *x, u32 data,
 	first_skb = NULL;
 	defer = NULL;
 
-	seq = __esp_seq(skb);
+	seq = __esp_seq(x, skb);
 
 	/* Save the old mac header if set */
 	old_mac = skb_mac_header_was_set(skb) ? skb_mac_header(skb) : NULL;
@@ -1246,7 +1252,7 @@ static void iptfs_input_ordered(struct xfrm_state
*x, struct sk_buff *skb)
 	xtfs = x->mode_data;
 	net = xs_net(x);
 
-	seq = __esp_seq(skb);
+	seq = __esp_seq(x, skb);
 
 	/* Large enough to hold both types of header */
 	ipth = (struct ip_iptfs_hdr *)&iptcch;
@@ -1441,7 +1447,7 @@ static void __reorder_future_fits(struct
xfrm_iptfs_data *xtfs,
 				  struct sk_buff *inskb,
 				  struct list_head *freelist)
 {
-	const u64 inseq = __esp_seq(inskb);
+	const u64 inseq = __esp_seq(xtfs->x, inskb);
 	const u64 wantseq = xtfs->w_wantseq;
 	const u64 distance = inseq - wantseq;
 	const u32 savedlen = xtfs->w_savedlen;
@@ -1492,7 +1498,7 @@ static void __reorder_future_shifts(struct
xfrm_iptfs_data *xtfs,
 				    struct list_head *list)
 {
 	const u32 nslots = xtfs->cfg.reorder_win_size + 1;
-	const u64 inseq = __esp_seq(inskb);
+	const u64 inseq = __esp_seq(xtfs->x, inskb);
 	u32 savedlen = xtfs->w_savedlen;
 	u64 wantseq = xtfs->w_wantseq;
 	struct skb_wseq *wnext;
@@ -1638,7 +1644,7 @@ static void iptfs_input_reorder(struct
xfrm_iptfs_data *xtfs,
 				struct list_head *freelist)
 {
 	const u32 nslots = xtfs->cfg.reorder_win_size + 1;
-	u64 inseq = __esp_seq(inskb);
+	u64 inseq = __esp_seq(xtfs->x, inskb);
 	u64 wantseq;
 
 	assert_spin_locked(&xtfs->drop_lock);
-- 
2.43.0

Regards,

Duncan Austin
da@citrus-it.co.uk
-- 
Citrus IT Limited | +44 (0)333 0124 007 | enquiries@citrus-it.co.uk
Rock House Farm | Green Moor | Wortley | Sheffield | S35 7DQ
Registered in England and Wales | Company number 4899123

