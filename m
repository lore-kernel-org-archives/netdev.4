Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126701;
	b=tjrY0pZ7bl/dRfGBbKyI8xVKTG9hGwcKZZ0sj6+lCrq53ILn4h1lN031R+qQZJSa2yZm
	 sjlT7lDvpX84hUZwVy8R3JVZ4pjXvkv69ZGL4OogPvCVUujYtpQo/oqQX406mmR49WdP7
	 7UcPl/M/fVg92nvuCsAAgnVLX9V/lRYHMOxJdA6eGv6c3ya7ydXAkNWHtlLpxquazAT/c
	 czXzXe3k8zF4k1UzZZMXhIasHwIf75n+IhE10XGQD2x98uAY3f1MoznsPopq0i56yH+I9
	 bJegv2W+S2CprmyYOq5j7CiyW7D2WAxnBlhVaPURtpBQ1uyx0QGUGHDeFXBL6YP4afA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=oYc1hAbbNAB+VmGj7wqhNW9pvQbs/a7yPThjEwBndrw=;
	b=DQ6B04xMjzCw9h8CUQp6YPCv8WGgHeQXT6Pkr5sOYP+T7k31s2gZ1i3IY9LBAmcFfPyb
	 Q5AYP8Fol+xacQalXYAgqxoqqt9O8tOcV9cdhRieXljEidFUkz1NlEoAM8dZnVbo+EDpk
	 qd7ZVOaRBAMTL+Ta4jfyEYUQfxf/gJMZdRdvgdgnvxxvCAURfuf+bhgXpYlA4cV8crc6H
	 ZdZl7/WBp0K8imhLXnWj9uLXozZpUdbX30/qRNqeIZW+JVTCf9ejj5NFVmsJ7kelW1H9q
	 qcST9CUbSHcvF4qMvnCGQfo7cWh8EwZuw1NdpwZfg7Aeu7Kh1DIX5edjDkxiXjcErmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wptng+tA;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75967606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75967606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wptng+tA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1722574f8f.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126700; x=1798731500; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oYc1hAbbNAB+VmGj7wqhNW9pvQbs/a7yPThjEwBndrw=;
        b=wptng+tAOiZ6/Tcy3Q5EcnXqskWx+f/Zm6IprOM68awoitGDmkvfl3LYUECNoORCy3
         Hzjm2im3PAGKodaJPHqANyoVxjbdQhucY04WABgzK8H0lZO/mhEc6lFrTMmxWCajLevO
         Q0BJPdyRvZq4HGmcYPukX0puRoTjeVHIw8Kgzu3ZcSDjOwCGeCn4mS12V54btUaWdo73
         K/VvgGJByiMXX+KjZJAB0bW/76GoFIx4YYD3fvmuk4xEKcXI82U/XYA59UEsiP5di1eO
         4b940Q0DewSHbmtIsuX534gp2220liOZYaGmhX5HWYoh5+eAIqWNn671ihWcx0+xjH/z
         BZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126700; x=1798731500;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oYc1hAbbNAB+VmGj7wqhNW9pvQbs/a7yPThjEwBndrw=;
        b=SlVs343+CXqAD8jyUGR6qp5RPk+fty48qaM9DV2XG4PWRl0tuA3b5sH+f50MSjI/Vn
         ki11sp2oCqXt+6dVw6Zf3ybEMtY3g2dIS0Ws3WpbO1JOQ2EPl3Z2+EmudViesfqkbN3S
         O7fsO5BviyBopbdubL9ZxYjm1Mrxd3xCmE6zUsM9ZCLQIaUgfNmSj5ajMH4xwm7Inf1B
         TJIJ8LLGUIYshvyg0PgcWkaXx6aun5DTtFfL4yVUUszP1l9yenLVyOtWN9kcZfGmgFMd
         jQV0+1vRJ3tKtvl8he1LiKncY+GsP6iyauK8thOLYANT7TnR0OlguRkD4XLW8yXObuFW
         UQJg==
