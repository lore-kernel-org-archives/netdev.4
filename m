Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492790;
	b=IzEzlywETFOt/SNgvHjX0v/FlsmpIokQiHQrNnB1Sz40DTHKOgLqRKmiRr6BxTPJySJ3
	 fYwsNjRpEImhj5OdCvZPALKCYS+YhYus6JAF9EJPAcCqvlUiN6qC4Q7KNXg/sTKQgNPTp
	 hjFobvF/5GOHfAf6Tjpocl2RtSLJ3HPIG66QkTMbU7qRbQ8jFGa2n/CvIomPqzHKgmURU
	 PXGmn0rxpLPGa/HJibmDEP8MV7euggY3oCweRV8z5ZN3gswmYrPOKkSM/FDgKF4LUifKw
	 GQH1nKqZHxT6qH5nbqJNZHX8ukTC0fvnWYz3dXlNPdaGUaL8GdXIRRq3r8r/K5Fm0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492790;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=X0+YXLFeDyIiNYnkIDQx2Xx/+MB7mgyqGAoJLCGuIqA=;
	b=xEmpEJ1GLg1gfySXm2ds13giUOsVrkcqM6mHLSLxDP7KSsk9vloQc/n9yN6Q0uCHCvOl
	 atcr5PSMdsrPQkPnkINmmPC6MTJIo5uOmikKqomknZa6W+EONSSeJTAa66llHnDENewFr
	 s/qM3rwLYUJPkvDOhymuSsKG0MQyX2fWQEWMzbOGPc+jgVKTmkxwrlE54SBuByafaZPvZ
	 RlFarHBjfsbqksG1qCO9Bgbjx+ykR6yKrekkH821bCf5dHHtAPvemC4Gilchwe5TIuJcg
	 kKtDTKblMsTGvj9/rxtK2dzVEZ/+JD5sl74gjhZDpcLvpFN3VhZjCDV+C4hJD7hfMcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eM17YkRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA9B606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eM17YkRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6AE81F000DA;
	Mon, 28 Dec 2026 21:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492790;
	bh=X0+YXLFeDyIiNYnkIDQx2Xx/+MB7mgyqGAoJLCGuIqA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eM17YkRnU+ZcsZGRedqwR1Ncsx5tfmnV4DzOhlMcNZt8CiECL+pdzu8jIOweG466D
	 WebFGFENcE/3qTGJWZ4h+zF9yMymqtCtRwv9viwiR7gClwbYINFIanTefgTRQ9Ix9Y
	 nblttZ50EPHqpmf4L1lFIBO+c2e0z1ibwMunzuEw0kABVoo6UL55GAbhIaPldMn3yh
	 kePhUerh//OtmCq1v/7O/1gxpjnw4ZCG6lyXrO48ZxdNNHXpb20tg3jgZk4jQrnbJX
	 CThgEDE2nxHnHRZfmBK1uvjtV6YTbMtx6qiIb0IgheO6pUaS1CWkLg9p4q2WIP3SY9
	 sjAJh47YKi31A==
Subject:
 Re: [PATCH net 6/6] bonding: don't offload dead xfrm states to the new slave
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, razor@blackwall.org, leon@kernel.org, hangbin.liu@linux.dev,
 steffen.klassert@secunet.com, cratiu@nvidia.com, jianbol@nvidia.com,
 tariqt@nvidia.com, jarod@redhat.com, acassen@corp.free.fr, manbing3@gmail.com,
 pointerliu@126.com, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 21:19:48 +0000
Message-ID: <179849278852.2435140.11462361937017348937@kernel.org>
In-Reply-To: <20261225031758.2043429-6-sashal@kernel.org>
References: <20261225031758.2043429-6-sashal@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (1) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] bond_ipsec_add_sa_all() and bond_ipsec_unprogram() treat
  km.state == XFRM_STATE_DEAD, read under xs->lock, as proof of whether…
- [Low] The in-tree bonding IPsec selftest, bond_ipsec_offload.sh, does
  not exercise the behaviour added by this patch.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the last
  check in bond_ipsec_offload.sh, 'SA not removed from driver', cannot…
