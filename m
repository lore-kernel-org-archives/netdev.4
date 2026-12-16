Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429133;
	b=CGyyFqZ2CUFXTjuDcxAHe73nESIPkGLYirlCRBVCXvRcXXk1sKxYWvQcCcT2Je4nVn9K
	 pyrY0BZK6nYVOyJ+ETFdUNlg3zrBbZxdURiYMDS39DLePt528VQeqHrusoki7v2eu4J1l
	 GOJHeZv/cfadNMWnVSniGZhkJQA/Fetc0zwGmxXpdCOvxtZfpXbLVE3kcSfusf8YPdr60
	 E97foNuc2zeu3Un3w09j4BPMAMnz7qnF4/eUXbNvVS7IyyQhLpPan+Ai8Wk9J37fpuai8
	 VrT8BPuCmNpUNYiyaBqSj4g/ECAPf4OwkYSMBzNTit57cGUL+ies1ZLsgFpr25i4UyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UCvzrnoNuVcaZ53OgKFF53iNOFPk02Gt00zz4vrtEAs=;
	b=b58c99yEW3kK3A1yZqjMt4HQsG7HR2/v3Bl0FjCMl4LOjr5UERdjMuvwSeD8TtNk/Bm2
	 bc3LIJPnPufov59yJ4by6Ci5+Ex84KLPY4rLXf76vjSfTAQCs92+VKLRHzZT6mmoloKDv
	 SbAOgPjLL5gEycMeo2ssddkPJqrGJc3F0mNQMupwNECL471jfpjDIib9idha8m+r1WatV
	 lqSvHV9yE/oRetipDFtXC4ehl/aS8tlXF7w7t8nyjLApJyqrhR+3M3Mqw3kCNQFeoaEA2
	 TFWd0LR8PRKqbpaXYKPGkdKV/z+tbTR6k7D4fS4hWOG/jMs/OW9rwqPXRpU4hr0Xv8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MTYD7iPM;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A0B606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A0B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MTYD7iPM
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso18787855e9.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797429131; x=1798033931; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UCvzrnoNuVcaZ53OgKFF53iNOFPk02Gt00zz4vrtEAs=;
        b=MTYD7iPMby1DPtjraHDlSWhPAFGtIh90Nf06iVPu0pvuBLCN9OUDqEGYbaYtbAIygr
         dSVfS+6+hHJOPcI7EQShYX9eHSPnVVsh1i4pw0dwYJSvxv89Nai8i0s4on7nZnDJLQU4
         Ig0DZdbsKfVz+3cLfMa38vmWae7CdK6OJdqd0YAX0n9y4zxslrvTUZ8isGOKaIUjV9hs
         0ABiHa2DpCqUJcIq2JuJ9uS+H+E9md318wXDFKqpyM6TmO5U9OemsvOmluWyhNd7l9Fr
         lnt713Cm7rsiT1uUNFx36wpODRdzQjxS+c9+y64nwuRLTo6DMEHogQn3tqYiAEFTQwYg
         ZqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429131; x=1798033931;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UCvzrnoNuVcaZ53OgKFF53iNOFPk02Gt00zz4vrtEAs=;
        b=zTsI7Y299lAq4B6TPeZWUIeW5l//gZKG9NsE8Bv6ZdBj425UjturoPeS0FB8THEzcF
         9qMaTIOwR+KWzGGSyrehJnKxZYgDwmIRPFODWWxEVQkOK+S46cCx1t24qoRvIEQr6WYk
         rxPXS9xCXQxS2OuNXKJConYJqoxyJbWSJsI0H8lCXrdQ2/8QK0N+vSPcZ0DpxryGbN8W
         u1QrZIRV/KHQJDnup4XDyBDNmexpfomKk5SsqXDgcJknvAMYd6AkBXx+kS3lPaJhsbFa
         aUKUFhtrRZFfT1u+lxIX005dC0ecZ3JHZHMG1au7UNv8sHJ9+wRqom4IEX3J/JwQJ7rh
         d7iQ==
X-Forwarded-Encrypted: i=1; AL+hErFKQLwQ59Dr6vkkn2cXt5hO4l4Tban0X6iJdMt5axCxwPIFm8oy1IAHPgLU276zANEBYbYkjp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV7A4Bszd3vO1BY7RuQoYG7jB2w4TMfjzx+7KxMP0dHFHXRjlv
	hmQ3/R40bsXGHOvqhN0Px6meKuybTalERQjP/tC6xPuDBCm4lw6bUk9ZEfiFteNVNnA3GbF+Aw=
	=
