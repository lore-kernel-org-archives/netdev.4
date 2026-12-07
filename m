Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.8.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651979;
	b=P6OKLf9geySCcBd0FjuBNPVCgeIh12NcH9bMn+hKgXuIWC0ABxxAJxegDnBeFhc3ZpTq
	 MrvLuxhZgJTKTe2UPaquTSjDBRlGJuJAjWdEHNDmNweyAFagUb3cebzPhvEUJU/8LPkcO
	 ++2OWAUzXQmKj565ubyQEW4BgdKwex8wARvs06XsHbkbq+Bs+Y26ZS3d9lqs3+uX1+4qK
	 lJETXkDGu1EJcKYcVMxaoq8eijVnv56BQnzIP6INt7TLN5DMy/fKYhIGk1lZ8j9uURN1a
	 sxjjNtVf2/Sz1L6Lu7TOWMRw+fpNZLSw7RZROkBUArEQlWA50jQcYU5dkMGajFey29Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651979;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding:
	 X-Citrus-Version:X-Citrus-ID:X-Citrus-Virus-Scanned:
	 X-Citrus-Spam-Score:X-Citrus-Spam-Report:X-Citrus-Spam:
	 X-Citrus-Trust;
	bh=iNsPgrYo+siMvQSjjQWMe9rcDrUUHe11A3gIHWfpeX4=;
	b=xnPRuGK2g9TuLza62aK+J6uRV57qc2ZbbuASRySsZ0p0gXGsKqrIG8493t6RY9ZEpn9+
	 jvDDPRN9oPwKwI5Vx0QmYmIFnf/tv84z4x135kacptAm/fLDIZFIrVUzICbaAg06LZjO2
	 7bbnQKgNyFS99jr0UiTq2Rq4paGX6xXATrqzhh3bGZli+udlUQFCVrHypYoECmBkLwrj5
	 V7n36rKCkPTNecRMY52Ulm/9H003mlBtGkA7teVJjqdHBCzivLJmc2kNvphh5Lkv8WpN/
	 asOiYhpoq3ao3kPLYf6KMTyNTX1K45/NLfOJh2AZgO6hLoH7SyR86Ntd7lr9qpTu63g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=dciUngwk;
	arc=none smtp.remote-ip=159.8.160.46
Received: from mail.citrus-it.net (trinidad.citrus-it.net [159.8.160.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B77606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=dciUngwk
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1796651931;
	bh=thXDYZkG7PQ7iul3LhkC9Mqoa2Q5r/AwFfdhuxWFBDw=;
	h=MIME-Version:Date:From:To:Cc:Subject:Message-ID:X-Sender:
	 Content-Transfer-Encoding:Content-Type;
	b=dciUngwkGnxV4zzqITTqDcywpW1Pr4oJnBUPpA7wQVpWYp/VTMATvd/wZyBNa67pF
	 8F0yQUm69VPd3MNAr6+WjrwTh/QzHLBF+tUaLEFtTJdn7HGshmndpSTq9cwxygITl6
	 XNwwLW/rW6mng+MYTqLb19CZAHMczYbq5qiOTlvo=
Received: from webmail.citrus-it.net (scorpion.citrus-it.net [141.125.147.104])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6B7DwnfR027965
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 7 Dec 2026 13:58:50 GMT
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 13:58:46 +0000
From: da@citrus-it.co.uk
To: steffen.klassert@secunet.com, herbert@gondor.apana.org.au
Cc: chopps@labn.net, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, willemb@google.com, horms@kernel.org,
        netdev@vger.kernel.org, ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: iptfs: restart the seq read at 0 in
 __input_process_payload()
Message-ID: <91795a30b0868add99b805c1d6004efe@citrus-it.co.uk>
X-Sender: da@citrus-it.co.uk
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Citrus-Version: 6.0.708f41c
X-Citrus-ID: 106B7DwnfR027965
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -3.0
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3,TXREP 0.33
X-Citrus-Spam: False
X-Citrus-Trust: Trusted

When __input_process_payload() finds that the seq read has stepped
past the start of its data (skbseq->stepped_offset), it restarts it
with skb_prepare_seq_read(save, data, tail, skbseq). skb_seq_read()
adds that start offset to every offset it is given, but the code that
follows keeps passing absolute offsets (data). The next reads therefore
go to about twice the intended offset. Past the end of the packet,
iptfs_pskb_extract_seq() or iptfs_pskb_add_frags() fails
(XfrmInError), the next header read fails (XfrmInBufferError), and the
rest of the outer packet is dropped; still inside it, the wrong bytes
would be copied into the inner packet.

The restart only happens when the outer packet is non-linear and an
inner packet starts beyond the fragment the read began in. Seen on
virtio-net receivers with a 9000-byte outer MTU: 7,754-byte outer
packets in two page fragments, the first 2,654 to 6,110 bytes long,
mostly at the start of a flow.

Restart the read at 0 instead, so that the absolute offsets stay
correct.

Tested on Ubuntu 7.0.0-44-generic, where this code is the same as
mainline, with per-site counters added: in four iperf3 runs through
the tunnel, before the fix 249 restarts, each followed by a failed
copy (XfrmInError +249), and 159 failed header reads (XfrmInBufferError
+159); with it, 703 restarts and no errors, and throughput went from
3.7-3.8 to 5.2-5.6 Gbit/s. The mainline version builds without
warnings (W=1) but has not been run.

The cause was found and this patch written with an AI assistant
(Claude, by Anthropic), working from our per-site counters, kernel log
and the source; the testing is ours.

Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel
egress) handling")

Signed-off-by: Duncan Austin <da@citrus-it.co.uk>

---
 net/xfrm/xfrm_iptfs.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a182..1be323ad9e4 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1048,12 +1048,14 @@ static bool __input_process_payload(struct
xfrm_state *x, u32 data,
 
 		if (unlikely(skbseq->stepped_offset)) {
 			/* We need to reset our seq read, it can't backup at
-			 * this point.
+			 * this point. Restart it at 0: the reads below pass
+			 * absolute offsets, and skb_seq_read() would add the
+			 * start offset to them.
 			 */
 			struct sk_buff *save = skbseq->root_skb;
 
 			skb_abort_seq_read(skbseq);
-			skb_prepare_seq_read(save, data, tail, skbseq);
+			skb_prepare_seq_read(save, 0, tail, skbseq);
 		}
 
 		if (first_skb) {
-- 
2.43.0

Regards,

Duncan Austin

da@citrus-it.co.uk
-- 
Citrus IT Limited | +44 (0)333 0124 007 | enquiries@citrus-it.co.uk
Rock House Farm | Green Moor | Wortley | Sheffield | S35 7DQ
Registered in England and Wales | Company number 4899123

