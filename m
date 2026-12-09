Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801286;
	b=DmjbTGTQjMacCN8mwaBD8oyEWKlBRF7ZUvd+Yu8oBKFgq3dDtyrterrTX1Ym+LFYq+b/
	 CHfNR9nAHzNLKn8Crb1mmZwIXamgCEjDuooKwff4f4S0kJvrWNGYI/8MANoEc6V35OvNI
	 Nuc9LC5El7RXEl08a6Q1ovuKlwukJNWxXNqQUH7L0Vhgf0dcNiHfuCFIvARED0/+rxS9d
	 kQMl3GALyNP8pAQ0vaDXCCBKDZKD3/FS+N5eQdzmlVP3hJvHdnZ6/Lf0MNTTc5mcbmsf7
	 vlgoDldVk9MA4eTzRafU5cTghdA2NLFFCQb1kQFi7iLA9WBFB6iUwZJFpAOfaVl43CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=udNJ1rdhPTIXFYIOax5X34lmYHsfqu0OHBtRdxOLK2A=;
	b=KJLmwc4K+gknd+LDQ/lYD4/tU7oUCN7FnFyVSSEQdXT4Z+rjyHQ2eueMQjh8wPgzB29d
	 srXPsxRuOH9jXysZ+xq9rC8AT/WhMONYYHgBInNPvwKBdOc7G0nj/2y5WVfva1pXSpw4V
	 sjVIqpD4XrVtzPBwUulfl+FTu3vopUxdw9HEpYI9SpUG+YofvpHzWG5hstBW5m8/K5XOS
	 z1VuZZQvDa/4i1K8V2GsJcCRydSTQ1oSDUl9gYBd4vGEMimUFcWmiplZ/QZJ8QMEQhXeL
	 szOH80tlimdmxKG218cBgCuG+LUb/bDqVWm5uJFX7f3dmY7azMEnRdl2EPmQUyOHMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Xi/EfBB0";
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87830606A680
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 07:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87830606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xi/EfBB0
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so466719b3a.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 23:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796801286; x=1797406086; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udNJ1rdhPTIXFYIOax5X34lmYHsfqu0OHBtRdxOLK2A=;
        b=Xi/EfBB0Yjm++p2iVmyLT3cKYaRClmqh77o8+Jnk/RsJL/o1gEXUI3kKLT1uFj5Zy8
         eGLxW1/9IDH+oXytMAb9sP6UI9c+JoFuRptwiensdSF68lBSmOV93kyWOxWK71znMe70
         1CIO7pcC7+EGHDOeyZhlVPz1Pr3fdrfEEpI9iRV69azjC0z15Nxv1TcAfyxGpp1OSmtx
         Dh8kmeVlo5Dzl04CehXZp5fk3O/3LZ2NrezLAHS1F6ruaDSFAKhcwhbA9zZ544VaAsvS
         DiuZZQqfJwjL9LfaAoPZ0R1ekxLHHVYRhazaqP5H8A6z4Tj41QAMWpZ6vhhJ6vycD7+X
         s1aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801286; x=1797406086;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udNJ1rdhPTIXFYIOax5X34lmYHsfqu0OHBtRdxOLK2A=;
        b=b+rICIK9kwAlBdd5e8giENL9RKhl35R17MccKr9tZN2Tmcl6lBLi+f4Ql+NyWBCFrV
         otK8pHuXAQx6FPkHnhtX8bMHUf8EixJZYAf9+BzQg5JRCr/c65z8MC/sjeTCRhiJ0DG7
         xs7fl3RHnxi40uAwcC4J1hMhGvBvW4o4uJRLNaXzs6zf9jrM7JiG+IQjRDEA5+4HHYxy
         zqediN6Fq9Tu/lJuUEHMJBXcu6rUGGxx7KLlD288nqyRLiIvpLO7TzcDh1xh4Zu8T3ps
         lOa1k5/QSjotMxwFTc1G2B41P7Qb6JT8maNS9krwO/eeMMwpyWEHu0cyLpeUmqjSr5QD
         7Obg==
X-Forwarded-Encrypted: i=1; AL+hErGa/fvLJy6Uo1BXfJYlqNa+lqJVTh1QUX082dILFc/fYDJK6XypsyjKzVXs29NfBfWyc5fW5Q8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIPYqTffO6a1eqMGioDlig1AT/H7V7vcXtna6x05QSoirmAhUY
	LyU+Arj3my1fqng+Su/+wbbyCVQbPNmHiMPLEsgNWO1eqOrt7UtecKvr/nNMKkny2RFnfr1HDA7
	utEgGgp/2i9MK3cdUJxe7+7pJZw==
