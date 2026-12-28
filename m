Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492788;
	b=kUut+rBQ18J+wMM0l522uptAIWOZH3gFM53FRvoQvAQLoy6iFFllzM05Dcp3kP5JlO+c
	 UXNIWNtiRJsuPFxtztSyw0+8qGJwsGpZsupu98DnyMO4tRSRfgKhV1azjwZzvaObG7tsr
	 m8G09VAc81MLNr91oqrd97MpibZZ7r8wQKS6mi2EcyRLkkNk3khOAFzp/GlFz0ktcaRMq
	 dw52vDZMoCEU6EKS0MsFtG9DPM/JP/VqHHG4FCC9rTCtrWngfxTZ8m+cNEfhfe2ho3Pet
	 t+4m7bQNMlkYyjtjP2aHAtrq+ntSCQLgY77OOPnvOzqwq0buAySxch+6y2KbFUiBO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492788;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Lw63Zi6Jdh7EEX9ZGtOC2ET3aU/3M8nWVLnvuLROC+Q=;
	b=mX6crb2QX//KPDuic9NArAC2FCvmnFuNk+WDpINQL/3bWMXVOIorYaEi3wrsx7w04SJa
	 ZsRCJbHKd0oTuvHepQYlj21Xb6t3DBW2WSZoQSAuiEssV6gm/rHM8FK1cvVQSmZCoomZv
	 yLpv2k8+cx93dmLWw0tNzhUPg8W5SWL1O0M+O2coPa6p+GeqQwm+zaGwBqvB54Epp/AXC
	 mbvvvGqrCrTOM6orzLQZR/5eXjS5rLwpaEcY2IQ3E+NkLrxyA9FBvOB8RjK7FY/2IJ92L
	 0MLLGG5fw4iMXqSr+qdvEx5aqjpyeQuUDO1iZrCdf5syGE9gyBet3lHDYR4UF3jD6Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpwnJYgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9628B606A68B
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpwnJYgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45FD21F000DA;
	Mon, 28 Dec 2026 21:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492788;
	bh=Lw63Zi6Jdh7EEX9ZGtOC2ET3aU/3M8nWVLnvuLROC+Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EpwnJYgxqHD0F/ggMnLysSRdUUEgNmHdTo4XC5Uai8j0GGEKX4eCNgEn1TAFqtve8
	 GlZ8/971y/EsrOPGMBxwluR/eQMt1mxRJ3uD0BCaymEuS1XhhCZSfr3BUylL35XsdW
	 0qKedP4Psez/0YNKG4EGA2USiF2WdUdMKJLwV84ZiLGu+84uWKg4CQ0cT5rH+6LYg7
	 WwJVsQccxM0aC5myOn0aYzLTsboP4SooESsL3NR+a0SbZqu0gFJyaVU2HEhBJUK2AD
	 XRrqtcKS/XcLE+vfZOioug66NW1pqFN6/KOZj+qt6fihGmyAayM6eqgOv7RYdvqUll
	 aEPB51SelJ45Q==
Subject: Re: [PATCH net 5/6] bonding: serialize adding an SA with a failover
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, razor@blackwall.org, leon@kernel.org, hangbin.liu@linux.dev,
 steffen.klassert@secunet.com, cratiu@nvidia.com, jianbol@nvidia.com,
 tariqt@nvidia.com, jarod@redhat.com, acassen@corp.free.fr, manbing3@gmail.com,
 pointerliu@126.com, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 21:19:46 +0000
Message-ID: <179849278685.2435140.7196638066850666201@kernel.org>
In-Reply-To: <20261225031758.2043429-5-sashal@kernel.org>
References: <20261225031758.2043429-5-sashal@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 (2) · Medium: 0 (3) · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] bond_ipsec_del_sa() (drivers/net/bonding/bond_main.c:642) still
  races with a failover when xfrm calls it without x->lock.
- [Low] The locking comments for the fields this patch works on do not
  match the code.
- [Low] bond_ipsec_add_sa_all() now also rejects a slave without
  xdo_dev_state_delete, but the warning in that branch still says "no…
- [Low] bond_ipsec_add_sa() now allocates the list entry before it checks
  whether the slave supports offload.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, and a later patch
  in the series fixes it.
- [High] This problem wasn't introduced by this patch, but the offload
  decision for a packet is not tied to the slave that sends it.
- [Medium] This problem wasn't introduced by this patch, but the selftest
  bond_ipsec_offload.sh cannot fail on its last check.
- [Medium] This problem wasn't introduced by this patch, but bonding
  accepts crypto offload of ESN states on slaves that cannot advance the…
