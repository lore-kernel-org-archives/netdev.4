Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054668;
	b=PvyryhwKc2iwrdrXpT5JZJ+9jZ+wLDjFOCWkbjHjbS+VQMnMPhSQjoiwvBVp9mwxV1gg
	 u9SBFkSLL9OgJpp2Ib3cXeRpGISbn6eyrl7mw81cM42CajJPd7OedCe6rumwRxvD302dV
	 ZhBDI5jTo/f7NX7uHJjrZEPdrHAX2szbCj2DAxpklwOeWuOuwsTTs/d5OVexr7HmeZMeY
	 zoYwY/+ekVM3Ivj0t+mkfT/pEoKzp7R3CWVUTrtWPuzCRqo+ONds9qAqEjiI9WXWIR5p5
	 koxFwOhXAnILwcfGRICNLK+4YH6WD5l7YRI7od4xel1Zp0KRL3u+vZGzwLF1YecqGTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aEdQRv1d5Ly4Ee6cGFwELbpJZskgNDizT/jkISMa1e4=;
	b=YNQxH8bmqzvyPY/HStA1GylyqJx0sLknzigFOp9OTUnAROe6ReZw/MsuAHWERnJZ34a7
	 Rf29VG43hHPfN3qVMgqAq5QQ3ZOnn4+AGLGGtT93Qx8GUl9k8ZzxRQSifefvB1hzMHnuf
	 TjviC6q7XbfFhQTa60oGknSy6R3LKy3H4MZ9I4sMHhvkl3zQtf/f0Vlg63HjnccRSOhoX
	 1lxUmGhtEqSFCe3jQZK6H6qf86lPpAzbJ//lHhbxNJwM4U9YB7cxuK+gZgY9FcHD/ZkiA
	 wsHq7VLWa3MT5qVg4rMGufZ6bniDprUlEGMwM93A/4IoATO2/SjUMD0h58SBljZxe9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k3Re21rb;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F27606A687
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F27606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k3Re21rb
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso519619f8f.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054666; x=1796659466; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aEdQRv1d5Ly4Ee6cGFwELbpJZskgNDizT/jkISMa1e4=;
        b=k3Re21rbnQ27Uz0SR6+45fM7FSZPBhgW1F4YJ5ER0X0MzH61IYoZ5VLG/Hb8I7LPut
         ml3YOw/piJXTHCGi5N8HxbRQNZehlYH+g6CFPjk53JIPN25VVbaphYTexaOWzkgV7Yu8
         IAztIxp2p77FHnvtuEpqeMZZADF7nzZS0/yDBa1+o61Givv++5dzbZt95Nh6DkwGrqLu
         WxPonqNHn57kYjukhdOTR03j6pNzLY0APZrzNkFxO4XBSG6APptneeejqNc4+13rTeWy
         6BDduJMmT8R87GPtkBD3Vk5j/aqrMPUfprVGaoZxmL4DR3pevn6VffcX8AT1VEaCIRkK
         VJeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054666; x=1796659466;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aEdQRv1d5Ly4Ee6cGFwELbpJZskgNDizT/jkISMa1e4=;
        b=AOnFy7TJWZoEaqUCNlhWf8T5u9GmgTpzo3WCKZ9x+QDx8DHv/1iwzdv4oNtxedxkpd
         LxOdDypmCu8gGCJOWRvmeU+yQoKQvsqG1oC90DiC5a746AY7Zp5SF6oOjoueI//LglUc
         hCg8BifgiUgVaCdz6dwJZtnugnmeYs+1JmhbrB85rMRzZQzDgMAwq5klaSKNIPvI5URk
         yQY9tjHs6Jd0+61/28FqruLeBpCPkDwQ8c1gV1czOZEjiOSAIrvHyLtVafjKvctiNY2d
         t7gBqAkKURCa3QBNs6j7t52G48n91sSxMXlovRAFSvNA/9qZmuemBupKCn2GmvsvsyxA
         MpaQ==
X-Forwarded-Encrypted: i=1; AL+hErGh4CvKMwUBUBWbM5JHsdna/yzjxeMpOeSf7xk8XwGnS3E2J+E01C3ZCKngze139LniGGsOSaU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wI8LJbXXg604ufUlNN60shYRgstAFkldgsXc766WdERJ3JCY+
	jPQrKdagw6ZjEiZ8OXEnorU0S0gFaubN5EzKi5wl+2ZwyDd4sHZ9dEpVugzGqCG1+HcsHtqukQ=
	=
X-Received: from wmcn6.prod.google.com ([2002:a05:600c:c0c6:b0:4a2:853:1e95])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:4f42:b0:4bb:5c5c:8130
 with SMTP id 5b1f17b1804b1-4bb8881c726mr863954255e9.5.1796054665573; Mon, 30
 Nov 2026 08:04:25 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:24 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160424.2650506-1-dmnk@google.com>
Subject: [PATCH net v3] inet: reject multicast and broadcast bind addresses on SOCK_STREAM
From: Dominik Maier <dmnk@google.com>
To: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Ahern <dsahern@kernel.org>
Cc: Ido Schimmel <idosch@nvidia.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Joanne Koong <joannelkoong@gmail.com>, netdev@vger.kernel.org, 
	dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Binding a TCP socket to an IPv4 multicast or broadcast address lets a
later connect() land on another user's bound unicast port without a
conflict check.

Stream bind accepts multicast and broadcast addresses while clearing the
stored source address, so bind conflict checks see only the receive
address. When connect() later picks a real unicast source address, it
moves the socket into that unicast port bucket without rechecking bind
conflicts.

Reject multicast, limited broadcast, and FIB-confirmed subnet broadcast
addresses on SOCK_STREAM with -EINVAL, and never clear the bound source
address on SOCK_STREAM when a missing FIB table falls back to broadcast.

Fixes: 28044fc1d495 ("net: Add a bhash2 table hashed by port and address")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
---
v3:
- Never clear inet->inet_saddr on SOCK_STREAM so neither the
  missing-FIB-table RTN_BROADCAST fallback nor a FIB broadcast-route
  removal race can leave a SOCK_STREAM socket with inet_rcv_saddr != 0
  and inet_saddr == 0 (Sashiko).
- Drop the __inet6_bind() IPV6_ADDR_MAPPED hunk, which never cleared
  inet_saddr (Sashiko).
- v2: https://lore.kernel.org/netdev/20261124180601.71719-1-dmnk@google.com/
- v1: https://lore.kernel.org/netdev/20261119192152.2643304-1-dmnk@google.com/

Found with an AI-assisted code review tool (ARTIST) and verified in
QEMU/KVM across multicast, broadcast, fresh netns with lo down, empty
VRF tables, and IP_FREEBIND.
 include/net/route.h     |  2 ++
 net/ipv4/af_inet.c      |  9 ++++++++-
 net/ipv4/fib_frontend.c | 24 ++++++++++++++++++++++++
 3 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/include/net/route.h b/include/net/route.h
index 3fccd31eb74d..4fddeb902c5f 100644
--- a/include/net/route.h
+++ b/include/net/route.h
@@ -263,6 +263,8 @@ unsigned int inet_dev_addr_type(struct net *net, const struct net_device *dev,
 unsigned int inet_addr_type_dev_table(struct net *net,
 				      const struct net_device *dev,
 				      __be32 addr);
+bool inet_addr_is_mcast_or_bcast(struct net *net, u32 tb_id, __be32 addr,
+				 unsigned int addr_type);
 void ip_rt_multicast_event(struct in_device *);
 int ip_rt_ioctl(struct net *, unsigned int cmd, struct rtentry *rt);
 void ip_rt_get_source(u8 *src, struct sk_buff *skb, struct rtable *rt);
diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 5d03a9149b40..020924100d9c 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -500,6 +500,12 @@ int __inet_bind(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len,
 	tb_id = l3mdev_fib_table_by_index(net, sk->sk_bound_dev_if) ? : tb_id;
 	chk_addr_ret = inet_addr_type_table(net, addr->sin_addr.s_addr, tb_id);
 
+	err = -EINVAL;
+	if (sk->sk_type == SOCK_STREAM &&
+	    inet_addr_is_mcast_or_bcast(net, tb_id, addr->sin_addr.s_addr,
+					chk_addr_ret))
+		goto out;
+
 	/* Not specified by any standard per-se, however it breaks too
 	 * many applications when removed.  It is unfortunate since
 	 * allowing applications to make a non-local bind solves
@@ -535,7 +541,8 @@ int __inet_bind(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len,
 		goto out_release_sock;
 
 	inet->inet_rcv_saddr = inet->inet_saddr = addr->sin_addr.s_addr;
-	if (chk_addr_ret == RTN_MULTICAST || chk_addr_ret == RTN_BROADCAST)
+	if (sk->sk_type != SOCK_STREAM &&
+	    (chk_addr_ret == RTN_MULTICAST || chk_addr_ret == RTN_BROADCAST))
 		inet->inet_saddr = 0;  /* Use device */
 
 	/* Make sure we are allowed to bind here. */
diff --git a/net/ipv4/fib_frontend.c b/net/ipv4/fib_frontend.c
index 8c123b111b3d..10edb607d99d 100644
--- a/net/ipv4/fib_frontend.c
+++ b/net/ipv4/fib_frontend.c
@@ -289,6 +289,30 @@ unsigned int inet_addr_type_dev_table(struct net *net,
 }
 EXPORT_SYMBOL(inet_addr_type_dev_table);
 
+bool inet_addr_is_mcast_or_bcast(struct net *net, u32 tb_id, __be32 addr,
+				 unsigned int addr_type)
+{
+	struct flowi4 fl4 = { .daddr = addr };
+	struct fib_result res;
+	bool is_bcast = false;
+	struct fib_table *tb;
+
+	if (addr == htonl(INADDR_ANY))
+		return false;
+	if (addr_type == RTN_MULTICAST || ipv4_is_lbcast(addr))
+		return true;
+	if (addr_type != RTN_BROADCAST)
+		return false;
+
+	rcu_read_lock();
+	tb = fib_get_table(net, tb_id);
+	if (tb && !fib_table_lookup(tb, &fl4, &res, FIB_LOOKUP_NOREF))
+		is_bcast = res.type == RTN_BROADCAST;
+	rcu_read_unlock();
+	return is_bcast;
+}
+EXPORT_SYMBOL(inet_addr_is_mcast_or_bcast);
+
 __be32 fib_compute_spec_dst(struct sk_buff *skb)
 {
 	struct net_device *dev = skb->dev;

base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
-- 
2.56.1.911.g883d8bcb20-goog

