Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600092;
	b=asq/9P4HVivQXhcrOhK/Rg3DPQAgcqCPBwqIWp5fhAyE28XUZo+Hip8YQ1OwZ2mItAwI
	 SBzJu2CqzhFfWLDWNzRAFjHXO64nrgWa4Zm3vpCGip31J2PqO8evaWRBrfN6M0P1N8DAe
	 fWfCiHRUoEgGgjDAvy7m4TMmW9fOBjCx+tWDm9PQ1TPsg4R8GI1ZwdjgYZcOHCsWJyeSC
	 6P4BEYMkebIJj47+sIgJHB2/jLGFfZVjVfCUlF9eBf7YQjXbz+3VtFbKgJPaVTsVDu8ib
	 K6pPsMtGxBOvxxVNBR73XclLlgdbqqrQl16olS1WppxzOd/URGXDMA9mkwwgU9+mq0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s7VE7OpcGuVSF4cOX56sDGt5HEzgq55LfF+3s4g7r88=;
	b=zmgUCGeMvmKgl8cHquOPc9OmU83eJK7AWosH/dJMrgg+ulW1JMzcsCWkBZKt9NdMwPmV
	 jEDb0jbw4keq8dkJbfWalWiTdB/UEK2eKg3ofv5tTD3HmpKiRYWoFrLgUwYjPVHg/13WS
	 EhIUqfZuUwwq6vFP9Xk6MAzhcEXja078tn76ne8wVKXiiH17rG8obbsTsY0tHkE2PiZfo
	 IwCFSbAnyTsO0AaRFxwGuIvWe4xgoRriYBYQevtL7IyQfTxjyUjofepJzasffys6Qodbp
	 IT+fR2UOb0PZSqxVz/MygyGfrCilYzgju6m5efrAxEg5XOMCG7MuM7IULB6aVy3AIzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mN8SkoiX;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A2E606A33C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A2E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mN8SkoiX
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c56c646b924so82698966b.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797600091; x=1798204891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7VE7OpcGuVSF4cOX56sDGt5HEzgq55LfF+3s4g7r88=;
        b=mN8SkoiXXiTzLrBmSPpKb1Xf0e4XkR3jmKRLoug8xxrTCqwsXVO7N1yl/A1DOx18gp
         DHS9F5VEXCQFE3zO44Kshx5YDKgLw5+nJ02lPpSvA7koXf9gCSxm54EgJWc28K2uJo7g
         h95nvDw8F7fL83ZEMTKRaRKrq06/orKibZVH5SlsaDoQO4WOwpDXDve5gVyhwyeoGVuz
         E12jnQv2oEv/HG2rxwRZiDsXbTfgdoCSZKC3M/W0cExSfeXVAzX+THYsajVuh/g8d/Jz
         dZmoTDOvlXsc+pRr2nY0iq5A2dT4FEihNUbUa+AJLZMptxd2wJdHeCBXVyDpONmvqR8+
         exDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600091; x=1798204891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s7VE7OpcGuVSF4cOX56sDGt5HEzgq55LfF+3s4g7r88=;
        b=Ts/2jXaz6DF6WENRGWKlWpuv6nSsEb5piNSEy7qYHWur5goP9D4CM1Kv1fuqQG8lbe
         G9R3Y6a5tzQjmw+8gS/y+uH1TNZGVyz/hQj8WfRk7aeLiu1bRtgoT5OkTRIo8enqLsWh
         vqTCsqr117T+0WVyh6Hgif7PZE+nlac893OPhgi0R5YOmIayG9sFKg8E8uiFmoJSYi8I
         quauLp0zzUrYYF1vbvQ19lc6zxQ75AszHi+qQ9SNCyY6FPmZ42LAAzv2pAHMHX9j0hiO
         ZbMlVzfOI5sa+rLKQz9KNlYTTgOa4kYLEpl9RnTaU+Z4HcaZ5/xf3NfcXQ5juwWrTC9y
         7xQQ==
