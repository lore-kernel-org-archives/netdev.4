Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798306215;
	b=up5MFVsWCr5z73HjZtqVpdykwngzXzJ7nyjNUech09U4nAXgVqxk01KTs6T3CiSwjWj/
	 H1zmBM5fb8NKa7VqIM1r3zwW3XFIlzcBKcWLS4ga8IGoTjRZOvociD1mI8L3eEJlB3rmA
	 kk1NtwB4T/zwaV64QNTAENIkxrVrxpYRTZUllxZB6A4OUhGmTsDqoroDK05xmxxb9pl0C
	 mSQHvj3Scr5z+7nLmrqKcZTmsd6/CmGmSTBG65lN18Me0TGWdouAq1xNMOSeM69WBscEx
	 eJ3iWHUOxLhC8fL/dtO/FYKbfT5nQfgMRgTBsX5YdkEdpL6QGM6w2cJyqeL2Ay0svYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306215;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XcqFcG6tQR/2dPfmAPG6ExwLxKY0Llp/2sYcg/f60yw=;
	b=aFg71Vt5uVi7ckTwLNiHtTlSolDhTwx27LPfQmDQqOApX+vJx4nhFTXtvndnw8Zn27TX
	 os7fpOWjheFXJYdbO4ckrvRj4UZc8INQfJFXM4XyjmUoliyHH+bKHh7xItegwFbH9uZjg
	 ag8ig3SeyM9I5ny112CGbrj2eYh6y2EI1xW6NL6BL5+Jy8go7oVEzgA0I/qL7W1yFM7Um
	 AGkq5IinodXETVMJgB8B4D8wcooytwxEJQuncnHh4CfJ5oW9HDLZqB8XVxkNLWYOBES4z
	 DMFop1inEcPh8lL3/JAqSUdK/YmjUtqwOa2/6c6v+waWPDvVAVjSh4JhCTRSn3efl0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Qo0U4H0F;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8188606A320
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 17:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8188606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Qo0U4H0F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798306205; bh=TiEUH5F+0g5Evnu8asgA43lrdhbfuEjRzvmDWMOS1XQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Qo0U4H0FRZrCut5cMpxvi0rnWObIoYAgYD610chSYXRWkK+IQlJRRJFwf6u03846i
	 1HU3C309JPquopD1qdkcku6WspTGRUgsLIILzEX+wGJHNrUlVrBc60nB4ttx1mpOF8
	 svRb9BPpcu/9cpvwE/5vTOn/hkLf8Ca0DUvaUeihF0yJGXB2begAsrEJT7s84RL0At
	 gP1/mxsewY8EoPwD0yVXs4Gwi57s+0viihDN3UzOzFVhXbU73iaZx+HbCdxqa6MNxX
	 NBBuWigomOrLF9u/fCvNXc5dCruFdoy2Nn12L7av6y16TcBmE60gShrp6eJrVrU6Y4
	 LMBMVTTvzYK+w==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 96F1144C0A5A;
	Sat, 26 Dec 2026 18:30:04 +0100 (CET)
Message-ID: <6ede0306-4e26-4f5f-815f-bb50294159b1@corp.free.fr>
Date: Sat, 26 Dec 2026 18:30:03 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 5/6] bonding: serialize adding an SA with a failover
To: Sasha Levin <sashal@kernel.org>, Jay Vosburgh <jv@jvosburgh.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Nikolay Aleksandrov <razor@blackwall.org>, Leon Romanovsky
 <leon@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Jianbo Liu <jianbol@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Jarod Wilson <jarod@redhat.com>,
 Eren Chou <manbing3@gmail.com>, Zizhen Liu <pointerliu@126.com>,
 netdev@vger.kernel.org
References: <20261225031758.2043429-1-sashal@kernel.org>
 <20261225031758.2043429-5-sashal@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <20261225031758.2043429-5-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/25/26 04:17, Sasha Levin wrote:
> Until an SA has moved,
> bond_ipsec_dev() returns NULL without a warning and packets are
> encrypted in software.

Hi Sasha,

maybe there is a joint effort here.

During non-reg tests on IPsec offload on mlx5 I hit a kernel panic and 
proposed fix [1].

With v1 I took a bullet from sashiko (obviously...) and tested and 
proposed a v2 with a patch2 to address sashiko findings (a second oops 
when using bonding). (and took a second sashiko bullet on that v2 too, I 
need to address now, a missing test on GRO...).

bond_ipsec_dev() runs in xfrm_output(). The packet gets XFRM_XMIT at the 
bonding device after that. validate_xmit_xfrm() then returns it as it 
is. A queue_id override, a failover or a tc redirect on a slave gives it 
to a device that does not hold the SA.

mlx5 can oops with such a packet (tested and reproduced here with 
reproducer of patch 2 in [1]). Patch 2 in [1] fix the oops for mlx5 but 
it sends the packet unencrypted. with the following fix packet is 
dropped instead of forwarded unencrypted. (it relies on your patch 4 & 
5, I tested this here).

(=> feel free to use, modify, fold code below)

-----< snip >-----
diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
index 3bbb970cd337..b2358fb8c6fc 100644
--- a/net/xfrm/xfrm_device.c
+++ b/net/xfrm/xfrm_device.c
@@ -112,6 +112,14 @@ static inline bool xmit_xfrm_check_overflow(struct 
sk_buff *skb)
  	return false;
  }

+/* Only xso.dev and the bonding slave that holds the SA encrypt the 
packet */
+static bool xmit_xfrm_dev_ok(const struct xfrm_state *x,
+			     const struct net_device *dev)
+{
+	return dev == READ_ONCE(x->xso.dev) ||
+	       dev == READ_ONCE(x->xso.real_dev);
+}
+
  struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, 
netdev_features_t features, bool *again)
  {
  	int err;
@@ -124,14 +132,23 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff 
*skb, netdev_features_t featur
  	struct net_device *dev = skb->dev;
  	struct sec_path *sp;

-	if (!xo || (xo->flags & XFRM_XMIT))
+	if (!xo)
  		return skb;

+	sp = skb_sec_path(skb);
+	x = sp->xvec[sp->len - 1];
+	if (xo->flags & XFRM_XMIT) {
+		if (likely(xmit_xfrm_dev_ok(x, dev)))
+			return skb;
+
+		kfree_skb_list(skb);
+		dev_core_stats_tx_dropped_inc(dev);
+		return NULL;
+	}
+
  	if (!(features & NETIF_F_HW_ESP))
  		esp_features = features & ~(NETIF_F_SG | NETIF_F_CSUM_MASK);

-	sp = skb_sec_path(skb);
-	x = sp->xvec[sp->len - 1];
  	if (xo->flags & XFRM_GRO || x->xso.dir == XFRM_DEV_OFFLOAD_IN)
  		return skb;
-----< snip >-----


[1] 
https://lore.kernel.org/netdev/20261223001236.2696968-1-acassen@corp.free.fr/