X-Received: from wmcn19.prod.google.com ([2002:a05:600c:c0d3:b0:4a2:826:6d11])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:83c5:b0:4bd:813f:558a
 with SMTP id 5b1f17b1804b1-4bd936bc4eamr45584115e9.13.1797429130762; Wed, 16
 Dec 2026 05:52:10 -0800 (PST)
Date: Wed, 16 Dec 2026 14:52:09 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216135209.24416-1-dmnk@google.com>
Subject: [PATCH net-next v4] net: reject datagram connect while corked frames
 are pending
From: Dominik Maier <dmnk@google.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Connecting a datagram socket while a corked packet is queued overwrites
the queued packet's routing state in place.

Datagram connect and IPv6 route updates share the socket's cork flow
union for route lookups. On a dual-stack socket with a corked IPv4
packet, connecting to an IPv6 peer (or refreshing an obsolete IPv6
route) overwrites the flow union. Flushing the cork then transmits with
aliased address bytes as the source address, and vice versa.

Return -EBUSY when sk_write_queue is non-empty in
__ip4_datagram_connect(), __ip6_datagram_connect(), and
ip6_datagram_dst_update(). Checking early in __ip6_datagram_connect()
avoids transiently mutating peer fields before rollback. Checking in
ip6_datagram_dst_update() skips opportunistic route refreshes from
release_cb and PMTU updates until the cork drains.

Fixes: 3038eeac027d ("ipv4: Lock socket and use cork flow in ip4_datagram_connect().")
Fixes: 4e6c91cf60f2 ("ipv6: use inet->cork.fl.u.ip6 and np->final in ip6_datagram_dst_update()")
Cc: stable@vger.kernel.org
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Dominik Maier <dmnk@google.com>
---
v4:
- Target net-next and return -EBUSY while corked instead of stack flow
  copies and restore helpers (Paolo Abeni).
- Drop separate udp_sendmsg() cached-route and l2tp_xmit_core() hunks.
- v3: https://lore.kernel.org/netdev/20261130160427.2653731-1-dmnk@google.com/

Found with an AI-assisted code review tool (ARTIST) and verified in
QEMU/KVM under KASAN, UBSAN, and lockdep with a standalone reproducer
across dual-stack and IPv4 corked connect() attempts (kselftests not
run).

 net/ipv4/datagram.c | 3 +++
 net/ipv6/datagram.c | 6 ++++++
 2 files changed, 9 insertions(+)

diff --git a/net/ipv4/datagram.c b/net/ipv4/datagram.c
index 7d25519a6cdd3..9c4bd94251de8 100644
--- a/net/ipv4/datagram.c
+++ b/net/ipv4/datagram.c
@@ -33,6 +33,9 @@ int __ip4_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr, int
 	if (usin->sin_family != AF_INET)
 		return -EAFNOSUPPORT;
 
+	if (unlikely(!skb_queue_empty(&sk->sk_write_queue)))
+		return -EBUSY;
+
 	sk_dst_reset(sk);
 
 	oif = sk->sk_bound_dev_if;
diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
index ff7a7ffbf9833..a6fd6bafe9dc1 100644
--- a/net/ipv6/datagram.c
+++ b/net/ipv6/datagram.c
@@ -80,6 +80,9 @@ int ip6_datagram_dst_update(struct sock *sk, bool fix_sk_saddr)
 	struct flowi6 *fl6;
 	int err = 0;
 
+	if (unlikely(!skb_queue_empty(&sk->sk_write_queue)))
+		return -EBUSY;
+
 	if (inet6_test_bit(SNDFLOW, sk) &&
 	    (np->flow_label & IPV6_FLOWLABEL_MASK)) {
 		flowlabel = fl6_sock_lookup(sk, np->flow_label);
@@ -220,6 +223,9 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 		goto out;
 	}
 
+	if (unlikely(!skb_queue_empty(&sk->sk_write_queue)))
+		return -EBUSY;
+
 	old_bound_dev_if = sk->sk_bound_dev_if;
 
 	if (__ipv6_addr_needs_scope_id(addr_type)) {

base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
-- 
2.56.1.987.g2ec0ab4260-goog