- [Low] This problem wasn't introduced by this patch, but the locking
  comments for the bonding IPsec offload state do not match the code.

--

bonding: don't offload dead xfrm states to the new slave

This patch makes bond_ipsec_add_sa_all() skip xfrm states that are already
dead when it moves offloaded SAs to a new active slave. It also holds a
reference on the remaining states while the driver uses them, so that their
keys cannot be freed during the add.

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index d8060c7f9e805..bf36da9df0beb 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c

[ ... ]

> @@ -605,9 +606,21 @@ static void bond_ipsec_add_sa_all(struct bonding *bond)
>  		if (ipsec->xs->xso.real_dev == real_dev)
>  			continue;
>  
> +		/* The keys of a dead state can be freed before
> +		 * bond_ipsec_free_sa() takes it off the list.  The reference
> +		 * keeps them for the driver.
> +		 */
> +		spin_lock_bh(&ipsec->xs->lock);
> +		dead = ipsec->xs->km.state == XFRM_STATE_DEAD ||
> +		       !refcount_inc_not_zero(&ipsec->xs->refcnt);
> +		spin_unlock_bh(&ipsec->xs->lock);

[Severity: High]
Can km.state, read under xs->lock, reliably tell whether xfrm has already
deleted this SA from the driver?

That holds for __xfrm_state_delete(), but some other xfrm paths delete an
SA that is already on bond->ipsec_list without holding that state's lock.

xfrm_add_sa() in net/xfrm/xfrm_user.c, when the add or update fails:

	x->km.state = XFRM_STATE_DEAD;
	xfrm_dev_state_delete(x);

xfrm_state_update() in net/xfrm/xfrm_state.c has the same sequence, holding
x1->lock but not x->lock.

xfrm_do_migrate_state() in net/xfrm/xfrm_user.c, at out_xc, uses the
opposite order:

	if (m.xuo)
		xfrm_dev_state_delete(xc);
	xc->km.state = XFRM_STATE_DEAD;

xfrm_state_migrate_install() in net/xfrm/xfrm_state.c does the same when
xfrm_state_add(xc) fails.

If a failover races with one of these, can the new slave keep a deleted SA?

xfrm_do_migrate_state()            failover
                                   bond_ipsec_unprogram()
                                     xso.real_dev = NULL
xfrm_dev_state_delete(xc)
  bond_ipsec_del_sa()
    real_dev is NULL, return
                                   bond_ipsec_add_sa_all()
                                     dead is false
                                     xdo_dev_state_add()
                                     state is still not dead, no delete
                                     xso.real_dev = real_dev
xc->km.state = XFRM_STATE_DEAD

Can the old slave also miss its delete callback?

xfrm_add_sa()                      failover
x->km.state = XFRM_STATE_DEAD
                                   bond_ipsec_unprogram()
                                     xso.real_dev = NULL
                                     state is dead, delete is skipped
                                     xdo_dev_state_free()
xfrm_dev_state_delete(x)
  bond_ipsec_del_sa()
    real_dev is NULL, return
                                   bond_ipsec_add_sa_all()
                                     dead is true, skip

A third ordering looks like it deletes twice. If xfrm_add_sa() sets the
state to dead during the add, the test after the add deletes the SA from the
new slave and publishes real_dev. The late bond_ipsec_del_sa() then deletes
it again.

In the first two cases bond_ipsec_free_sa() does not repair the missed
delete, since it only calls xdo_dev_state_free().

With mlx5, only mlx5e_xfrm_del_state() removes the entry from the xarray:

	old = xa_erase_bh(&ipsec->sadb, sa_entry->ipsec_obj_id);
	WARN_ON(old != sa_entry);

mlx5e_xfrm_free_state() does kfree(sa_entry) and leaves sadb alone. Could
mlx5e_ipsec_offload_handle_rx_skb() or mlx5e_ipsec_netevent_event() then use
the freed sa_entry?

