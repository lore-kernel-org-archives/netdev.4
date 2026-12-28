Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492783;
	b=nkiGhpGZm3EyBavHIKRPRWRPqF2LQCZmcjJJ4j4vHNi5JP4vvd/Xz9e7IPwJ6JOO9kWc
	 txoUfUVlEpgjuplZPtHhSJAhXAmL355A2y6yliTF+KNOYlcUuUOyXXNZfmluFbaBcuTEC
	 7IWDP3eXbib1PCdIsjZNWaTHNLWDbc6Vb9PVqM7AlvPRqLk+0iYIsEqD60ENxmqa8ysYF
	 UZbl2mRDo0Iyzf5t7mjxaB97T0/oCun4hMvOKd6czB53R6BDNB9iY2H6x5xTHPXyBsLpg
	 2V2ZiUjQaRTj0KRxcT7ABfBc1YWGYMav71MJPqcpnad2yGzSUbuXLdq+vGZ2pw1tV1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492783;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=r9zco9lGmZWJp2G1Wrg5NZR2LpUhY48JQZksGqJTBeY=;
	b=DxsvV7LpmY3+oh6E0eppp/yS5RT4pV+qtst++mi7TnDaCoi5ngKHdmsp94SAdxO2UyeZ
	 2zqN4GmAL70susCS7VA8mw8HnQO9hBYECW/NGkl/DX/ghX6JLLzF2HUJidrB1MrAwEef3
	 Zh7uBKVjJuS4CtyvSVY18QDTncMXD+rUmssvyF/jDP/+qhK4ukIyhn7ZJz95KAYNJnjUR
	 HrLqXfr2IDoQ32KDmDNOVkl4yqixuzHJ3Ol9+F9j71adXR2qcHQWxMXfGrwCDIwald209
	 ZhCT3h1Ul+NycandBmyQgheuOVA3Zc/YYYMs3/Nzz8ejHt2CpaFymyF+HJ2UtLhRj7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kBI/Lqas";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAA9606A695
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBI/Lqas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D19B1F000D9;
	Mon, 28 Dec 2026 21:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492783;
	bh=r9zco9lGmZWJp2G1Wrg5NZR2LpUhY48JQZksGqJTBeY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kBI/Lqas2Z93YfPDOvAVG1eDBpvdjRm6SSG42Ach2QtqnNDArDgZSrBSP8yBae1Tt
	 sI3UndEmx/cTktebouhTL8IhKIPSgHXWCRqyfH7ttXbMPDYEfKIoCW/9YmY+TOE5AZ
	 +orREk8pKvf2dRXnlIUz8Gebpw2uRU0EVLaWRxUp/OEFLlel1J78ESdKjUbmsWpij2
	 2wDTUJkDlhiKS34tATHBrDaMsXAXrZqCJ2GjA5hFsA/xGVRADNduDioyninMOG+bOI
	 7ak9fauvZJE0DpjThT34zsCD2/sRh0XyobDfsD1ljRiad06U6A95EADpEhbmVO/VPf
	 Ro3hvnPMEphmw==
Subject:
 Re: [PATCH net 2/6] bonding: don't call the xfrm callbacks of a nested bond
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, razor@blackwall.org, leon@kernel.org, hangbin.liu@linux.dev,
 steffen.klassert@secunet.com, cratiu@nvidia.com, jianbol@nvidia.com,
 tariqt@nvidia.com, jarod@redhat.com, acassen@corp.free.fr, manbing3@gmail.com,
 pointerliu@126.com, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 21:19:42 +0000
Message-ID: <179849278202.2435140.17951602197276650021@kernel.org>
In-Reply-To: <20261225031758.2043429-2-sashal@kernel.org>
References: <20261225031758.2043429-2-sashal@kernel.org>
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

- [Low] The changelog says "With this series but without its fifth patch
  an SA was left behind 56 times and the dump worked each time." Once…

Pre-existing issues:
- [High] Resolved later in this series; retained only because
  requires_validation is set (baseline decision: false).

--

