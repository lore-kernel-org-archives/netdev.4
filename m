Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013905;
	b=xZlFX/JtRNEbfG3ixkn+FPGX7e3P5wiDs1m4ccdci9bOOmmMcsXBuY4vk7afnxERC2xJ
	 2akEyZucNpMKYhwzED7rY5GsA24mmWS7xD/AhYytJo8M+qHXhzDr/JpBNcDizwtVk6qEZ
	 NCFa2Spr1CoQCjgpRQikK9PNA+p3wf5AwbjtILUPW/IKioYJt7xF8ShUd6uuK7YlFyziS
	 88dolBVSzrR9P26UKgFsDROtmVpUmNPJlr2ei4Ay+drURD60fI8WxG926jU83KHVRpH+X
	 V+dXJTPwVtT788K/5DkoHcWd0FsCdqp1tkiZQLDRNQ3jc5NrCxyX/D+9N+6TAQUSnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2Cp08EF8eOlLXJ9lgiphDJXY9PFEiDSXzH5wAIhzO8k=;
	b=zLSXBRgfF2YcbHVc/tyIMpUtNECM9fqbnyHa6SqwP6tmSGp4/jD7rMiirIFDEbzh/XmW
	 D/FO/NFZwX5nCPLXGoxQs+iIejJb2zMcv+3zPqI9+NvbzJYXBmjgvi6jy32mmCQZ7bAO6
	 lJlchokPLfdpvBd+HpNaOUiLgmm+Qeu12RGWXDdZLV7sCXhDImJ9ZOcAgKQ416Ag1i9TO
	 IWzo0q7RcIVn6TCt4XD42xIK0iwqNJJQ2OxdZri971sioSPGCXoqSmknmW5vOC39e4kqK
	 FnujzAhqrzQDRRb8z1dUVXLIiLgZ9fQX6dMURzyCiGHaP/dnT66eCsJLUnwCjBiIIxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejjUxmPT;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E7F606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 08:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejjUxmPT
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1179768b3a.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013904; x=1798618704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Cp08EF8eOlLXJ9lgiphDJXY9PFEiDSXzH5wAIhzO8k=;
        b=ejjUxmPTHyfsU1a8KUn71Wghh58OFBGfdbaChPT9YVDJfdQ22s8zDYXYpdsVQANPoY
         m4UNeXlLPQ8IRXJceXC4vylXOtfzbfhb91vYfueSzmIr43AcpAVGaTWXo4o7HZeQkNLS
         Bxvlg4UANa/nb2t1kcnZyUmyrgZwlWTNLmMAOdji4Gfn39AHAyq340hj59JIkhc+WD3A
         n5KedMokgQ1N4AbCWQ8aesFtqY4+eZbn9piPXaJ+ykhxnGQeCZagvjsIUZyyWd7gQMjY
         7VLRK2tIkrM9ZrjQsvoy750cCMUl7lTbTa6n/2OV0s0OV7aFp9BXTKJrxj/42ixnrP+/
         FSDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013904; x=1798618704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Cp08EF8eOlLXJ9lgiphDJXY9PFEiDSXzH5wAIhzO8k=;
        b=CwX0nu+EQqAM/rA+NuF4tkWWt743QI+8ivtBX4vDhRP6rA7CwWTZb/JIox4Sbzg1Ss
         KuT858oKi4icFArISxebkZNaPf/9RjI6HQE1OSjyMX/WBnsqZtBZQbMR0aDazXWIO/Zx
         cv8iXLaZeuAXM7+lnipJnM6OuEXgSwaPcnI9x9pxTFp9zMO/gavrYWdJj44tIbBADw+g
         k7qjkCtJBjOHai6WujoxJFbDlXajrNxDIJY6DCngaAj69+ZofuBL1H4MK2T1bdkc2EiX
         iSmYdemxWZREJl1PeDfh/ZuiaH2kMjrzkFf3rVYG7+FOuvgyAAvdTckyXnIaBItwqNrE
         nXXg==
X-Gm-Message-State: AB4q+uG8GLhhmFfWalqWJV6iunXrQ5kDTtTKhsyJDJEpE6d2PJDy1fID
	szJO26eWvFIMxCEvGM2rsNbgyzVX4gi+jDIAdqFBMYGKUtflpfCaJ31sw5Wnn03uyUg=
X-Gm-Gg: AZFdTZcFi7WGclKOEIyZpQs80vmWhuv7i5LcsA3vNp8B0Ux/YoBtYfuIaTaXMGZz/kq
	IhpTF6tFAC2frksOqgX9ffK2Okka7U0WhIEFif+CB3mZRKun1kDy4s9InTth6mvKlopBeuUeGSI
	Fp49b855Im7GGRmxhC5vPgvb6ki8JYrOz6eyGM0T4yew5Uizubiy6vGKKdR4RNJP864t7LiYW+3
	MTa2IooFiz1fpFLLYrUx5HIlPJgp6OXmDbWKZrG7h4m6DkemjhWBJLV2TexizV55QbXxPNVO47I
	ZXktNOYgIqGIEWa9SiVrmLM/di78nv9mz7CKwLx+S8ZImC88nfas4NlBvLIVgA/Gll3/8SCq0T8
	tcygjuC1cqtIK6N0gJNYsf08/BKh9EdpsSFZndeGhEw/K+wwGYV0PwrAN94VsXB9KicqtbYD4nD
	EWeUJb/kk53GVoYdCVrnfj+ACTth/JqvHt3SbbCV8EPKJKhTBENWKfhQIND4aHO/9W4SJXgJJgI
	NN0+/oIL+HU8IB2EdY6vUhysuzJXu5zKAnKhle8AR5hglSScX10UX7qs+WMO6CWL2JKb74+dW4k
	jlHFtFEK9yK/oGLQsIIOsR/H0va7dBNpRBoQThvuYWD9xDgzoG3oF9rGRrmNk9hsBgBfpHz8L23
	mmj5vso/SiUKJDkAHJAl2I+LgmfkzTlTjjkY=
X-Received: by 2002:a17:90b:2250:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbbaeacbd8mr2723066a91.6.1798013903637;
        Wed, 23 Dec 2026 00:18:23 -0800 (PST)
Received: from JUNVYYANG-MC1.tencent.com ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm17381615a91.17.2026.12.23.00.18.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 00:18:23 -0800 (PST)
From: Jun Yang <juny24602@gmail.com>
To: netdev@vger.kernel.org
Cc: Jun Yang <junvyyang@tencent.com>,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Eyal Birger <eyal.birger@gmail.com>,
	Benedict Wong <benedictwong@google.com>,
	Shannon Nelson <sln@onemain.com>,
	Lorenzo Colitti <lorenzo@google.com>,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: do not keep a route of another netns in tunnel device bundles
Date: Wed, 23 Dec 2026 16:18:10 +0800
Message-ID: <20261223081813.93584-1-juny24602@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Jun Yang <junvyyang@tencent.com>

xfrmi_xmit2(), vti6_xmit() and vti_xmit() do the xfrm lookup in the
netns the device was created in, but hand it the route of the skb, which
belongs to the netns the device was moved to. xfrm_bundle_create() keeps
that route in xdst->route.

A packet queued below the device holds the bundle, and so the route. If
the netns of the device is dismantled in the meantime, releasing the
packet makes dst_destroy() read the IPv6 dst_ops of a freed struct net:

  BUG: KASAN: slab-use-after-free in dst_destroy (net/core/dst.c:113)
  Read of size 8 at addr ffff8881068ea130 by task swapper/2/0
  Call Trace:
   dst_destroy (net/core/dst.c:113)
   rcu_core (kernel/rcu/tree.c:2650 kernel/rcu/tree.c:2919)
   handle_softirqs (kernel/softirq.c:669)

The trace is from v7.4 (87b69755cfd3).

xdst->route is only used to compute and revalidate the mtu of the
bundle. When the device is in another netns, replace it with the path of
the bundle once the mtu checks of the device are done.

Fixes: 895de9a3488a ("vti4: Enable namespace changing")
Fixes: 61220ab34948 ("vti6: Enable namespace changing")
Fixes: f203b76d7809 ("xfrm: Add virtual xfrm interfaces")
Cc: stable@kernel.org
Reported-by: TencentOS Corvus AI <corvus@tencent.com>
Signed-off-by: Jun Yang <junvyyang@tencent.com>
---
A KASAN reproducer for this issue is available if requested. This bug was found using hy4 and corvus ai.

 include/net/xfrm.h             | 22 ++++++++++++++++++++++
 net/ipv4/ip_vti.c              |  2 ++
 net/ipv6/ip6_vti.c             |  2 ++
 net/xfrm/xfrm_interface_core.c |  2 ++
 4 files changed, 28 insertions(+)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea1cb..698d27f38e2d 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1133,6 +1133,28 @@ static inline void xfrm_dst_destroy(struct xfrm_dst *xdst)
 	if (likely(xdst->u.dst.xfrm))
 		xfrm_state_put(xdst->u.dst.xfrm);
 }
+
+/* Replace the route of another netns in a new, unshared bundle by its path. */
+static inline void xfrm_dst_drop_foreign_route(struct dst_entry *dst,
+					       struct dst_entry *orig)
+{
+	struct xfrm_dst *first = (struct xfrm_dst *)dst;
+
+	if (!orig || first->path == orig)
+		return;
+
+	for (; dst && dst->xfrm; dst = ((struct xfrm_dst *)dst)->child) {
+		struct xfrm_dst *xdst = (struct xfrm_dst *)dst;
+
+		if (xdst->route != orig)
+			continue;
+
+		dst_hold(first->path);
+		xdst->route = first->path;
+		xdst->route_cookie = first->path_cookie;
+		dst_release(orig);
+	}
+}
 #endif
 
 void xfrm_dst_ifdown(struct dst_entry *dst, struct net_device *dev);
diff --git a/net/ipv4/ip_vti.c b/net/ipv4/ip_vti.c
index c4f14d42df24..800f95cac545 100644
--- a/net/ipv4/ip_vti.c
+++ b/net/ipv4/ip_vti.c
@@ -257,6 +257,8 @@ static netdev_tx_t vti_xmit(struct sk_buff *skb, struct net_device *dev,
 	}
 
 xmit:
+	if (!net_eq(tunnel->net, dev_net(dev)))
+		xfrm_dst_drop_foreign_route(dst, skb_dst(skb));
 	skb_scrub_packet(skb, !net_eq(tunnel->net, dev_net(dev)));
 	skb_dst_set(skb, dst);
 	skb->dev = skb_dst_dev(skb);
diff --git a/net/ipv6/ip6_vti.c b/net/ipv6/ip6_vti.c
index c79027839151..10bc0d8eed1d 100644
--- a/net/ipv6/ip6_vti.c
+++ b/net/ipv6/ip6_vti.c
@@ -529,6 +529,8 @@ vti6_xmit(struct sk_buff *skb, struct net_device *dev, struct flowi *fl)
 	}
 
 xmit:
+	if (!net_eq(t->net, dev_net(dev)))
+		xfrm_dst_drop_foreign_route(dst, skb_dst(skb));
 	skb_scrub_packet(skb, !net_eq(t->net, dev_net(dev)));
 	skb_dst_set(skb, dst);
 	skb->dev = dst_dev(dst);
diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea74..c6c025bd2199 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -503,6 +503,8 @@ xfrmi_xmit2(struct sk_buff *skb, struct net_device *dev, struct flowi *fl)
 	}
 
 xmit:
+	if (!net_eq(xi->net, dev_net(dev)))
+		xfrm_dst_drop_foreign_route(dst, skb_dst(skb));
 	xfrmi_scrub_packet(skb, !net_eq(xi->net, dev_net(dev)));
 	skb_dst_set(skb, dst);
 	skb->dev = tdev;

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.43.7

