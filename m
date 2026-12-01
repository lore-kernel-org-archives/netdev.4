Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111871;
	b=jSnVGJz3P+La8O0AbExvHD6mrUXe65HlFCeA7iKxnett++GUT3oLlwmdNmoHf7Sa/HGk
	 nt/8Bh0kfHShbloOqNXNyQSJq2BbzGgjlGTBcScPOC/2uptGO3zIsBRPeZGIIrebsQv5Y
	 mFgYZPMp6iCCe49ktCS0Nit3/DKdzWpsI4oQ6COXB6AMIw1JudabEk+38beMHS4WLILmw
	 W6LV8Z1PEa6WSFTycL4raS+JViV+dYY/WI4YBQdqxI+CNro6BnQ2yZs3JVGjZ2AGq1mfy
	 FNv2+mcsR+jXHhdk1vkYmT2fvOiVjzOHhRtfThCXg6cNRT13LSpDP8iafuVakdwtfOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F0q34GV9sHhzsI6E0/kbhK2TNBd1c6tP6TioH6xbS5M=;
	b=GXKva6LWYBViiIQ5Qdxq1t9wf3JmyMOnIhrQZAiGMLsMuNRlOt6TzXNjFgPYdH4dFIxI
	 upKsBiJQZwtSIAK3SDDxCur3B4WDv5XqbCLE4yEDhQ8Bh0XayqG4QyAE8TyFzoKgy1e5l
	 TCBs7cUN8FR/Gp6pa4xDWM5Pdue/kIEkrSCC7bb5g9qvTzFXiCkkKjo4e1ekWaUl+TPso
	 0EPtPJDl3efyktYRQsCt+I0AyS2xEI1lkcUCe3iOB5PGxy7rkdvWKCAFDb8+cvhucavf/
	 1hh4FfCow8QA5q+EBbzY/wYSurlXSZRCNNUWEa6U1UBLvHvwDBzqa/f9H7yDCUcylLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlkBMcGh;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9106606A329
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9106606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlkBMcGh
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so17167875eec.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796111870; x=1796716670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F0q34GV9sHhzsI6E0/kbhK2TNBd1c6tP6TioH6xbS5M=;
        b=mlkBMcGhQqSZScYnxIPsg0BIUYtttnEzdlnI2v4+vKuZsrDDT7KBUkKplm/rNfq5+h
         qytulbG+IwqcxQ/nfops2RXENQcrXkCulecYd7k6czZ1RuePRzHFQcAIu2JpdKYgwjQ7
         AWQ+U5STvEM0vWSC6A3OuKT+o6fUuyfoDx8sWn7eV2aAorHfj5Mz3IdUgZWcBXBETXMk
         tG5huxASFa9OlEehGlV24ZsoqNJyF1zVIp4UMGpmX8DVdatc6jVemBkRz8iUXX8hgUf+
         9NSLjFXM+O6G3u76s4/cQ3/YfE9YaR5mRV874sRiQ/2yjOJeoCJd2KjR+p3l4cx+BX7G
         jd1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111870; x=1796716670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F0q34GV9sHhzsI6E0/kbhK2TNBd1c6tP6TioH6xbS5M=;
        b=h650lV8K4kUVvl/Va4kYoUUjddBb8YgmO0XKdr4icFcYKdWAAn03WwXn4SzgodEBuL
         56kIAj/pKu9SecBfOTtm98IipAyFWZihxBVgkp+W4H/H4saKzdb4S4cK9keKPNpMxV0w
         RexjyETVx2gc1gY3bV8xdWstOpLbd7VZEznKK8/49F/MoFDUKDbhQ0G8tWfRccszxrAL
         w2bcRNMsW3ccwa451vuVlCgLqWEhvQ2rPVfA+Tm7CewE3RR5WDnPQWEOXIC1QbHCa7gD
         Z8bjbz1wzKMB/ZgWZKn888oKA1PiK+WVWhyZ+HGngY70vlNJ7X4wC/jbUQ8xv85SflcR
         48fA==