- [Medium] This problem wasn't introduced by this patch, but
  bond_ipsec_add_sa() and bond_ipsec_add_sa_all() do not check the…
- [Low] This problem wasn't introduced by this patch, but
  bond_ipsec_offload.sh does not test that a failover removes the SAs…

--

bonding: serialize adding an SA with a failover

This commit holds ipsec_lock in bond_ipsec_add_sa() from the choice of the
slave until the SA is on the list, so that an SA added during a failover
can't be left in the old slave. The removal code moves into a new helper,
bond_ipsec_unprogram(), which uses the device that has the SA and is also
called from bond_ipsec_add_sa_all(). bond_ipsec_dev() now returns NULL while
an SA is still in another slave, and mutex_destroy() moves to
bond_destructor().

> drifts without one. No hardware was used. The selftests
> bond_ipsec_offload.sh, bond-eth-type-change.sh,
> bond_stacked_header_parse.sh and rtnetlink.sh (IPsec part) pass.

[Severity: Medium]
This isn't a bug introduced by this patch, but can the last check in
tools/testing/selftests/drivers/net/bonding/bond_ipsec_offload.sh ever make
the script fail?

After the flush, the script does:

    [ "$line0" -ne 1 ] || [ "$line1" -ne 1 ]
    check_fail $? "bond_ipsec_offload SA not removed from driver"

    exit "$EXIT_STATUS"

check_fail only updates RET, through ret_set_ksft_status() in
tools/testing/selftests/net/lib.sh. RET is merged into EXIT_STATUS only in
log_test(), and no log_test follows this check.

If a netdevsim port still has an SA after the flush, it looks like nothing is
printed and the script returns success. Would a log_test after the check_fail
fix this?

[Severity: Low]
This is a pre-existing issue, but should bond_ipsec_offload.sh also check that
a failover removes the SAs from the old slave?

test_offload() reads only the debugfs file of the current active slave:

    grep -q "SA count=2 tx=3" "$sysfs" && grep -q "tx ipaddr=$dstip" "$sysfs"

The script then flushes all states right after the second test_offload. If
both ports had the SAs after the failover, which is one of the faults this
patch fixes, the test would still pass.

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index b889f4b83d9f8..d8060c7f9e805 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -455,13 +455,10 @@ static struct net_device *bond_ipsec_dev(struct xfrm_state *xs)
>  	if (slave->dev->xfrmdev_ops == &bond_xfrmdev_ops)
>  		return NULL;
>  
> -	if (!xs->xso.real_dev)
> +	/* During a failover the SA can still be in the old slave. */
> +	if (READ_ONCE(xs->xso.real_dev) != slave->dev)
>  		return NULL;

[Severity: High]
This is a pre-existing issue, but can the result of this comparison be stale
by the time the packet is sent?

bond_ipsec_offload_ok() in drivers/net/bonding/bond_main.c calls
bond_ipsec_dev(), drops the RCU lock and returns only a bool.
bond_xmit_activebackup() later reads curr_active_slave again, so a failover in
between can send the packet through a different slave.

The changelog says "Until an SA has moved, bond_ipsec_dev() returns NULL
without a warning and packets are encrypted in software". Doesn't that hold
only for packets checked after real_dev was cleared?

Can this sequence put the ESP payload on the wire in cleartext?

xfrm_output()
  xfrm_dev_offload_ok() returns true
                                  bond_change_active_slave()
                                    publishes the new slave
esp_xmit() on the bond
  xo->flags |= XFRM_XMIT
  payload is left unencrypted
bond_xmit_activebackup()
  sends to the new slave
validate_xmit_xfrm() on the slave
  XFRM_XMIT is set, returns skb

If the new slave has no ESP offload, there seems to be neither a software
fallback nor a drop. For drivers without xdo_dev_state_free, such as ixgbe,
bond_ipsec_unprogram() also returns before synchronize_net(), so packets in
flight aren't waited for:

	if (!need_free)
		return;

Separately, can a packet still queued in the qdisc of an old mlx5 slave use a
freed sa_entry? synchronize_net() doesn't wait for queued packets, and
mlx5e_xfrm_free_state() doesn't clear offload_handle.
mlx5e_ipsec_handle_tx_skb() only tests that the handle is non-zero before:

	sa_entry->set_iv_op(skb, x, xo);

This is from reading the code and was not reproduced.

[ ... ]

