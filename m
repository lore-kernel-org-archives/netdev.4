Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913029;
	b=fJXCmc1/RBFjjTXUtantVnbe5vPQlqojaNuFaj8/vTKHSwe+lBH8qEBnWeahMHob6GvB
	 ULL+3eIkk1rdNQNjezXDsS5Z0hkb/J/476S+c131aIM/b+ZyXCdeSBQ6jS0PuBCY795aw
	 scDTKcJfQ77XtZG/vNYsUtV60O2i0DfwRvE6VJIzF9jpdXuy4R8jRP9Av1in25OWEMehf
	 wnmo2UPFYhz6Td2+hqYpBDI9NjaAR2c+4aBGKPntlx6RYEc40aRgE3qlW6xJz8XFqlQ//
	 7z47CYbxITpTW+qtUCGYs5xsekg16IZEYZM86tHA8z8twIUQO08S/58dCXhU/wy1lfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913029;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=RlZzFyjlSXEnmAsjRdI9j/8r7MiA3rxsNLNMvwhx74Q=;
	b=XDQz8VgIUY5SwAcke4NEmaTaiIMpEccY8/eNU4x/SP7NLAW5IyKNgKyC9DqSpwo/xLtr
	 ZePRPbcPi7K4u7NS290/uK2JdP5Ym0edo/AnUCEpDm/lfmd6vzR6CRHbTuy0wdqKGSzM6
	 KR33XyS6mxLrQUEQge+Q0T31WMnWsLzBtOy/EJUCqO9I7hLKaBcQqjfshIySrn/jI2s5l
	 3P+lKYZXF7YBsQwadigtEHenrPQtkIBVzp7xXAA3JYjh2j+qyeoAGog0gpfQuGnCDWDtA
	 hUlwhDhBNcju0/n51RDGGiSMFGTjGgV8+JtVBmF8SGq7BbIs/xVQeze73kIWqsJm+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cJXrQZHs;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD549606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD549606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cJXrQZHs
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jlZqZ13zkzMm5G;
	Thu, 10 Dec 2026 15:30:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796913019;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RlZzFyjlSXEnmAsjRdI9j/8r7MiA3rxsNLNMvwhx74Q=;
	b=cJXrQZHsFKDHl2mFvTw30BBWsCzGmff3rXdhpJhKYdsBnqJdbPHmCNK/8UG+TOD+Yqk3jg
	+xCLxLk7VN6rmQxhEhFq7qC1THUZbCZIOs2t8NBZp9/qQRZoKDVLqohs4Sx6mhRuNSZhRP
	Lw3YORACyD1dsWww2So5lrx7CflNFAORUWvAJ+UG/9sShswzaB+eLcvRqhFX7D+q+3Y8I5
	CltvDa84m8F1PD5ZJERhZgD8KmZOSsEFpWh0kzrXdtGUqEVq7cqmLpwmhPyI9b0bSoZrUh
	9gKgpsS3oWPtGbKxhBr+3MtNR+kT6rhUl3h+Q7K4pSVALR2X77by1pjqtRUtsw==
From: Qing Ming <a0yami@mailbox.org>
To: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	alex.aring@gmail.com,
	netdev@vger.kernel.org,
	a0yami@mailbox.org
Subject: [PATCH net] ipv6: rpl: fix stale IP6CB offsets after in-place SRH rebase
Date: Thu, 10 Dec 2026 22:29:59 +0800
Message-Id: <20261210142959.254926-1-a0yami@mailbox.org>
X-Mailer: git-send-email 2.34.1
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
X-MBO-RS-ID: 9cabae847318d0e43d8
X-MBO-RS-META: xyo3a98uhuwt5i6xpaczg4omgtsxtbp1

ipv6_rpl_srh_rcv() rebuilds the packet in place to reinject it towards
the next segment, but the layout-relative IP6CB offsets (nhoff, srcrt,
dst0, dst1) are left describing the pre-rebase layout written by the
earlier hop-by-hop and destopt handlers.  Delivery then resumes at the
stale offsets: ip6_protocol_deliver_rcu() reads
skb_network_header(skb)[nhoff] one byte past the skb head when the
hop-by-hop header is long enough, and xfrm6_transport_finish() writes
the same stale byte on transport-mode xfrm completion.

With rpl_seg_enabled, send hop-by-hop + destopt + RPL SRH
(segments_left=2) so the swapped destination lands on a VRF device's
local address and the IFF_LOOPBACK self-heal, which re-walks the
compressed header and fixes up nhoff, is bypassed.  KASAN reports:

  [   49.046030] BUG: KASAN: slab-out-of-bounds in ip6_protocol_deliver_rcu+0x10b1/0x11c0
  [   49.050097] Read of size 1 at addr ffff8880072ecc08 by task send_rpl_kasan/196
  [   49.054671] CPU: 0 UID: 0 PID: 196 Comm: send_rpl_kasan Not tainted 7.4.0-rc6-00040-g07aa4b02beee #1 PREEMPT(full)
  [   49.054697] Call Trace:
  ...
  [   49.054814]  ip6_protocol_deliver_rcu+0x10b1/0x11c0
  ...
  [   49.054882]  ip6_input_finish+0x193/0x390
  [   49.054893]  ip6_input+0xd2/0x1f0
  ...
  [   49.054972]  ipv6_rthdr_rcv+0x2616/0x4530
  [   49.055099]  ip6_protocol_deliver_rcu+0xb82/0x11c0
  [   49.055146]  ip6_input_finish+0x193/0x390
  [   49.055159]  ip6_input+0xd2/0x1f0
  ...

The doubled ip6_input frames are the reinjection: the outer walk runs
the RPL rebase and dst_input() brings the packet back in.  The read
lands 8 bytes past the 1024-byte skb head (kmalloc-1k).

Recompute the layout-relative IP6CB offsets once the compressed header
is in place, the same way the segments_left == 0 path already updates
them.

Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Cc: stable@vger.kernel.org
Signed-off-by: Qing Ming <a0yami@mailbox.org>
---
 net/ipv6/exthdrs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 843f78d2c6c0..ad82514dd139 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -602,6 +602,14 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));
 	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
 
+	/* the rebase changed the header layout; recompute the IP6CB offsets */
+	chdr = (struct ipv6_rpl_sr_hdr *)skb_transport_header(skb);
+	opt->nhoff = (&chdr->nexthdr) - skb_network_header(skb);
+	opt->srcrt = skb_network_header_len(skb);
+	opt->lastopt = opt->srcrt;
+	opt->dst0 = 0;
+	opt->dst1 = 0;
+
 	ipv6_hdr(skb)->daddr = addr;
 	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
 	skb_postpush_rcsum(skb, ipv6_hdr(skb),

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.34.1