X-Gm-Message-State: AB4q+uGN8NRLe8Ixx5WAfC41KrmhY5OBJXNuSrBW44awZ5culmOGs4dq
	IzQR5fQ8y2nW31cUa0Glu61qoo/mQSRTDJsGUF1+Oo6EZbIqQn1tFnWm2UTV+Fx9kY3eqf3wzOl
	Jnz5UDzpw
X-Gm-Gg: AZFdTZdyV19QY6CJ/HvqSgbLF7YYxjUNPT2vajANNCIiANyWA1/gboLRAiCfQ0//y6H
	UX/xlifmD7OoqlVZnpO4Dweqtr7SCgaPEvG4/mEfEusbYFm3Tmylf2ke+/7O7w7wMS13UjOE6rn
	hZs2OyAcFKDnEaZ+17KUhu+zY8lhmKrd8o0KjqlRL2xCH3UFUYUvof4MTKV8AcuwfNcR1A/DxXj
	fOd/Q3STaZyarPJ/GabIQIbn7ouTpQVvRAVcYXVfr6VyAyDqn8ox1qMHivQd4dWZGDJbfftUq8E
	Kz5yQHl8VFoD1PYDmkd4b6nHnHr7DvCn7z+g4IdxxjcQzeUNrXN4Erg1PYNcBna/1bC9+uasChm
	VnAsad3bFr4u7EPn8Iq/vJLT3J/j9Uh7lfjbIEyfOl2PGYEAxpyoduHquL9PWtIrdQOgI/Rag9D
	jy5EMOLhkCRaGbMTxJ7xL5ifa/P9kUpWTT+DsJraebGzRFvoLpHDvP94ADjXxG9mCWf9aO5rOry
	2j0wNf4baA8kjNREhoC++mRLJCyLhqdxm2G/SB6CelJTqpTRaTa9NoJYgmvAgaSKk2RDtVdRg+Q
	7jwiCrNA5t8MtzhGL6JF24hSTGJgS4e7SI7SMaXYwZ6uVzrAdvLwkQqBANBxlIeQFJKPa6KJRRP
	dhKaoT+Vv1x0fkDHg18EavuPnAnfC4An166tLyE2nvpHKOIyGMUaj+QIYtHxCfqP9SsxIhDC0Gf
	Eby/6NtI/oNkrtYjY2NeDWEQqIL9nLphVENCWffYs6t3L2G8+YdLffYtsvywBu3r/lotyp8MouD
	9x65Xei4RRloj13vYNR4oZL5/k2byzONfrrymwAt9ZBY+n+OqW/qBX9q0PJTQBOd6r8CiZCsaKz
	p67R9598a0koUeWjXlRCikifvlFuzc0yPH+/R0p2qQdTOXqa7Z81B8OfIs8Ue7I=
X-Received: by 2002:a05:6938:e051:10b0:c56:bff3:774b with SMTP id a640c23a62f3a-c56bff37cc7mr122996266b.28.1797600090653;
        Fri, 18 Dec 2026 05:21:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d69.dip0.t-ipconnect.de. [217.81.61.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm160713766b.23.2026.12.18.05.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:21:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] net: gso: give every fraglist segment the TTL of the forwarded packet
Date: Fri, 18 Dec 2026 14:21:24 +0100
Message-ID: <8ec915f93f8e41423054391dd002a300b983e933.1797599766.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797599766.git.julius@bairaktaris.de>
References: <cover.1797599766.git.julius@bairaktaris.de>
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

GRO with rx-gro-list chains the packets of a flow into one
SKB_GSO_FRAGLIST packet whose members keep their own headers. Forwarding
updates only the header of the head: ip_forward() and ipmr decrement its
TTL, ip6_forward() and ip6mr its hop limit, and the DSCP target or a
qdisc that marks CE change only its TOS or traffic class.
skb_segment_list() copies just the MAC header from the head to the other
segments, and the TCP and UDP handlers copy only addresses and ports, so
every segment but the first leaves with the TTL, hop limit and TOS it
arrived with. An IPQ8074 router that routes a UDP stream with rx-gro-list
on its LAN port sends part of the datagrams on with the TTL the sender
set.