For ixgbe, ixgbe_ipsec_del_sa() is the only teardown callback. A missed call
would leave the SA in the table, and a repeated one could clear a slot that
has been reused.

The new reference does close the reported read of freed keys in the driver's
add callback, and the unlocked callers predate this patch. However, the
commit message says:

  Skip dead SAs and hold a reference to the others while the driver uses
  them. The test after the add stays, since an SA can still be deleted
  during the add.

Neither the skip nor the later test seems to cover these callers.

The message of "bonding: serialize adding an SA with a failover" says that
closing the race with such deletes needs a change in net/xfrm. Would it work
to set XFRM_STATE_DEAD and call xfrm_dev_state_delete() under the state's
own lock in those callers?

This comes from reading the code and was not reproduced.

> +		if (dead)
> +			continue;
> +

[Severity: Low]
This isn't a bug, but could a selftest cover this new branch?

In tools/testing/selftests/drivers/net/bonding/bond_ipsec_offload.sh, the
failover has completed before any SA is deleted:

	ip -n "$ns" link set "$active_slave" down
	slowwait 5 active_slave_changed "$active_slave"
	test_offload

	# make sure offload get removed from driver
	ip -n "$ns" x s flush

Every SA that bond_ipsec_add_sa_all() sees there is live, so the test would
still pass without the new check and reference.

The commit message says the stress test needed a modified netdevsim because
its SA counter drifts, so an in-tree version would probably need that fixed
first.

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
the last check in bond_ipsec_offload.sh ever make the test fail?

The script ends with:

	[ "$line0" -ne 1 ] || [ "$line1" -ne 1 ]
	check_fail $? "bond_ipsec_offload SA not removed from driver"

	exit "$EXIT_STATUS"

In tools/testing/selftests/net/lib.sh, check_fail() only updates RET and
retmsg. RET is merged into EXIT_STATUS, and the message printed, in
log_test():

	EXIT_STATUS=$(ksft_exit_status_merge $EXIT_STATUS $RET)

No log_test call follows the check. If an SA is left in either netdevsim
port after the flush, the script prints nothing about it and exits with the
status of the earlier tests.

Would adding a log_test call after the check fix this?

>  		if (real_dev->xfrmdev_ops->xdo_dev_state_add(real_dev,
>  							     ipsec->xs, NULL)) {
>  			slave_warn(bond_dev, real_dev, "%s: failed to add SA\n", __func__);
> +			xfrm_state_put(ipsec->xs);
>  			continue;
>  		}
>  
> @@ -624,6 +637,7 @@ static void bond_ipsec_add_sa_all(struct bonding *bond)
>  								    ipsec->xs);
>  		WRITE_ONCE(ipsec->xs->xso.real_dev, real_dev);
>  		spin_unlock_bh(&ipsec->xs->lock);

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but could
the locking comments for real_dev and ipsec_lock be updated to match the
code?

The comment in struct xfrm_dev_offload in include/net/xfrm.h says:

	 * Protected by xfrm_state.lock AND bond.ipsec_lock in most cases,
	 * except in the .xdo_dev_state_del() flow, where only xfrm_state.lock
	 * is held.

The code in drivers/net/bonding/bond_main.c differs in several places:

- bond_ipsec_add_sa() and bond_ipsec_free_sa() write real_dev under
  ipsec_lock, without xs->lock.

- bond_ipsec_dev() reads real_dev under RCU with neither lock.

- bond_ipsec_del_sa() can be reached from xfrm_add_sa() and
  xfrm_state_migrate_install() without the state's lock.

The callback is also named xdo_dev_state_delete, not xdo_dev_state_del.

In struct bonding in include/net/bonding.h, ipsec_lock is described only as
"protecting ipsec_list". It also serializes the driver adds and frees, and
the updates of real_dev and old_dev.

> +		xfrm_state_put(ipsec->xs);
>  	}
>  out:
>  	mutex_unlock(&bond->ipsec_lock);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225031758.2043429-1-sashal%40kernel.org