bonding: don't call the xfrm callbacks of a nested bond

This commit makes bond_ipsec_dev() return NULL when the active slave uses the
xfrm callbacks of a bond. This stops the statistics and ESN callbacks from
recursing through xs->xso.dev until the stack overflows. The separate
netif_is_bond_master() test in bond_ipsec_offload_ok() is dropped.

> Found while reviewing a fix for a report from slockdep, a static
> lock-order checker, and reproduced on an unmodified kernel in a VM. The
> slaves are a netdevsim port and a bond. Each round adds 30 SAs with
> "ip -batch", writes the nested bond to active_slave meanwhile and runs
> "ip xfrm state"; the report came after 1 to 1064 rounds in eight boots.
> With this series but without its fifth patch an SA was left behind 56
> times and the dump worked each time.

[Severity: Low]
This isn't a code bug, but can "this series" and "its fifth patch" be resolved
once this commit is merged or backported on its own?

The sentence is also the only hint that this commit stops the recursion in
bond_ipsec_dev() but leaves the race that creates the stale SA.
bond_ipsec_add_sa() in drivers/net/bonding/bond_main.c still programs the SA
and sets real_dev before it takes ipsec_lock:

	err = real_dev->xfrmdev_ops->xdo_dev_state_add(real_dev, xs, extack);
	if (!err) {
		xs->xso.real_dev = real_dev;
		ipsec->xs = xs;
		INIT_LIST_HEAD(&ipsec->list);
		mutex_lock(&bond->ipsec_lock);

Could the changelog name the companion fix by subject ("bonding: serialize
adding an SA with a failover") and say that this patch only prevents the
recursion?

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index ad0c0ffaa9afc..2ec6bdde04273 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c

[ ... ]

> @@ -449,6 +451,10 @@ static struct net_device *bond_ipsec_dev(struct xfrm_state *xs)
>  	if (!slave)
>  		return NULL;
>  
> +	/* The callbacks of a nested bond would start again from xso.dev */
> +	if (slave->dev->xfrmdev_ops == &bond_xfrmdev_ops)
> +		return NULL;
> +
>  	if (!xs->xso.real_dev)
>  		return NULL;
>  

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
bond_ipsec_dev() still return a device that does not own the SA when the
active slave is an ordinary NIC?

Just below this hunk, a mismatch is only logged and the active slave is
returned anyway:

	if (xs->xso.real_dev != slave->dev)
		pr_warn_ratelimited("%s: (slave %s): not same with IPsec offload real dev %s\n",
				    bond_dev->name, slave->dev->name, xs->xso.real_dev->name);

	return slave->dev;

The mismatch seems possible when an SA is added while the bond fails over from
slave A to slave B:

CPU0
bond_ipsec_add_sa()
   samples curr_active_slave, gets A
   xdo_dev_state_add() on A

CPU1
bond_change_active_slave()
   bond_ipsec_del_sa_all()      SA is not on ipsec_list yet
   switches the active slave to B
   bond_ipsec_add_sa_all()      SA is not on ipsec_list yet

CPU0
   xs->xso.real_dev = A
   list_add() to ipsec_list

After that, bond_xfrm_update_stats() (for example from an SA dump) and
bond_advance_esn_state() call the driver of B with an xso.offload_handle that
was created by A.

mlx5 casts the handle without checking who created it, in
mlx5e_xfrm_update_stats() and mlx5e_xfrm_advance_esn_state():

	struct mlx5e_ipsec_sa_entry *sa_entry = to_ipsec_sa_entry(x);

netdevsim stores a small integer in the handle, so could a mixed pair of
slaves oops here?

On transmit, bond_ipsec_offload_ok() returns true for any non-NULL device.
Can B then be handed a packet that skipped software encryption, although the
SA was never installed on B?

This appears to be resolved later in the series by "bonding: serialize adding
an SA with a failover". That patch returns NULL from bond_ipsec_dev() on a
mismatch and holds ipsec_lock from slave selection until the SA is listed.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225031758.2043429-1-sashal%40kernel.org