GRO chains only packets whose TTL, TOS and DF, or hop limit, traffic
class and flow label, are equal (inet_gro_flush(), ipv6_gro_flush(),
ipv6_gro_receive()), so copying them from the head gives every segment
what forwarding set. Do it in inet_gso_segment() and ipv6_gso_segment(),
which already rewrite the network header of every segment: this covers
TCP and UDP, and inet_gso_segment() recomputes the IPv4 header checksum
afterwards.

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Fixes: bee88cd5bd83 ("net: add support for segmenting TCP fraglist GSO packets")
Reported-by: Eric Dumazet <edumazet@kernel.org>
Closes: https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/ipv4/af_inet.c     | 18 +++++++++++++++++-
 net/ipv6/ip6_offload.c | 18 +++++++++++++++++-
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 5d03a9149b40f..d8920b2831424 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -1364,8 +1364,9 @@ void inet_sk_state_store(struct sock *sk, int newstate)
 struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 				 netdev_features_t features)
 {
-	bool udpfrag = false, fixedid = false, gso_partial, encap;
+	bool udpfrag = false, fixedid = false, gso_partial, encap, fraglist;
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
+	const struct iphdr *iph0 = NULL;
 	const struct net_offload *ops;
 	unsigned int offset = 0;
 	struct iphdr *iph;
@@ -1409,6 +1410,8 @@ struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 	if (!skb->encapsulation || encap)
 		udpfrag = !!(skb_shinfo(skb)->gso_type & SKB_GSO_UDP);
 
+	fraglist = !!(skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST);
+
 	ops = rcu_dereference(inet_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment)) {
 		segs = ops->callbacks.gso_segment(skb, features);
@@ -1424,6 +1427,19 @@ struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 	skb = segs;
 	do {
 		iph = (struct iphdr *)(skb_mac_header(skb) + nhoff);
+		/* The members of a fraglist GRO packet keep the header they
+		 * arrived with, and forwarding only updated the head's: give
+		 * them its TTL, TOS and DF, which GRO required to be equal.
+		 */
+		if (fraglist) {
+			if (iph0) {
+				iph->tos = iph0->tos;
+				iph->ttl = iph0->ttl;
+				iph->frag_off = iph0->frag_off;
+			} else {
+				iph0 = iph;
+			}
+		}
 		if (udpfrag) {
 			iph->frag_off = htons(offset >> 3);
 			if (skb->next)
diff --git a/net/ipv6/ip6_offload.c b/net/ipv6/ip6_offload.c
index 01642900c0fa3..74767f15e201a 100644
--- a/net/ipv6/ip6_offload.c
+++ b/net/ipv6/ip6_offload.c
@@ -108,7 +108,8 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 	unsigned int payload_len;
 	u8 *prevhdr;
 	int offset = 0;
-	bool encap, udpfrag;
+	const struct ipv6hdr *ipv6h0 = NULL;
+	bool encap, udpfrag, fraglist;
 	int nhoff;
 	bool gso_partial;
 
@@ -139,6 +140,8 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 		udpfrag = proto == IPPROTO_UDP && !skb->encapsulation &&
 			  (skb_shinfo(skb)->gso_type & SKB_GSO_UDP);
 
+	fraglist = !!(skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST);
+
 	ops = rcu_dereference(inet6_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment)) {
 		if (!skb_reset_transport_header_careful(skb))
@@ -156,6 +159,19 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 
 	for (skb = segs; skb; skb = skb->next) {
 		ipv6h = (struct ipv6hdr *)(skb_mac_header(skb) + nhoff);
+		/* The members of a fraglist GRO packet keep the header they
+		 * arrived with, and forwarding only updated the head's: give
+		 * them its hop limit, traffic class and flow label, which GRO
+		 * required to be equal.
+		 */
+		if (fraglist) {
+			if (ipv6h0) {
+				*(__be32 *)ipv6h = *(const __be32 *)ipv6h0;
+				ipv6h->hop_limit = ipv6h0->hop_limit;
+			} else {
+				ipv6h0 = ipv6h;
+			}
+		}
 		if (gso_partial && skb_is_gso(skb))
 			payload_len = skb_shinfo(skb)->gso_size +
 				      SKB_GSO_CB(skb)->data_offset +
-- 
2.53.0

