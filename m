Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344452;
	b=GYW2hWEyQUOITx0P6W4Smn5klIIfWkxLBndJPQtiSoMfS7cXMPNeA7flWTfkBgmoHcmb
	 kFAg5YsOxb2vtnJUuED09u43j7ZAxYTF4E5IOt5biSi0DZQYXzzJjoO5Hv5nZvLz9/bkT
	 5GYEeodMFF4iXdSrOLklGmnAw+LDjCLjERdR9KhXJs4egkfEykQhbuPY18/8pJpMMT+vT
	 xwGbcC4VeUfTDBf3Y6pZDPcOYvYXT/uQQek1N0CdACS7k66Rz+oQo6kbm8so453mUxv1J
	 fa/DjGFmU91a+Lp4gSlzxuo1gkEasS+Fs4xtC9WvsSEQy/cSg4nfao5WL4GAZrj+dbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344452;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yttyCYAf6X+ODXntmpikY3QwAywdcvB1SzNfyAGcMOI=;
	b=yQHRy+E1m883+Jg2fHuchol3pGauM/o1948B5ykdJXMT9rzICNrlCBa9oN9H9oB2aJoJ
	 vgQe1Qj74hMtL7baD/KsgfMw/zC4Kd7q5fJCEMkeFUvkQWRVTSM4sCUNoOXR2eY+XIof8
	 sMBAkePTVveNzPD2f/LpNa6ql7sWqpC1qI6WXDR7ior9HXUwDqcjjGHYwN+V9gPUQt9yK
	 83CBiiLkB/rJbuuXXLW6tzDEMS2hnzxAZSev4F5C1j7qOZjFdL2EmTNRhYgpZldZwuqs0
	 AUXZtkbTPuKX0YwhDAj84B44EflgoWYGZLFgaiEBZGE+hzv+KuLdCwaPwZ5pPONSBlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bn0PWAEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D9C606A331
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 14:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bn0PWAEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A11831F01567;
	Tue, 15 Dec 2026 14:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344451;
	bh=yttyCYAf6X+ODXntmpikY3QwAywdcvB1SzNfyAGcMOI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Bn0PWAENlBoVlIbbGO9wuZ+AnrOxE9UDgATI7624EnHv8+PDTHswtDsa0qRvPYSwD
	 xnWfWbR33YOnqOpuierHCxe/AkRCFZebGK7XxG93QTQtAeYNcPVLBdr3AcG7MXrlCq
	 xfAehIy6PZiCAncVZFF3kTyLXJS1hLxTMsKSNe+s0eKAZSZBeywz2blejs6F7hEA5I
	 eRCrECIpBxSOqgFdi5pf5TlhJjYEysmeca3J4oMjJUEDH7llJOVLFYaKnqFbUjBqVP
	 B83dQvkSpOlTwke+ARAfBFbNMSahtVe8vO8gtTXa4gEiShEjO8tNViMloqX8Tnetml
	 g8joVDwbEprYg==
Subject: Re: [PATCH net v3] net: mctp: propagate local route creation errors
From: netdev-bot+sashiko@kernel.org
To: rlaguswns901@gmail.com
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org,
 kuba@kernel.org
Date: Tue, 15 Dec 2026 14:20:51 +0000
Message-ID: <179734445115.3136.12083775531675066444@kernel.org>
In-Reply-To: <20261211140139.10887-1-rlaguswns901@gmail.com>
References: <20261211140139.10887-1-rlaguswns901@gmail.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mctp_rtm_newaddr() (net/mctp/device.c) treats -EEXIST from the
  new mctp_route_prepare_local() as success: `if (rc && rc != -EEXIST) {…

--

net: mctp: propagate local route creation errors

This patch splits mctp_route_add() into a validate step and a publish
step. With that split, mctp_rtm_newaddr() can allocate and validate the
local route before it installs the EID, and publish the route afterwards.
The goal is for RTM_NEWADDR to fail, and not leave an EID without a local
route, when route creation fails.

> diff --git a/net/mctp/device.c b/net/mctp/device.c
> index 9f76ff092559a..d73b66207d793 100644
> --- a/net/mctp/device.c
> +++ b/net/mctp/device.c

[ ... ]

> @@ -229,16 +230,24 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	memcpy(tmp_addrs, mdev->addrs, mdev->num_addrs);
>  	tmp_addrs[mdev->num_addrs] = addr->s_addr;
>  
> +	rc = mctp_route_prepare_local(mdev, addr->s_addr, &rt);
> +	if (rc && rc != -EEXIST) {
> +		kfree(tmp_addrs);
> +		return rc;
> +	}
> +

[Severity: Medium]
If this returns -EEXIST, can RTM_NEWADDR still succeed and leave the EID
without a local route on this device?

On -EEXIST, rt stays NULL. The EID is still swapped into mdev->addrs,
nothing is published, and 0 is returned.

The -EEXIST comes from mctp_route_validate(), which uses
mctp_rt_compare_exact():

net/mctp/route.c:mctp_rt_compare_exact() {
	return mctp_route_netid(rt1) == mctp_route_netid(rt2) &&
		rt1->min == rt2->min &&
		rt1->max == rt2->max;
}

That comparison ignores rt->type and rt->dev. So -EEXIST doesn't
necessarily mean that this device already has an RTN_LOCAL route for the
EID. Two cases look reachable.

First, if an RTN_UNICAST route for [X,X] was added via RTM_NEWROUTE
(mctp_newroute()->mctp_route_add()), a later RTM_NEWADDR for X returns 0
and no local route is created. Packets to X would then keep matching the
unicast route (output = mctp_dst_output) and get forwarded instead of
delivered locally.

Second, EID X may already be on device A with its own RTN_LOCAL route.
Adding X to device B in the same net passes the per-device memchr() check
and gets -EEXIST. The address is installed on B without a route. A later
RTM_DELADDR of X on B then does:

mctp_rtm_deladdr()
  mctp_route_remove_local(B, X)
    mctp_route_remove()

net/mctp/route.c:mctp_route_remove() {
	...
		if (mctp_route_netid(rt) == netid &&
		    rt->min == daddr_start && rt->max == daddr_end &&
		    rt->type == type) {
			list_del_rcu(&rt->list);
	...
}

Since rt->dev isn't checked here, wouldn't this delete A's local route,
leaving A with EID X and no local route?

The commit message says it fixes RTM_NEWADDR returning "success and leave
an EID without a local route", and the subject says "propagate local route
creation errors". The -EEXIST exception isn't mentioned.

If tolerating -EEXIST is meant to let the same EID be used on more than
one interface, could that be documented? Could a conflicting route that
isn't an RTN_LOCAL route for this mdev be rejected instead?

>  	/* Lock to write */
>  	spin_lock_irqsave(&mdev->addrs_lock, flags);
>  	mdev->num_addrs++;
>  	swap(mdev->addrs, tmp_addrs);
>  	spin_unlock_irqrestore(&mdev->addrs_lock, flags);
>  
> +	if (rt)
> +		mctp_route_publish(net, rt);
> +
>  	kfree(tmp_addrs);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211140139.10887-1-rlaguswns901%40gmail.com
