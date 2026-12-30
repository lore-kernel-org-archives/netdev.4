Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602466;
	b=uq1FSn1IzATfK/M6bXGJfFBqQRPmIp5T8P5FyqLNLhiq+zn86Woe8e/SPqbc2M7SO/Hj
	 ff5AjwUSE8Bbch5AK/S/x9/WC8e5J8xkbH9L57R34hvkFVKfphD9suaVNi1nZD/Te8aXR
	 LRHrLKXPggUctthUhF4t0Y1vG/wFbMQXy3loyxOIuJ4nN0iBwHeK1VFx2/vfFpKE70EyI
	 c0cWL56I0WZ3VwEbMyGBlQdplqwpyuoNGNAnjsrIDnns9rxaS2hLfATl8oTSyLolf7Xc/
	 2REDh9HZo3oHso8QGt1H43683zc21UrARI6XyVYOOOyeF6NEKXe12hZPpo8lNlNhfCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=eRrmdi2UeoU6ig9ioDIpcDxqmjqSLmST/DR0ttTy2Lg=;
	b=rXsJV6leptBODyyRnShxUBGVPj+0pJtouvrxUvUyxMQQBpKKLb+dx3tGT5kxXWeQSfIW
	 nFDJZFQX4yirCKX1Xz62oNr/N0lrf8HM/cTMrZPbTaTd4NoiFbS4fulTNGj2agfKCXd3D
	 kfabBGVb6/ATclyeOrlLQp/tdi47DoaDxc83qXVGUbWW0+TKZk3JOQyS1WEsW+sUM4As5
	 bh5OXOBXK7GLk9RUfCIMTlMLijzwayP7kG4sinSBcqZzjKblStgKiqZz5ZHnh9Vjwc42h
	 UNbZujJDTHGpLq/ozHu18dCYXCcwpBccqQI3wzDmn69YTboley/PcMDNUfTRjgR3ljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="o/RhL75a";
	arc=none smtp.remote-ip=209.85.128.199
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC32A606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 03:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC32A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o/RhL75a
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b8f15a023fso73350217b3.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798602465; x=1799207265; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eRrmdi2UeoU6ig9ioDIpcDxqmjqSLmST/DR0ttTy2Lg=;
        b=o/RhL75a8JLI2fLVjBUxYBE7mctTce/vfr16awgJIK4ML2jOlA05oHGrog3edV70LE
         NqX1UeUi1sqnthcV3yrL9300CUrcCGg/IRjdrJOAn7CFSbIPpkRScJWmJlC1p0Rj8/9o
         9wjwlMqz4RVMYfEhdBjz8ciyofxp6ObuBGrqnOrmJ/rMHpfXz8yqhrInfM1NFF0YkOTO
         9q+atNBIxXTJdjjmGhF165wLeGOtNtmYNCVuD2JY81QCEXIGkiWQfaNfQf4l5Hai1nlf
         /loV8Nu4me6mtqinq06BMFZ4VrTSvVjM1WfVu36y6jY6SznwGgDDz19aJCYaKquuAkTx
         Uk6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602465; x=1799207265;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eRrmdi2UeoU6ig9ioDIpcDxqmjqSLmST/DR0ttTy2Lg=;
        b=upjK3jv/pbrUJKoLx7BNfGlwC5akMAYXALo+WWnIsgzUbWMJIDQrPAybyrd+hzw8LC
         L/23qQcJxbwF+FHrRGXZ4vSNdKUi43lG9IyRL09IThIveAPBcs2O+5mOpiuQqT5yzz32
         KukKeEH8Ooj0S/vOL1xeaYCU4F+acUgaypvC4PWwlJGKcq6PSktnV4rFurDd/HNU+iwA
         mDZlyN/kt49Rdbub5OMfG/JfMfDKPQbh5Y5s+reybeLmcuwxMBJ/gQQ9eJoGNyaI3jRr
         ErADJgf/MWtSQOeySGBndMO0dliPSRQpoqrTpWsg/06x9g18o5zDB+dhLz40k/JkUIf8
         J+jg==
