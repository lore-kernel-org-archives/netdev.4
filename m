Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.8.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737874;
	b=kR2lTVT1KQkd/X6T3f+LQEqD0osU9220hqr5POaGyKl5Ut7mlry61jsksioM3ltwGX1x
	 Ko9gIobBm/j8nWvXNn90bVEjVs/9AtjUbeqwWsLvYR8ya/qSmMwHtCHyByScfrCWV3qPy
	 6VfILWMeqSg/tibObjj5D7JLck44r6B2Ygwtx9AFXGVKocNRwkWbfZFtlWdbK6+cOAdLD
	 FiDs0HD1daiUKbLFefA+Kq6mJ9tF/vasg27zEQorMlTSFMatUBYBq9ofMR6ljujSzVv63
	 yNUERWrSoqoXpntfu5cdE1glKTcRMS46G93AzvvQ+izjzmaCLF3AoAA8NLRmI24BFgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737874;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Citrus-Version:X-Citrus-ID:
	 X-Citrus-Virus-Scanned:X-Citrus-Spam-Score:X-Citrus-Spam-Report:
	 X-Citrus-Spam:X-Citrus-Trust;
	bh=TGfZiMFfCNgI1DUd907vHgYtxAtFhUvsx4hs4X4Y8LU=;
	b=Kb5CmJ0smRyltNfE5HbhPBOENTMXt2mOc6A13sEIcxpMUiWDCDB27m4ufNI26Q52mzDW
	 hnXW8RYgTCFioRDmnq+a92PDf/X0UpKcIwQHIjnlHaN0C8wwXRceFs1igBxCxBQHdkBf8
	 mnJv5XDXXZgD22wDLA61YmvmpBD7jVXAcd3CoUBufY8vTC9E8rjJFjyx+9iPDHLoxmC/g
	 8/xaB7U1i5KrtqeO/FGqChA1ApXLMn6+kvcNvHeHI5QS/JfCv6I44NgXdWI/mqdD2z10H
	 7fFfDPkJdjRgo6zkWy6Xw5AVPzmvCsKH8/NBxrT9q2qcHfzdGd+2TC2BQzEPZWnNmMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=JV4jLePF;
	arc=none smtp.remote-ip=159.8.160.46