> @@ -485,8 +482,17 @@ static int bond_ipsec_add_sa(struct net_device *bond_dev,
>  	if (!bond_dev)
>  		return -EINVAL;
>  
> -	rcu_read_lock();
> +	ipsec = kzalloc_obj(*ipsec);
> +	if (!ipsec)
> +		return -ENOMEM;
> +

[Severity: Low]
Could this allocation stay after the check for offload support in
bond_ipsec_add_sa() (drivers/net/bonding/bond_main.c)?

If kzalloc_obj() fails and the active slave has no IPsec offload, the function
now returns -ENOMEM where it used to return -EOPNOTSUPP. For crypto offload,
xfrm_dev_state_add() falls back to software only for -EOPNOTSUPP:

	if ((err != -EOPNOTSUPP && !is_packet_offload) || is_packet_offload) {

The SA creation then fails, although the list entry was not needed.

>  	bond = netdev_priv(bond_dev);
> +
> +	/* Held until the SA is on the list, so that a change of the active
> +	 * slave either finds the SA or is seen here.
> +	 */
> +	mutex_lock(&bond->ipsec_lock);
> +	rcu_read_lock();

[ ... ]

> @@ -498,34 +504,75 @@ static int bond_ipsec_add_sa(struct net_device *bond_dev,
>  
>  	if (!real_dev->xfrmdev_ops ||
>  	    !real_dev->xfrmdev_ops->xdo_dev_state_add ||
> +	    !real_dev->xfrmdev_ops->xdo_dev_state_delete ||
>  	    real_dev->xfrmdev_ops == &bond_xfrmdev_ops) {

[Severity: Medium]
This isn't a bug introduced by this patch, but should bond_ipsec_add_sa() and
bond_ipsec_add_sa_all() in drivers/net/bonding/bond_main.c also check
xdo_dev_state_advance_esn for states with XFRM_STATE_ESN?

xfrm_dev_state_add() rejects such a state if the device lacks that callback,
but it only looks at the bond, which always has it. The check isn't repeated
for the real slave.

With crypto offload of an ESN state on a netdevsim, ixgbe or ixgbevf slave,
the state is accepted. bond_advance_esn_state() then skips each update with
only a rate-limited warning:

	pr_warn_ratelimited("%s: %s doesn't support xdo_dev_state_advance_esn\n", __func__, real_dev->name);

[Severity: Medium]
This is a pre-existing issue, but should bond_ipsec_add_sa() and
bond_ipsec_add_sa_all() in drivers/net/bonding/bond_main.c check the bonding
mode as well?

bond_setup() installs bond_xfrmdev_ops in every mode, and bond_enslave() sets
curr_active_slave in modes such as balance-rr. The SA is then programmed into
that slave, but bond_ipsec_dev() refuses offload for every packet:

	if (BOND_MODE(bond) != BOND_MODE_ACTIVEBACKUP)
		return NULL;

Outbound packets are always encrypted in software and the SA takes a slot in
the slave's table for nothing.

Once the table is full, a driver error such as the -ENOSPC from
nsim_ipsec_find_empty_idx() makes the SA creation fail instead of falling back
to software.

[ ... ]

>  	err = real_dev->xfrmdev_ops->xdo_dev_state_add(real_dev, xs, extack);
>  	if (!err) {
> -		xs->xso.real_dev = real_dev;
> +		WRITE_ONCE(xs->xso.real_dev, real_dev);

[Severity: Low]
This isn't a runtime bug, but could the locking comments be updated along with
this change? The one for real_dev in struct xfrm_dev_offload
(include/net/xfrm.h) says:

	 * Protected by xfrm_state.lock AND bond.ipsec_lock in most cases,
	 * except in the .xdo_dev_state_del() flow, where only xfrm_state.lock
	 * is held.

After this patch:

- bond_ipsec_add_sa() and bond_ipsec_free_sa() write real_dev with only
  ipsec_lock held
- bond_ipsec_dev() reads it under RCU with neither lock
- bond_ipsec_del_sa() uses READ_ONCE() because xfrm can call it without
  x->lock, for example from the error path of xfrm_add_sa()

The callback is also named xdo_dev_state_delete, not xdo_dev_state_del.

In struct bonding (include/net/bonding.h), ipsec_lock is still described as
"protecting ipsec_list", but it now also covers the choice of the slave and
the changes of real_dev and old_dev.

[ ... ]

> @@ -535,12 +582,16 @@ static void bond_ipsec_add_sa_all(struct bonding *bond)

[ ... ]

>  	if (!real_dev->xfrmdev_ops ||
>  	    !real_dev->xfrmdev_ops->xdo_dev_state_add ||
> +	    !real_dev->xfrmdev_ops->xdo_dev_state_delete ||
>  	    netif_is_bond_master(real_dev)) {
>  		if (!list_empty(&bond->ipsec_list))
>  			slave_warn(bond_dev, real_dev,

[Severity: Low]
Should the warning in this branch of bond_ipsec_add_sa_all()
(drivers/net/bonding/bond_main.c) change too? It still prints:

	"%s: no slave xdo_dev_state_add\n",

For a slave that has the add callback and lacks only xdo_dev_state_delete, the
log names the wrong callback. A neutral text like the one in
bond_ipsec_add_sa(), "Slave does not support ipsec offload", would fit all
cases.

> @@ -571,7 +622,7 @@ static void bond_ipsec_add_sa_all(struct bonding *bond)
>  		    real_dev->xfrmdev_ops->xdo_dev_state_delete)
>  			real_dev->xfrmdev_ops->xdo_dev_state_delete(real_dev,
>  								    ipsec->xs);
> -		ipsec->xs->xso.real_dev = real_dev;
> +		WRITE_ONCE(ipsec->xs->xso.real_dev, real_dev);

[Severity: High]
This is a pre-existing issue, and a later patch in this series fixes it, but
at this commit can the xdo_dev_state_add() call earlier in this loop of
bond_ipsec_add_sa_all() (drivers/net/bonding/bond_main.c) read freed keys?

The loop passes every SA on ipsec_list to the new slave, including states that
the xfrm garbage collector is already destroying. The list holds no reference
to them.

xfrm_state_gc_destroy() in net/xfrm/xfrm_state.c frees x->aead, x->aalg and
x->ealg before xfrm_dev_state_free() takes the SA off the bond's list:

xfrm_state_gc_destroy()
  kfree_sensitive(x->aead)
                                  bond_ipsec_add_sa_all()
                                    xdo_dev_state_add()
                                      driver reads xs->aead
  xfrm_dev_state_free()
    bond_ipsec_free_sa()

The final patch, "bonding: don't offload dead xfrm states to the new slave",
skips dead states and holds a reference during the add, which closes this.

>  		spin_unlock_bh(&ipsec->xs->lock);
>  	}
>  out:
> @@ -588,11 +639,10 @@ static void bond_ipsec_del_sa(struct net_device *bond_dev,
>  {
>  	struct net_device *real_dev;
>  
> -	if (!bond_dev || !xs->xso.real_dev)
> +	real_dev = READ_ONCE(xs->xso.real_dev);
> +	if (!bond_dev || !real_dev)
>  		return;

[Severity: High]
Can bond_ipsec_del_sa() in drivers/net/bonding/bond_main.c still race with a
failover when xfrm calls it without x->lock?

The changelog says that closing this race needs a change in net/xfrm, but it
doesn't say what can happen until then, and no patch in the series seems to
close it.

real_dev is read once here, but it is then dereferenced with no lock, RCU
section or device reference. bond_ipsec_unprogram() also relies on a dead
state having already been deleted from the slave:

	WRITE_ONCE(xs->xso.real_dev, NULL);
	/* Don't double delete states killed by the user. */
	if (xs->km.state != XFRM_STATE_DEAD)
		real_dev->xfrmdev_ops->xdo_dev_state_delete(real_dev, xs);

These callers don't hold the lock of the state being deleted:

- the xfrm_add_sa() error path, for example -EEXIST for a duplicate SA
- the xfrm_state_update() success path, which holds only x1->lock
- the error paths of xfrm_state_migrate_install() and xfrm_do_migrate_state()

Can the SA be left in the old slave like this?

xfrm_add_sa()
  x->km.state = XFRM_STATE_DEAD
                                  bond_ipsec_unprogram()
                                    sets real_dev to NULL
                                    skips xdo_dev_state_delete()
  xfrm_dev_state_delete()
    bond_ipsec_del_sa()
      real_dev is NULL, returns

ixgbe has no free callback, so its rx_sa_list would keep rsa->xs after the
xfrm_state is freed, and ixgbe_ipsec_find_rx_state() dereferences it in the
receive path. mlx5e_xfrm_free_state() would free sa_entry while it is still in
ipsec->sadb.

If xfrm_add_sa() or one of the migrate error paths is preempted right after
the READ_ONCE(), can the slave be released and freed before
real_dev->xfrmdev_ops is read? That would be the same use-after-free that the
changelog quotes.

Can the driver also see two deletes for one SA? The migrate error paths delete
first and set the state afterwards:

	xfrm_dev_state_delete(xc);
	xc->km.state = XFRM_STATE_DEAD;

A failover between these two steps would delete the SA again.
bond_ipsec_add_sa_all() also sets real_dev after it has deleted a dead SA from
the new slave, so a late unlocked bond_ipsec_del_sa() could repeat that
delete.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225031758.2043429-1-sashal%40kernel.org
