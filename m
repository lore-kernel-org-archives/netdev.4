Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492785;
	b=cSdVsbZucDxnAONZCldhTtSGMLGuLnA0mQuOV2nZVbNUHAy181XCxaiXZ03q1XcFYji1
	 b9zZcP43xC9RT54XFBFmKWP4UBlosOinTTPVmE8h3ugrlTFmvu3IbzSS8E5bNWEg6LGPH
	 Qn/1X2AxDRM+m/l7Co/WWX6i4ecVKg8yrSjynIDNEWqkep47Twkn5rm3lI5R/nwW25xh0
	 j6f+S90dDyn9ajB2SjLC15NEaW5yakRhNnfb6TKj2L7IFOTf3BaFksMwCKsPcXT5ReefU
	 W/QzPCBYdO01hxFvd5JVB+qJ3BbfSF0PomcsJHKqwioFAUHGM5NCa0wNlxcKky43B0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492785;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8OJob4vNISU0/AjZWFF6n+Ea2R6SKJCWlXzfpUb+dn0=;
	b=P+jV1ELvFd33ap46FaflxeiSC8BTykakuUWSOZAR0dHtAjLlbzx2eaVxm1nCMtN7wqXU
	 VSLcFJpwdaXri0qUmz95yf+LXDzLZu1YrVfCCv+XvAGvXjmL/jkCIABa1UT0aiUJJBqss
	 5V6wsW/brNc506LRsvCPtkQvQ/gw5rQgMIqwaW+ydAYimdWYYOTFvj5qR6G4UxOLQ1Lwo
	 3AoGhv+8X7ThQ6DWDrWal+2GfUn2Bk85tetLpVdZR2RBWsglggCRNzaEmBD6+sVXPmBLT
	 FeauRUKa3JhaEJG4up0xS/n0lQslnCrVvuHc8fjzIb6EWUruJup8UE2U7g5Rqjh0YnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyRpMp+z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C8E606A68A
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyRpMp+z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DC341F000DA;
	Mon, 28 Dec 2026 21:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492785;
	bh=8OJob4vNISU0/AjZWFF6n+Ea2R6SKJCWlXzfpUb+dn0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nyRpMp+zFuYpJOiNW+xNQ6jpEFdpMXiFH2FfpeRXRH8SfRcL4S5dzW1uJFXwAB4MO
	 iRr+f0sRlLHWGx/+DhO0FyOAvbCHOUg+C9hGQgnUhVy+mClgBPQq2FHxXPIYuqfAQ0
	 Pnky54T9MM3Lx++uZw9supGsU8CVkuxP5NAWyuRC9FuRB/i+5gyLhs+WHLkn29P0tC
	 Xy5nEMuQseixQ31tRf0dGQVLQGeOZaLNkjeOlCrFVzO8HBk2IGOKqrKkuDqTmCthtF
	 P+6T33r/gVLEZSwb2OmiUal+vW4NuP0MzXuSYenQlNAqAz4Ux9HyLkw/sTIRGe06oP
	 rUF9zANLUXZ/A==
Subject: Re: [PATCH net 3/6] bonding: use an exact test for a nested bond in
 bond_ipsec_add_sa()
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, razor@blackwall.org, leon@kernel.org, hangbin.liu@linux.dev,
 steffen.klassert@secunet.com, cratiu@nvidia.com, jianbol@nvidia.com,
 tariqt@nvidia.com, jarod@redhat.com, acassen@corp.free.fr, manbing3@gmail.com,
 pointerliu@126.com, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 21:19:43 +0000
Message-ID: <179849278363.2435140.735574478257313885@kernel.org>
In-Reply-To: <20261225031758.2043429-3-sashal@kernel.org>
References: <20261225031758.2043429-3-sashal@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] bonding: Fixes tag cites 43eca05b6a3b instead of b121693381b1

--

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -498,7 +498,7 @@ static int bond_ipsec_add_sa(struct net_device *bond_dev,
>  
>  	if (!real_dev->xfrmdev_ops ||
>  	    !real_dev->xfrmdev_ops->xdo_dev_state_add ||
> -	    netif_is_bond_master(real_dev)) {
> +	    real_dev->xfrmdev_ops == &bond_xfrmdev_ops) {
>  		NL_SET_ERR_MSG_MOD(extack, "Slave does not support ipsec offload");
>  		err = -EOPNOTSUPP;
>  		goto out;

[Severity: Low]
This isn't a bug in the code change, but does the Fixes: tag point at
the right commit?

The tag cites 43eca05b6a3b ("xfrm: Add explicit dev to
.xdo_dev_state_{add,delete,free}"). That commit added the bond_dev
parameter to bond_ipsec_add_sa() and passed real_dev down to
xdo_dev_state_add(), but it did not add or change the
netif_is_bond_master(real_dev) test being replaced here.

The test that reads IFF_MASTER without RTNL came in with b121693381b1
("bonding: disallow setting nested bonding + ipsec offload").

The race looks harmful before 43eca05b6a3b as well. If the test missed
a nested bond while IFF_MASTER was cleared, bond_ipsec_add_sa() called
xdo_dev_state_add(xs, extack) on it. That re-entered
bond_ipsec_add_sa() with xs->xso.dev still set to the outer bond, so it
could recurse for as long as the flag stayed clear. 43eca05b6a3b seems
to have changed only the symptom, from recursion on the outer bond to
an add on the nested bond.

With the current tag, stable trees that have the racy test but not
43eca05b6a3b, such as 6.12.y, 6.6.y and 6.1.y, are likely to be skipped
when this fix is selected for backporting.

Should this be the following instead?

Fixes: b121693381b1 ("bonding: disallow setting nested bonding + ipsec offload")

If 43eca05b6a3b was chosen on purpose, because the leaked SA described
in the changelog needs the explicit device argument, could the
changelog say so and mention how older trees are affected?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225031758.2043429-1-sashal%40kernel.org