X-Gm-Message-State: APuU4Z9v++ka9qg4rb886LOwyPNPu9YtsSnfbtARpRhMEyn7HQeRJAOo
	Wqj8BCxgyrexPS6b9a00v0KFuJuBvo3dA8Cmzzq3jbtmbgE1cprQyNlE
X-Gm-Gg: AZFdTZf6D6WFsNEAHppqR0WT5JJTMDeWxRJLrNhgPE6+XIek7Dnj/bXLKkuaPHjET+X
	Zh3ide39qODvOQkdDnGQa0ZgKpKxfwWsHfX0kL7SXjEUh3vEe8LdINObuUYZkFoXiXzSAJkp/8g
	COzhXBlZ0rh/3P718zKz99CQOwW2f3vBBJbD6nquo+y4nJD/o4l68fxU8uFpzH6P9nL8CZXv/xo
	CHPUsxI7cxniMlHJwUZB+mol42+6RCLeGn9lINjhs8mDPIR3ZZ6iaiit0ccc+sBRIrvbn1jmUpE
	lUU1l28/dGSLI6ekD2YAiSsh2XGPWOOxZEJsdVxVlnMkRT9YHeiqiCtZWjKYLxh9hB33jIW1CDm
	PdWZTjhF3sdKbcpxl+TGusgYGzr3WWcR5FSsN3Ba1mxsrOTLao/15xDTFC2xLnbnXHkLSojgACE
	kyoKTPuGYTTTXK65ys2yI/wKzToyImxU7X2Z5PAFx5msRB/0gQdJXMUVWjiESOKZihWuR4OBH5E
	YNuL3tx342iL9PZXHy5J2pC1Y8ytwfnFvbZKLN8PxWeRUU4MFyOVjtRNAF72bFHi9+3DYnIXiDF
	+0YU8jXd2+x9g3evxNsYfK3Z02Rr5I3QHLjUuaY5ItQnqDGX3Sg2pjSOLfyY18JKMwlXIiiEkxP
	GVtUX6aAjiXIXpiLy/P/R9e0HNycm60l31aLGUygXVfXl5qMSiKwAh0HpIwWuYeohViE4Nw7/
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr19177290eec.12.1796111870048;
        Mon, 30 Nov 2026 23:57:50 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm112046693eec.6.2026.11.30.23.57.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:57:49 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4 2/2] xsk: fill in header offsets for TX checksum offload
Date: Tue,  1 Dec 2026 15:57:31 +0800
Message-ID: <20261201075731.36746-3-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201075731.36746-1-kerneljasonxing@gmail.com>
References: <20261201075731.36746-1-kerneljasonxing@gmail.com>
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

An XDP_TXMD_FLAGS_CHECKSUM request is turned into an skb carrying
CHECKSUM_PARTIAL by xsk_skb_metadata() where csum_start/csum_offset/
ip_summed are set.

However skb->protocol stays 0, the offload never actually reaches
the hardware and checksum ends up being computed in software:
1. harmonize_features() strips the checksum features on devices.
2. ice_features_check() rejects the frame on NETIF_F_HW_CSUM capable ice.

The frame layout comes from user space, and request.csum_start is
already the offset of the L4 header from the start of the frame. It is
checked against the L3 header length found in the frame, and the L4
protocol has to be TCP or UDP with a matching csum_offset, so the
transport header is known exactly.

Only the L2 length has to be found, by parsing the Ethernet header and,
when present, the VLAN tag stack. skb_header_pointer() is used for that,
so it works for frames whose data is not in the linear part of the skb.

skb->protocol is set to the outer ethertype, as the rest of the stack does
for in-band VLAN tags, so skb_vlan_tagged() and vlan_features_check()
keep seeing the tags. can_checksum_protocol() and the drivers get the L3
type through vlan_get_protocol(). The mac header is anchored by the
previous commit ("net: reset the mac header in __dev_direct_xmit()").

A frame whose L2 header cannot be parsed, whose L3 type is not IPv4 or
IPv6, whose csum_start does not match the L3 header length, or whose L4
protocol and csum_offset disagree is left untouched, so
validate_xmit_skb() keeps deciding between hardware offload and software
checksum as before.