X-Received: from pfij24.prod.google.com ([2002:aa7:8018:0:b0:8a0:4085:d831])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:aa7:9063:0:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8e4fe91dc9bmr2304838b3a.14.1796801285718;
 Tue, 08 Dec 2026 23:28:05 -0800 (PST)
Date: Wed,  9 Dec 2026 16:27:56 +0900
In-Reply-To: <20261209072757.564319-1-yuyanghuang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209072757.564319-1-yuyanghuang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209072757.564319-2-yuyanghuang@google.com>
Subject: [PATCH net-next 1/2] net: do not skip addresses when the dumped
 device is gone
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, David Ahern <dsahern@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

inet_dump_addr() and inet6_dump_addr() resume multi-part dumps from
ctx->ifindex and ctx->ip_idx, the entry index on that device. If a
round ends mid-device and that device is unregistered before the next
recvmsg(), for_each_netdev_dump() moves to the next device. Because
ctx->ip_idx is kept, the dump skips the first ip_idx entries of that
unrelated device. If that device has ip_idx entries or fewer, the dump
skips all of them.

This affects RTM_GETADDR and RTM_GETMULTICAST for IPv4 and IPv6, and
IPv6 RTM_GETANYCAST. The dump is flagged with NLM_F_DUMP_INTR except
for IPv6 RTM_GETMULTICAST and RTM_GETANYCAST, where the loss is silent.

When the loop reaches a device other than the one the dump stopped at,
reset ctx->ip_idx. This mirrors dev_mc_dump() in commit ebff14be20c3
("net: add AF_PACKET multicast dumps").

Sashiko AI review found this pattern in the AF_PACKET multicast dump.
Code inspection then found it here. Reproduced in virtme-ng: device A
had 2000 IPv4 addresses. Deleting A after the first round of an
RTM_GETADDR dump made the next device return 0 of 3 addresses. With
IPv6 RTM_GETMULTICAST, it returned 0 of 2 groups without
NLM_F_DUMP_INTR. With this patch, all entries are returned.

Link: https://lore.kernel.org/netdev/178901169340.219967.5720246601361596190@kernel.org/
Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
---
 net/ipv4/devinet.c  | 7 +++++++
 net/ipv6/addrconf.c | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
index 1e9d988849c9..ab56ef5ee569 100644
--- a/net/ipv4/devinet.c
+++ b/net/ipv4/devinet.c
@@ -1933,6 +1933,7 @@ static int inet_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
 		int ip_idx;
 	} *ctx = (void *)cb->ctx;
 	struct in_device *in_dev;
+	unsigned long s_ifindex;
 	struct net_device *dev;
 	int err = 0;
 
@@ -1960,7 +1961,13 @@ static int inet_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
 
 	cb->seq = inet_base_seq(tgt_net);
 
+	s_ifindex = ctx->ifindex;
 	for_each_netdev_dump(tgt_net, dev, ctx->ifindex) {
+		/* The device the dump stopped at is gone, do not
+		 * skip entries of the next one.
+		 */
+		if (dev->ifindex != s_ifindex)
+			ctx->ip_idx = 0;
 		in_dev = __in_dev_get_rcu(dev);
 		if (!in_dev)
 			continue;
diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
index 0c4f0a0ad451..28870650f928 100644
--- a/net/ipv6/addrconf.c
+++ b/net/ipv6/addrconf.c
@@ -5500,6 +5500,7 @@ static int inet6_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
 		unsigned long ifindex;
 		int ip_idx;
 	} *ctx = (void *)cb->ctx;
+	unsigned long s_ifindex;
 	struct net_device *dev;
 	struct inet6_dev *idev;
 	int err = 0;
@@ -5528,7 +5529,13 @@ static int inet6_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
 	}
 
 	cb->seq = inet6_base_seq(tgt_net);
+	s_ifindex = ctx->ifindex;
 	for_each_netdev_dump(tgt_net, dev, ctx->ifindex) {
+		/* The device the dump stopped at is gone, do not
+		 * skip entries of the next one.
+		 */
+		if (dev->ifindex != s_ifindex)
+			ctx->ip_idx = 0;
 		idev = __in6_dev_get(dev);
 		if (!idev)
 			continue;
-- 
2.56.1.987.g2ec0ab4260-goog