Received: from mail.citrus-it.net (trinidad.citrus-it.net [159.8.160.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5324B606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5324B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=JV4jLePF
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1796737829;
	bh=15hqSctydAas7bS3F7yPGxLBlkJJaw6U41RLRbO2Oyg=;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Transfer-Encoding:Content-Type;
	b=JV4jLePF8FCyt35zMsgoqKndr91G2vmcOykNGXCs8Gx41JQ+WEP9xdC+Z5I13e774
	 urIfsFreRQpg/5ruy7Yw7ocRQdYI+P5RxzpdcTNbjknTuewYxMB3afCZOTikdI9RJy
	 J2dM8xKk3yp7daFnOD05ibfv5NJhVh90F2JvPMA4=
Received: from webmail.citrus-it.net (scorpion.citrus-it.net [141.125.147.104])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6B8DoSjQ007656
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 13:50:28 GMT
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:50:28 +0000
From: da@citrus-it.co.uk
To: da@citrus-it.co.uk, steffen.klassert@secunet.com,
        herbert@gondor.apana.org.au
Cc: davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, willemb@google.com, horms@kernel.org,
        netdev@vger.kernel.org, ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: iptfs: unshare a cloned skb before changing its
 frag_list
In-Reply-To: <1e2c2c647e8de6b5fbc7c534a072ffa1@citrus-it.co.uk>
References: <1e2c2c647e8de6b5fbc7c534a072ffa1@citrus-it.co.uk>
Message-ID: <28d47c475d917c403d8c9d774b7b0d61@citrus-it.co.uk>
X-Sender: da@citrus-it.co.uk
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Citrus-Version: 6.0.708f41c
X-Citrus-ID: 106B8DoSjQ007656
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -4.1
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3,TXREP -0.778
X-Citrus-Spam: False
X-Citrus-Trust: Trusted

iptfs_output_queued() turns the first queued inner packet into the
outer packet and attaches the following inner packets to its
frag_list. It also re-homes the frag_list of an inner packet it
appends. Neither checks whether the skb is a clone, so when it is,
the frag_list being changed lives in a skb_shared_info that other skbs
still use.

Locally generated TCP is the common case: TCP hands IP its transmit
clones and keeps the original on its retransmit queue, and a
retransmission is another clone of that original. The original and
its siblings then appear to carry a frag_list that belongs to an IP-TFS
outer packet. When a sibling is itself dequeued, IP-TFS re-homes that
list into another outer packet and subtracts its length from the
sibling, leaving it with len 0 (or wrapped below 0) while its data and
tail pointers still describe its own linear data. ESP then writes its
trailer at the stale tail, while the scatterlist maps the skb from
its data, so the trailer actually encrypted is the start of an inner
IP header. The same frag_list members also end up referenced from more
than one place.

Seen with iperf3 run on the tunnel endpoint itself through an IP-TFS
SA: the receiver decrypts the ESP trailer as pad length 69 and next
header 32 (0x45 0x20, an IPv4 header with DSCP CS1) for 1 in roughly
35,000 to 550,000 outer packets, depending on load. Forwarded traffic
was not affected (no clones).

Unshare the skb with pskb_expand_head() before it becomes the outer
packet, and before re-homing the frag_list of a cloned inner packet.

Tested on Ubuntu 7.0.0-44-generic, where this code is the same as
mainline, with a module parameter to switch the change on and off
and the receiver counting wrong next headers: 0 in 24.7 million
outer packets with the change, 102 in 22.3 million without; at the
sender, outer packets with an emptied frag_list member: none with the
change, present without. Throughput was unchanged (7.9 to 8.6 Gbit/s
over a 9000-byte path). The mainline version builds without warnings
(W=1) but has not been run.

The cause was found and this patch written with an AI assistant
(Claude, by Anthropic), working from our bpftrace probes, instrumented
builds and the source; the testing is ours.

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress)
handling")
Signed-off-by: Duncan Austin <da@citrus-it.co.uk>
---
 net/xfrm/xfrm_iptfs.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a182..8a278cb7e90 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2246,6 +2246,18 @@ static void iptfs_output_queued(struct xfrm_state
*x, struct sk_buff_head *list)
 		 * dealing with any fragmentation into multiple outer packets
 		 * if necessary.
 		 */
+		/* The first inner packet becomes the outer packet and further
+		 * inner packets are attached to its frag_list. A clone (e.g.
+		 * TCP's transmit clone of its write-queue skb) shares
+		 * skb_shared_info with its siblings, so unshare it first.
+		 */
+		if (skb_cloned(skb) &&
+		    pskb_expand_head(skb, 0, 0, GFP_ATOMIC)) {
+			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTERROR);
+			kfree_skb(skb);
+			continue;
+		}
+
 		if (iptfs_first_skb(&skb, xtfs, mtu))
 			continue;
 
@@ -2290,6 +2302,16 @@ static void iptfs_output_queued(struct xfrm_state
*x, struct sk_buff_head *list)
 
 			__skb_unlink(skb2, list);
 
+			/* Re-homing skb2's frag_list below changes it, so
+			 * unshare a cloned skb2 first (see above).
+			 */
+			if (skb_has_frag_list(skb2) && skb_cloned(skb2) &&
+			    pskb_expand_head(skb2, 0, 0, GFP_ATOMIC)) {
+				XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTERROR);
+				kfree_skb(skb2);
+				continue;
+			}
+
 			/* Consider the buffer Tx'd and no longer owned */
 			skb_orphan(skb);
 
-- 
2.43.0

Regards,

Duncan Austin
da@citrus-it.co.uk
-- 
Citrus IT Limited | +44 (0)333 0124 007 | enquiries@citrus-it.co.uk
Rock House Farm | Green Moor | Wortley | Sheffield | S35 7DQ
Registered in England and Wales | Company number 4899123