The patch is based on Maciej suggestion: 1) do not rely on mac header that
probe in AF_PACKET uses, 2) use skb_header_pointer and walk vlan tags to
inspect the accurate location of each field that existing drivers
possibly use.

[1]: https://lore.kernel.org/all/arKm5gCaERk6MaGA@boxer/

Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
Cc: stable@vger.kernel.org # depends on "net: reset the mac header in __dev_direct_xmit()"
Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 net/xdp/xsk.c | 79 ++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 75 insertions(+), 4 deletions(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 52d538160e0a..608b76cc0dd5 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -11,8 +11,14 @@
 
 #define pr_fmt(fmt) "AF_XDP: %s: " fmt, __func__
 
+#include <linux/if_arp.h>
+#include <linux/if_vlan.h>
 #include <linux/if_xdp.h>
 #include <linux/init.h>
+#include <linux/ip.h>
+#include <linux/ipv6.h>
+#include <linux/tcp.h>
+#include <linux/udp.h>
 #include <linux/sched/mm.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/task.h>
@@ -1025,12 +1031,77 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 	return 0;
 }
 
-static int xsk_skb_sw_csum(struct sk_buff *skb, struct xsk_buff_pool *pool)
+static int xsk_skb_csum(struct sk_buff *skb, struct xsk_buff_pool *pool)
 {
-	if (unlikely(pool->tx_sw_csum &&
-		     skb->ip_summed == CHECKSUM_PARTIAL))
+	struct ethhdr eth_buf, *eth;
+	int csum_start, l4_proto;
+	int nhoff = ETH_HLEN;
+	__be16 proto;
+
+	if (unlikely(skb->ip_summed != CHECKSUM_PARTIAL))
+		return 0;
+
+	if (unlikely(pool->tx_sw_csum))
 		return skb_checksum_help(skb);
 
+	if (unlikely(skb->dev->type != ARPHRD_ETHER))
+		return 0;
+
+	eth = skb_header_pointer(skb, 0, sizeof(*eth), &eth_buf);
+	if (unlikely(!eth))
+		return 0;
+
+	proto = eth->h_proto;
+	if (eth_type_vlan(proto)) {
+		proto = __vlan_get_protocol(skb, proto, &nhoff);
+		if (unlikely(!proto))
+			return 0;
+	}
+
+	csum_start = skb_checksum_start_offset(skb);
+
+	switch (proto) {
+	case htons(ETH_P_IP): {
+		struct iphdr ip_buf, *iph;
+
+		iph = skb_header_pointer(skb, nhoff, sizeof(*iph), &ip_buf);
+		if (!iph || iph->version != 4 || iph->ihl < 5 ||
+		    csum_start != nhoff + iph->ihl * 4)
+			return 0;
+		l4_proto = iph->protocol;
+		break;
+	}
+	case htons(ETH_P_IPV6): {
+		struct ipv6hdr ip6_buf, *ip6h;
+
+		ip6h = skb_header_pointer(skb, nhoff, sizeof(*ip6h), &ip6_buf);
+		if (!ip6h || ip6h->version != 6 ||
+		    csum_start != nhoff + (int)sizeof(*ip6h))
+			return 0;
+		l4_proto = ip6h->nexthdr;
+		break;
+	}
+	default:
+		return 0;
+	}
+
+	switch (l4_proto) {
+	case IPPROTO_TCP:
+		if (skb->csum_offset != offsetof(struct tcphdr, check))
+			return 0;
+		break;
+	case IPPROTO_UDP:
+		if (skb->csum_offset != offsetof(struct udphdr, check))
+			return 0;
+		break;
+	default:
+		return 0;
+	}
+
+	skb->protocol = eth->h_proto;
+	skb_set_network_header(skb, nhoff);
+	skb_set_transport_header(skb, csum_start);
+
 	return 0;
 }
 
@@ -1281,7 +1352,7 @@ static int __xsk_generic_xmit(struct sock *sk)
 			continue;
 		}
 
-		err = xsk_skb_sw_csum(skb, xs->pool);
+		err = xsk_skb_csum(skb, xs->pool);
 		if (unlikely(err)) {
 			xsk_drop_skb(skb);
 			goto out;
-- 
2.43.7