X-Gm-Message-State: AB4q+uHwHWgHW/AXfjNueTyviN4J4bpitHr4M3Z8mZGUzKaECQom7AlP
	i3AQchYjDFQfq6ioWMxJjK5Lqzos0Xow7EnDc6TytBpGPoqEPpaoNPyLPYy4wRCN
X-Gm-Gg: AZFdTZfAYW+B/IBW0wGa2oXjnWbL/drAAUdfvZrsZ0+aeZj2Q97kXgVV0kF5zmt2OGm
	hiFqcCmmSlrr5o5jZQFWiamsHHnUvpngdGTZQJGMboORfkIPT60m6z8kzdrBk64MfklvNMOnGRf
	xfhdTLfAvIERTQLgwr7M0FLJ1moxlxEVHNNNyW2+ZXiPJAHW4blUXbdl7aPxv9YYPXP3wYjgPSb
	Zkvl5m1AxI8H9a6YzTrO1BnJ7brlA3ZDo+FPtHEHz+T4fglxEAHld8DTbfoi0I7bP5+sp1Bq0RC
	5T/fow2+wCa1IbeyOO6UXtaTV6JPrGJqun6UJ0RD1+XnfrVxybjquvVKak4sD/ktSk+80G7XQdD
	ETazsnHQBO//5lwOD/SGVjgGrybACNtRr4pd5miI6qW907Ps41+XeEJeZJ5djhdPrTICBhGcIQp
	B08g7N1YBtisvNG6MQhHr305hEm4z4ZrgcknmbI43mhblXnuJ4yri/HnGhFePt9J8sHhBbay4wb
	YFCQb729DRXD6Zghrv6Habl6l+n59cTUzJx4Nd/lNWW2NbjyojSFgpdNoLzLUhcYMe3MEavhJlq
	W8tGnDmwGT+BNmMCS34ecvhKLqNS4Vi7lxehCHoZDfphERYiiytARRGotB0oSwi2Px6TFQ1a3yU
	xlQzEXO3z3GJOuDFMyYDtnX37clys0nUPHfwGwS8CbTx5haAGkgTbeRTb/MpDV9H1FF75/Onygk
	u3gh7VeGMux7UugLz+7kHGjXCIm2+ExQ==
X-Received: by 2002:a5d:588d:0:b0:4ef:fa19:13b4 with SMTP id ffacd0b85a97d-4f00dc03376mr17140060f8f.38.1798126699634;
        Thu, 24 Dec 2026 07:38:19 -0800 (PST)
