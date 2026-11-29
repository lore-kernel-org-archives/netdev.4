Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970017;
	b=28L6nYtk5+SIPgg6QyxwFlw8btwXy/gBHqgg9knkSY5FjEZuWFwJbp4gbE9uaHA01Ba6
	 fAdcj+HknZRVEr6SAhzH48GmSBiPw9Sn4Z+Gu9kPCsYM2JmHdo9S9AcTHLy7M3/vm/WqW
	 D6XDm2gwDKXStV7OIMj5Mz5hnXpyUA/aXN42a4G4kOAYuF++RbCXfCPovAEqCmy8H0yix
	 qojHYX1Ma7ypQcrV2Q6AiwlL6TOgj3XsER5YKirAbbT6ULxAwl0NyvmteErzdy+FFiigm
	 3vMIHFilDqioaF4gvQI12MVQfuZcQr566GdaBJWBaEa0JMCvRJwc8Ufqu6RKWJGwkkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UyYiAMkbjG9shviQbRCOn3bv2VBJhKyrvr3JYhUtojk=;
	b=I759hzQ9Wlu+tsSY7Uq4DLSkTL9aq1UCduG70xwq8B/3imN13Lpn71BIc4uYsMhugi2x
	 SfSfOFszHedKEySn8a1Og4Paa0Cjkcpic9iyuVZHzLg53bBBG0c67a9COsvIZWrmwNkva
	 fhhHE/J/VgjFFJ24Kr1gPZ1Xwcbns8C6JK/mhgjmpaCCPcB56mVJCHD/V44K+gBt3gq5P
	 5T0BDJgUNi7/nz20R0DGakl+GRfWMdDN7LWVkODy56s1C+Tcrof1UbLjXegbVn64N/Pju
	 ROhNof9tk/XLgbT9KhYh2QWX9T/K3wAXcG7fiNruS5Yg1U+vbCyDQYyTCeYJI80/TeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j22e9hUj;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7009B606A325
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7009B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j22e9hUj
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92126ecb4b8so155231506d6.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795970016; x=1796574816; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UyYiAMkbjG9shviQbRCOn3bv2VBJhKyrvr3JYhUtojk=;
        b=j22e9hUjdh5vCfr/fWby5xr2yh3OACzpR1iorfSNCEm5kRjGUl1Rzwo7GRCoKNYQkr
         z2KDNMpI75PBQqdrX5ndgl/TCkpkAYVCWje58R9QVB43ulZ0VPl5yeOIgrgra7f9wdPX
         jfb2pqktrMp2qxBh6gsxOEb49rsUzuI+J87hwQU5qM36z0/6AOq2lnCe1kw4yvvpUjXO
         Nd8I57WqWBJAB5wzvWcxCvE9VGrZd9JMgQFYEYcPXklx+mj2g7xgyGfxqWunA+P/Sb4M
         5z1puEhfgndyWhOYic9UTHFWucJe9PJOJwA69NUbdRMI74Ri3LaCR4/nzQr1pacWb5kM
         hP6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970016; x=1796574816;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UyYiAMkbjG9shviQbRCOn3bv2VBJhKyrvr3JYhUtojk=;
        b=SN3OpXrGwK6pQBPlMiAJ3kg56j558GRyo2pEhHPjIwDvUNv0q1uZI3FarYU81nqrYR
         Ene/J5j3bqeLWZxsSbiFvV1uPjlSC3N+xHKQmFtLi39+19uRO4akEuza+59aEJ1Hc33B
         52jtQo74mqjh2QVZ1T041p7vwG+ewbiCI2QySLwEmRV5ZHdDtbMfaIFX1XQ+VN/ION70
         p9hpkd7SYAxIbVzxrNHKLB7d6WLSZE5dTeTzKsftmnMqtAayIDp5SJrPJ6hRLgN0rjh3
         Tq2lAkM4ezb3UJt12D/NOG9mdHbIsjFdriyUwaLWUMw4vegg7Z0JSpbXvxYyAgFZmbAk
         VivA==
X-Gm-Message-State: APuU4Z8sArhJCqjgFRzQH0wfk1htTC2OZubV9uX3L8QDERrigbkD0AUT
	r+En8ufTYfuETq+MJbVOdrcgS69vTbBPRxINWJE24VI1Mp7Bcoys7/IekPFmFXGGqy2TnsSQ/A1
	YXwkaQXUkI4wOsiuQEsrnmgkF8dhj6Rp5S2hnZDGPQXV1BFNt+f2nTleLIKtlHqZzVVPGvwgluN
	EiUEHkh/OS6xqBxrMEmZFqhz2k3d5DFjhK0CTN8VygMw==
X-Received: from qvry14.prod.google.com ([2002:ad4:530e:0:b0:921:26ff:214c])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5905:b0:91e:9db6:c329
 with SMTP id 6a1803df08f44-92134b3adebmr565770526d6.35.1795970016032; Sun, 29
 Nov 2026 08:33:36 -0800 (PST)
Date: Sun, 29 Nov 2026 11:30:38 -0500
In-Reply-To: <20261129163327.893403-1-willemb@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129163327.893403-1-willemb@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129163327.893403-4-willemb@google.com>
Subject: [PATCH net-next v2 3/5] packet: reset network header on all
 headerless devices
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, elder@kernel.org, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"

Devices without a userspace-visible link layer header (!dev_has_header())
should leave hard_header_len at 0 and use needed_headroom for headers
prepended in ndo_start_xmit(), but some still set hard_header_len > 0
instead (e.g., PPP, mctp-usb, routed br2684, and previously sit). On
SOCK_RAW sends, af_packet reserves hard_header_len and leaves
skb->network_header pointing that many bytes into the L3 header.

Commit 88a8121dc1d3 ("af_packet: fix raw sockets over 6in4 tunnel")
added a workaround in packet_snd() only for short IPv6 packets on 6in4
tunnels, explicitly noting that it was temporary and left to be cleaned
up in net-next. That heuristic misses longer packets and misfires on
non-Ethernet devices with a link layer header where min_header_len is 0.

Replace it with !dev_has_header(dev) in packet_snd(). Apply the same in
tpacket_fill_skb(), which has the same problem but never had the
workaround, so that SOCK_RAW sends behave the same with and without a
TX ring.

For consistency, also switch packet_sendmsg_spkt() from dev->header_ops
to dev_has_header(dev). This has no effect today: the only header_ops
without ->create are ip_tunnel_header_ops and hdlc_null_ops, and all
devices using them have hard_header_len 0.

Signed-off-by: Willem de Bruijn <willemb@google.com>
---
 net/packet/af_packet.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 0ea3036bee24..4ff7a2cc11e5 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2054,7 +2054,7 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
 	if (!skb) {
 		size_t reserved = LL_RESERVED_SPACE_EX(dev, hard_header_len);
 		int tlen = dev->needed_tailroom;
-		unsigned int hhlen = dev->header_ops ? hard_header_len : 0;
+		unsigned int hhlen = dev_has_header(dev) ? hard_header_len : 0;
 
 		rcu_read_unlock();
 		skb = sock_wmalloc(sk, len + reserved + tlen, 0, GFP_KERNEL);
@@ -2661,6 +2661,8 @@ static int tpacket_fill_skb(struct packet_sock *po, struct sk_buff *skb,
 
 		skb_push(skb, hard_header_len);
 		skb_put(skb, copylen - hard_header_len);
+		if (!dev_has_header(dev))
+			skb_reset_network_header(skb);
 		err = skb_store_bits(skb, 0, data, hdrlen);
 		if (unlikely(err))
 			return err;
@@ -3125,8 +3127,7 @@ static int packet_snd(struct socket *sock, struct msghdr *msg, size_t len)
 			goto out_free;
 	} else if (reserve) {
 		skb_reserve(skb, -reserve);
-		if (len < reserve + sizeof(struct ipv6hdr) &&
-		    dev->min_header_len != hard_header_len)
+		if (!dev_has_header(dev))
 			skb_reset_network_header(skb);
 	}
 
-- 
2.56.1.839.g22a8290db9-goog

