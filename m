Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821198;
	b=yjzPKuOCFIB2uR98Z7izPuRPtlAz8PUXwB56Qmo3uRpp/Ausq0i0gdEs57nre0u+K1fM
	 7WwT3PGS2WKIL6tYC9ZQX9ZsRtDbTf+VA9KHmKQi/h9jb8/rHGBnKV31S2GWak9BQuHOQ
	 OMXuNSBFLxgYBZUZ+suxFklQ7hTwMXESOrBDLvxYR1w4ZGnAQ+aPM9taPdMywpxl8B7U1
	 Kszq8jmXw86r0ygz62MKnFGVf0mB/qHDl+M6dPPrS5KpQVJG1onwckJHItBW+5HADzFt4
	 iD8EcneZn2SkjTUTL9UooFHg9JQVR1Dqx/LuxxZ3dXQzX50PGazn5Y/RdUGzC/3kkvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821198;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=v9F74vcT8o+ExmSuyvuSW7GtYIbCm1VQ/OyyvfcHkm0=;
	b=0D/B3RMjj35oqge9xsD3dY+wi7PYQkJ8ylw+R5caMzVrT/TIdXW3RsdM7wa/wxM6H0aK
	 Lly1AOrOKfa2zqHqeWlp/FF5Eg2729UZgUoe5HxX5Y65sNoeb94EbsWVX+HNf7KL8qwo2
	 D29eX7WSLSx+2hcr4hCFnQ8E0vg5Z9XIhfp9vwJ36X+wH3FsrrOsAyY/G+wlLKg9V0hra
	 zfWq4ExwaUiU6IjnkodlphvqOGwblrhb5FBzR5x7W6JC21oo44ZsLIpxiWOWZpe+T0zYv
	 erV2DeaZ2HUWaB3DIT5GLgezb5c8xfHw5xONs6zaQVk51+NWkwB0E4BKOPpBCMIax3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtHdFRK0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD58C606A680
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtHdFRK0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A945A1F0092B;
	Wed,  9 Dec 2026 12:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821198;
	bh=v9F74vcT8o+ExmSuyvuSW7GtYIbCm1VQ/OyyvfcHkm0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RtHdFRK0lqM6vphjoDD20GfId8PlQluosxd5GMWO9PKXhJ/KsgjqxfjxBKZBHOp+7
	 AXLw6vUJ4uULsxJLh3aO+pCHntV2wZqFaa5AzADhERDdCak2iIjwU6lfsZ5BITaIeG
	 VQJLBEgiWi2F6Ek18U8HvP27yJ/8DrkajkZNoGZpLFg0SxFUKyogHL7VT1KxB7zgcI
	 1fa6bdQ8KL+YLy25YCbHuP8v7AQXe/5Z0mw8Tuiu1kLp4AZJMHoMRxsjvJ0u8P+Q3J
	 flIItXXz04IJzO/N3fr/wyo91no84WKoN23gdwDARkVePYf3rci1oAVQg6Jqm3V8qf
	 4/O9PnUL55aCQ==
Subject: Re: [PATCH net] net/sched: protect indev name lookup with RCU
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, vladbu@mellanox.com, sbrivio@redhat.com
Date: Wed, 09 Dec 2026 12:59:57 +0000
Message-ID: <179682119719.3148.8960033307944836237@kernel.org>
In-Reply-To: <20261206-flower-indev2-v1-1-496d534e6161@certik.com>
References: <20261206-flower-indev2-v1-1-496d534e6161@certik.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

--

net/sched: protect indev name lookup with RCU

This patch changes tcf_change_indev() to look up the indev name with
dev_get_by_name_rcu() under rcu_read_lock() instead of
__dev_get_by_name(). It copies the ifindex before leaving the read-side
critical section. The target is flower filter changes that run without
RTNL and race with alternate-name removal.

> diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
> index 9382405b2bab9..03f8262d1b14a 100644
> --- a/include/net/pkt_cls.h
> +++ b/include/net/pkt_cls.h
> @@ -568,19 +568,23 @@ tcf_change_indev(struct net *net, struct nlattr *indev_tlv,

[ ... ]

> -	dev = __dev_get_by_name(net, indev);
> -	if (!dev) {
> +	rcu_read_lock();
> +	dev = dev_get_by_name_rcu(net, indev);
> +	ifindex = dev ? dev->ifindex : -ENODEV;
> +	rcu_read_unlock();
> +	if (ifindex < 0) {
>  		NL_SET_ERR_MSG_ATTR(extack, indev_tlv,
>  				    "Network device not found");
>  		return -ENODEV;
>  	}
> -	return dev->ifindex;
> +	return ifindex;
>  }

[Severity: High]
This fixes the name to ifindex lookup. Does the reverse lookup for the
same attribute still have the same problem?

In net/sched/cls_flower.c:fl_dump_key():

	if (mask->meta.ingress_ifindex) {
		struct net_device *dev;

		dev = __dev_get_by_index(net, key->meta.ingress_ifindex);
		if (dev && nla_put_string(skb, TCA_FLOWER_INDEV, dev->name))
			goto nla_put_failure;
	}

__dev_get_by_index() walks dev_index_hash with a plain
hlist_for_each_entry() and expects the caller to hold RTNL.

fl_tmplt_dump() can call fl_dump_key() without RTNL, without
rcu_read_lock() and without any spinlock. If the template was created
with TCA_FLOWER_INDEV, its mask has meta.ingress_ifindex set
(fl_tmplt_create()->fl_set_key()->tcf_change_indev()).

Here is one way to reach it:

1. An unlocked RTM_DELTFILTER, RTM_GETTFILTER or RTM_NEWTFILTER for
   flower on an ingress/clsact qdisc (prio != 0) runs with
   rtnl_held=false and holds a chain reference.

2. A concurrent RTM_DELCHAIN clears explicitly_created and drops its own
   references. It sends no notification, because the filter request
   still holds a reference.

3. The filter request then drops its reference:

tc_del_tfilter()
  tcf_chain_put()
    __tcf_chain_put()   /* only block->lock (a mutex) is held */
      tc_chain_notify_delete(tmplt_ops, tmplt_priv, ...)
        tc_chain_fill_node()
          fl_tmplt_dump()
            fl_dump_key()
              __dev_get_by_index()

There seems to be a second route. __tcf_chain_get() sends RTM_NEWCHAIN
with chain->tmplt_ops when the first non-action reference is taken on a
chain that only action references are keeping alive.

During this window, unregister_netdevice() in the same netns could
unhash and free a device on the bucket being walked. This walker is not
an RCU reader, so synchronize_net() would not wait for it.

Could that lead to reading dev->index_hlist.next or dev->name from freed
memory? Could nla_put_string() then copy freed slab contents into the
notification?

The regular fl_dump() path calls fl_dump_key() under
spin_lock(&tp->lock). That spinlock acts as an RCU read-side section only
implicitly, and lockdep cannot check it.

Would it make sense to include fl_dump_key() in this fix? It could use
dev_get_by_index_rcu() under rcu_read_lock() and emit the name before
unlocking.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206-flower-indev2-v1-1-496d534e6161%40certik.com