Received: from localhost (79.103.16.154.dsl.dyn.forthnet.gr. [79.103.16.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm6645952f8f.2.2026.12.24.07.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:38:19 -0800 (PST)
From: Asterios Panoras <asteriosp98721@gmail.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 ncardwell@google.com, lorenzo@google.com, jiayuan.chen@linux.dev
Subject: [PATCH net v2] sock_diag: add missing netlink_net_capable() check for
 SOCK_DESTROY
Date: Thu, 24 Dec 2026 17:36:57 +0200
Message-ID: <179812661787.534350.11514455391684247176@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

SOCK_DESTROY ("ss -K") lets a process with CAP_NET_ADMIN close sockets
that belong to other processes. sock_diag_destroy() checks this with
ns_capable(), which only looks at the process that sends the request.
The netlink socket may have been opened by a different process with
fewer privileges, and that one is not checked.

Use netlink_net_capable(), which looks at both. Commit 90f62cf30a78
("net: Use netlink_ns_capable to verify the permisions of netlink
messages") fixed the same problem in other netlink code. The check needs
the request skb, so pass it to sock_diag_destroy(). The target socket is
always looked up in the netns of the request, so the user namespace that
is checked stays the same.

"ss -K" works as before. It sets a destination address, and in that case
only the sender is checked, see commit 2d7a85f4b06e ("netlink: Only check
file credentials for implicit destinations").

Tested with User Mode Linux on TCP, UDP and RAW sockets. A request sent
with CAP_NET_ADMIN over a netlink socket opened without it was accepted
before, and now it fails with EPERM.

An AI assistant (Claude) was used to help find and fix this. I reviewed
the patch myself.

Fixes: 64be0aed59ad ("net: diag: Add the ability to destroy a socket.")
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Signed-off-by: Asterios Panoras <asteriosp98721@gmail.com>
---
v2:
  - use netlink_net_capable(), which is simpler. Thanks to Jiayuan Chen
    for the review and the suggestion.
  - shorter commit message
v1: https://lore.kernel.org/netdev/179803980243.2731582.16893190841696331558@gmail.com/

I also ran "ss -K" on TCP and UDP sockets and the selftests diag_uid and
mptcp/diag.sh, with and without the patch. The only failures were in the
"many msk" and "many cestab" checks of diag.sh on a busy host, and they
also happen without the patch.

 include/linux/sock_diag.h | 2 +-
 net/core/sock_diag.c      | 4 ++--
 net/ipv4/raw_diag.c       | 2 +-
 net/ipv4/tcp_diag.c       | 2 +-
 net/ipv4/udp_diag.c       | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/sock_diag.h b/include/linux/sock_diag.h
index 110978dc9..76d3b9bf6 100644
--- a/include/linux/sock_diag.h
+++ b/include/linux/sock_diag.h
@@ -95,5 +95,5 @@ bool sock_diag_has_destroy_listeners(const struct sock *sk)
 }
 void sock_diag_broadcast_destroy(struct sock *sk);
 
-int sock_diag_destroy(struct sock *sk, int err);
+int sock_diag_destroy(const struct sk_buff *in_skb, struct sock *sk, int err);
 #endif
diff --git a/net/core/sock_diag.c b/net/core/sock_diag.c
index f67accd60..0957ebc20 100644
--- a/net/core/sock_diag.c
+++ b/net/core/sock_diag.c
@@ -309,9 +309,9 @@ static int sock_diag_bind(struct net *net, int group)
 	return 0;
 }
 
-int sock_diag_destroy(struct sock *sk, int err)
+int sock_diag_destroy(const struct sk_buff *in_skb, struct sock *sk, int err)
 {
-	if (!ns_capable(sock_net(sk)->user_ns, CAP_NET_ADMIN))
+	if (!netlink_net_capable(in_skb, CAP_NET_ADMIN))
 		return -EPERM;
 
 	if (!sk->sk_prot->diag_destroy)
diff --git a/net/ipv4/raw_diag.c b/net/ipv4/raw_diag.c
index 943e5998e..fe4e4a890 100644
--- a/net/ipv4/raw_diag.c
+++ b/net/ipv4/raw_diag.c
@@ -202,7 +202,7 @@ static int raw_diag_destroy(struct sk_buff *in_skb,
 	sk = raw_sock_get(net, r);
 	if (IS_ERR(sk))
 		return PTR_ERR(sk);
-	err = sock_diag_destroy(sk, ECONNABORTED);
+	err = sock_diag_destroy(in_skb, sk, ECONNABORTED);
 	sock_put(sk);
 	return err;
 }
diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
index 67a21b3cf..6c64822a0 100644
--- a/net/ipv4/tcp_diag.c
+++ b/net/ipv4/tcp_diag.c
@@ -649,7 +649,7 @@ static int tcp_diag_destroy(struct sk_buff *in_skb,
 	if (IS_ERR(sk))
 		return PTR_ERR(sk);
 
-	err = sock_diag_destroy(sk, ECONNABORTED);
+	err = sock_diag_destroy(in_skb, sk, ECONNABORTED);
 
 	sock_gen_put(sk);
 
diff --git a/net/ipv4/udp_diag.c b/net/ipv4/udp_diag.c
index f4b24e628..93d566e90 100644
--- a/net/ipv4/udp_diag.c
+++ b/net/ipv4/udp_diag.c
@@ -198,7 +198,7 @@ static int udp_diag_destroy(struct sk_buff *in_skb,
 		return -ENOENT;
 	}
 
-	err = sock_diag_destroy(sk, ECONNABORTED);
+	err = sock_diag_destroy(in_skb, sk, ECONNABORTED);
 
 	sock_put(sk);
 

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.43.0

