Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889084;
	b=Z256bzPoJnK6fkbNshFaqdQKjjGpmWVmYjmSCxpbilk0mQciQKvWrrcHR9Pq41o0CsSz
	 Yc6FzAESxqNts5HTaKlF4dixZT08ufyzqA05n2bmxyPkb9DdEoGUHAE5ZRiE0KyaWrlWI
	 F9NW4Ie5ticP1dlwbzVcXjfMXYOWE8BDHqlhXkWj+SR/WvwjdBUjQJSE65XQHbLf8d4Id
	 Py+u1zjhk5Aqo4+bhNTsyg6JZlri0tSvUGl8MojzhqfqQX1c69y1diGWYzbdnCutkbuhU
	 M6ch3Xk7dvc1CAsSYxJE1NKj3AKjREKbf6xFzWkNiKteh4ciK+QOy2MY/a2Ja/iGD/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qo5fUpus7qS0Pn6xQ1ll5l5POOQwmIhQ5CYw9HnwjLc=;
	b=k3SQUqZnQphWVjcdab/3Bbfk+6diWfoBkO7oFJrZ3m7HoNN3xNUUkNFUkFAch3S3Z/m0
	 RgwehCULi6RYQnvxRRxmh0yzYiGotSJbngp7qRatpWJMxP1WQFE3EM9pBcIW9t7QkxDVq
	 x0LV0Y1ZqdNNIL64pTWHzbKYIt05KMxKxWRFfsuYbW3uneNUkvjr73gOxjneoYcT8sZdw
	 ImiOTls2qzzzHi2umtkHoMS9x8dmnvBQKQkyHqAgmCQVQSNGpod920jbMAZrM/B6fq8MC
	 KCbwzMFwu/NWywYBI1pKNsIeZ8RGFwolgk5i/5Ktg3ev/DVHxoCT5d86OdSxM3BRrbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QH6nVsJ9;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B2E606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B2E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QH6nVsJ9
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f05bc71e01so11159905ad.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 23:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796889082; x=1797493882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qo5fUpus7qS0Pn6xQ1ll5l5POOQwmIhQ5CYw9HnwjLc=;
        b=QH6nVsJ9rD+31LB2HRkeHal3nA/j47WKohpUfWh/dDmDZVDiJrK/LFDm9BlqzSEv2d
         9ZeOC+51h0nNJtsAyUt5sWTgQQb4idpuJkoPrpQwmdikvITetZ0Skxp14vN8CxKlLxux
         B/ux9S858yOM+FP+33NASGJuHE1sQxKDITRHY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889082; x=1797493882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qo5fUpus7qS0Pn6xQ1ll5l5POOQwmIhQ5CYw9HnwjLc=;
        b=2a6fwdXeIks5EtBPt5mwXU+JCIWB8GPe5NhulT2rYe6J2Eh9/q52uPh85XRFFQOMEu
         wmHkEPnXFWbrIAL+57rm9YFHOmsoKjHvsBtsLOzYwN399Ukwd6ApY7GX3grMOVcPIXXt
         Xbs9Nvw/zz3ZETyAXcTd2v6IBVrkrNdGsx9ALTEP3f7Cw9k0vrKkyJ+hpjz3RsOVC7AK
         5uShV+irSg7XAtDiYtkm5IpgOGzhAIYT9dPNUCQ6czQpQZFtc/XztQyX25I7AqGojneC
         fuM1dk4aQHuFGG/t+4UnUdKqw4hzta8okpZSL+lCEYKBIN2Q+JsX9n4f+OLUOSXmycJz
         e6QQ==
X-Forwarded-Encrypted: i=1; AL+hErG7BgvN2ege8IpXaV9kk6n29D078v+jQ3ebbTbqGfRDDmre5W+J2sVUn+PdC6pPf3/jrOlohOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtGDGB0cwlwndz0dBTLfinkArXS9N+NONDb6dFbcZlDja39gqp
	j4tVRdpHOhOZHBRy7PJcrLD2nCGJ1fgCwjpG1lW/vnRtAUDwmnv1NQpkoKoje9aHnqY=
X-Gm-Gg: AZFdTZey4QGEx1gKfn/B2w+oZx7jYzYSPD6SbNh0vVfRS3zYOtPBMs1vSPEjqhAYRLF
	yT/7AojogmitvlPzhSczIxW7uPpDLirVM9MIDsSa9f6crt8GMQQZbQdeBvgyudAd9xhb2597nA4
	OGRbS1cTpr3Z3KAKP4FYbUSoJdcoR7TnEseeUopo/vZcF4D7VaKDXwDlMvZjY34DtikvIlzOC93
	wdxDrb1VBHWwd2GnwNv3Sg4WHoaiEO9XbwyEFgyFQu7iwLqOvX1Dh/2UwPC+RZGWj2AmCYsUcW8
	mEI07cNRkGhNS37SNU0Tm3yL1v24NKNSol3QBXI8OO3cooNXBl0RUyiReeQ6Zw6TZ0Kk438QQcb
	kuIJOiTQ9XoRw/5AHs7tdouHjfavwHuM2PxnSvB1ZsHW2Vaf3ND5jxTrkFtUO9bO14JTA2SgRo9
	ZQJkMyTpKtRjY381Ep9hZNUvprYOAX9/QlZvVLY2wTH5aANsR/5zKiToyK/NZsJxIhzzdDXlNHz
	uikKL9Gl6zIv1fiztBu6ug+tJsP8LTtRzqmQHbMpxOqbZ4bR1xYcJO2CsHySd+THXTJ1FDXEBKj
	UtlYBFunH7PRyya1AAZmS9H1kUw+sRbFjGuCNpHZ7b5a1BeOqkVN1ndLB+jc7f6rcCMUAIULZY0
	OEOFJKjGuW4Kj0i/16Oaf8eQ692LzYgFehayfcpiYI7WD0ZZ7QLJmL42CngkleYzT
X-Received: by 2002:a17:902:fd8b:b0:2f0:59dd:4d07 with SMTP id d9443c01a7336-2f42c58cbb4mr50722895ad.38.1796889082425;
        Wed, 09 Dec 2026 23:51:22 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm33710915ad.55.2026.12.09.23.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:51:20 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Christian Hopps <chopps@labn.net>
Subject: [PATCH ipsec] xfrm: iptfs: fix KASAN slab-out-of-bounds write of the mac header
Date: Thu, 10 Dec 2026 13:21:14 +0530
Message-Id: <20261210075114.2258219-1-piyus@iiitd.ac.in>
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

When __input_process_payload() puts an inner packet into a new skb, it
copies the outer mac header in front of it:

	skb_set_mac_header(skb, -first_skb->mac_len);
	memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);

The new skb comes from iptfs_alloc_skb() with only
XFRM_IPTFS_MIN_L2HEADROOM bytes of headroom, 80 on x86-64.  Nothing
checks that the mac header fits, and it can be longer.  For example,
when the ESP packet arrives through a pim6reg device, the mac header
covers the outer IPv6 header, its extension headers and the PIM header.

skb->mac_header is a u16 offset from skb->head.  If mac_len is larger
than the headroom, the offset wraps, and the memcpy() writes mac_len
bytes about 64 KB past skb->head:

  BUG: KASAN: slab-out-of-bounds in __input_process_payload+0x4d0/0x13a0
  Write of size 248 at addr ffff888048ff4f58 by task poc/9634
   __input_process_payload (net/xfrm/xfrm_iptfs.c:1151)
   iptfs_input_ordered (net/xfrm/xfrm_iptfs.c:1296)
   iptfs_input (net/xfrm/xfrm_iptfs.c:1733)
   xfrm_input (net/xfrm/xfrm_input.c:705)
   xfrm6_esp_rcv (net/ipv6/xfrm6_protocol.c:119)
   ip6_mc_input (net/ipv6/ip6_input.c:640)

A user in a user namespace can trigger this.  We did it with a pim6reg
device and a hop-by-hop header in the outer packet.  The bytes written
come from that packet.  In one run they landed in a live struct file.

Make room with skb_cow_head() before building the mac header.  If that
fails, drop the inner packet and count an input buffer error.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel egress) handling")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on d70570cf8003 with KASAN.  Our fuzzer's program sends ESP in
GRE in GUE, with 40 bytes of IPv4 options, to gre0 as root (mac_len 84).
KASAN reported in 15 of 23 runs before the fix and in none of 30 after.
Through pim6reg, as uid 65534 in a new user and network namespace,
mac_len 96 and 248 gave reports before the fix and none after.  With
mac_len 96 the inner packets are still delivered.  Ping through an
IPTFS tunnel over veth behaves the same on both kernels.
Reproducer available on request.

 net/xfrm/xfrm_iptfs.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a1829..deffdc00c1e4 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1155,6 +1155,13 @@ static bool __input_process_payload(struct xfrm_state *x, u32 data,
 			skb->protocol = protocol;
 			if (old_mac) {
 				/* rebuild the mac header */
+				if (skb_cow_head(skb, first_skb->mac_len)) {
+					XFRM_INC_STATS(net,
+						       LINUX_MIB_XFRMINBUFFERERROR);
+					kfree_skb(skb);
+					data += capturelen;
+					continue;
+				}
 				skb_set_mac_header(skb, -first_skb->mac_len);
 				memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
 				eth_hdr(skb)->h_proto = skb->protocol;
-- 
2.34.1