X-Gm-Message-State: AB4q+uHbCnjz+Zlf9qQhMbnQ1vnboJBzPxLIrzcJyEBYHvqWLCKeq/CQ
	oV5+v0YqRqCxj5kvwcoyVeHQ5NkNtaCYYoqq3qlgB8WBglTqoxYZN0xfWBff8NqJowXByn4a5gK
	pHf2h6NvUmD4bVF0LXSpoWoaGjlEWz5wCaEwH9Qy9tY6nv6eEhYJhFKt+AxnySYeB6mriHkkURo
	CWlfIbNqTBxjqbED6XVUsw3JdeXO16WRQdGL9WrDmQvw==
X-Received: from ywtt16.prod.google.com ([2002:a05:690c:a590:b0:8b8:f5e3:ee1f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:690c:388:b0:8b5:6a83:5e05
 with SMTP id 00721157ae682-8b9192e8ff0mr81466607b3.62.1798602464616; Tue, 29
 Dec 2026 19:47:44 -0800 (PST)
Date: Tue, 29 Dec 2026 22:46:40 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230034743.1481558-1-willemb@google.com>
Subject: [PATCH net] ieee802154: 6lowpan: avoid read beyond tail on PF_PACKET sends
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	linux-wpan@vger.kernel.org, Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"

Validate the IPv6 network header length in lowpan_xmit() with
pskb_may_pull(), instead of repurposing hard_header_len.

This matches the behavior of net/bluetooth/6lowpan.c and other L3 devices
with hard_header_len == 0, such as ip6_tunnel, sit, and gtp.

Commit 87a93e4eceb4 ("ieee802154: change needed headroom/tailroom") moved
802.15.4 MAC headroom into needed_headroom. And repurposed hard_header_len
as sizeof(struct ipv6hdr) to make AF_PACKET SOCK_RAW reject frames shorter
than an IPv6 header.

The non-standard hard_header_len makes AF_PACKET set skb->network_header
40 bytes beyond the IPv6 header. Which makes lowpan_header_compress() read
ipv6_hdr(skb) past skb->tail on 40-to-79-byte frames (and wrong payload
bytes on larger frames).

Discovered by Sashiko review; tested over mac802154_hwsim with AF_PACKET.

Fixes: 87a93e4eceb4 ("ieee802154: change needed headroom/tailroom")
Signed-off-by: Willem de Bruijn <willemb@google.com>

---

This issue was discovered in the process of removing dev_validate_header()
and min_header_len in [1].

[1] https://lore.kernel.org/netdev/20261129163327.893403-1-willemb@google.com/
---
 net/ieee802154/6lowpan/core.c | 3 +--
 net/ieee802154/6lowpan/tx.c   | 3 ++-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/ieee802154/6lowpan/core.c b/net/ieee802154/6lowpan/core.c
index 6a8d6852cb93..0c84614e9bb1 100644
--- a/net/ieee802154/6lowpan/core.c
+++ b/net/ieee802154/6lowpan/core.c
@@ -109,8 +109,7 @@ static const struct net_device_ops lowpan_netdev_ops = {
 static void lowpan_setup(struct net_device *ldev)
 {
 	memset(ldev->broadcast, 0xff, IEEE802154_ADDR_LEN);
-	/* We need an ipv6hdr as minimum len when calling xmit */
-	ldev->hard_header_len	= sizeof(struct ipv6hdr);
+	ldev->hard_header_len	= 0;
 	ldev->flags		= IFF_BROADCAST | IFF_MULTICAST;
 	ldev->priv_flags	|= IFF_NO_QUEUE;
 
diff --git a/net/ieee802154/6lowpan/tx.c b/net/ieee802154/6lowpan/tx.c
index d346e906e41e..5cf71c1e21ca 100644
--- a/net/ieee802154/6lowpan/tx.c
+++ b/net/ieee802154/6lowpan/tx.c
@@ -255,7 +255,8 @@ netdev_tx_t lowpan_xmit(struct sk_buff *skb, struct net_device *ldev)
 
 	pr_debug("package xmit\n");
 
-	if (skb->protocol != htons(ETH_P_IPV6)) {
+	if (skb->protocol != htons(ETH_P_IPV6) ||
+	    !pskb_may_pull(skb, sizeof(struct ipv6hdr))) {
 		kfree_skb(skb);
 		return NET_XMIT_DROP;
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog

