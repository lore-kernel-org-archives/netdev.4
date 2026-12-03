Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297279;
	b=ab0qm886TQpIPVyUuOTH+JL6kVTHNcrPhicF3hUkLuXQBDglffizA3Fh4J4Q4gPmnDbv
	 8E5IxDmIBj1Mq3+35MrfBoLE9WXDnDpG6Gba9fkmUZoBhtqo2u7UR+fhSnQt8Rz+9ASdI
	 85VkGl9qdyFg99ARiRy9eRc0MKXF3yzprvdL9Et9o+3DxU8MQkHXlOm0amnwxe+S1SJWD
	 2bL5Vq9CYCnLe2QhNeReMZFRdO/CLxbMkbY/EDQ7s7utPukwsGX9sJh2X+CDfza3LOUt6
	 TGVfovy+/9uUe0kMAN+8/GH5zozj10q1qD+HXpDR5HPWYpj7RYDgooAFKYagFwhq57A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297279;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VGRI8cLS5qL4ozHSoFHaYF1WmOa3DHLHwJK6sSBAv2o=;
	b=XxQ9sXqzIPaWegwH+zqugKAp+xa1bRZUdq+VVVP5+NZTh7jwpqvTg+3SuPU7TzaAsrsq
	 LYMRAbk/Qd8dBtPCmkwEZKj0Wnex6SBskDncxs7xakgIAWvgCyPyWveE07wxvxg3vAbIK
	 6ooS93WOdOMD0SobgyUkbjJEhBcLEyb4qQBoHPmDWDMXSBGWYSx1XVCvvvVwMZkEhbymG
	 ECr5pM30AZzJeHi2Q6b4xarhXZKgcHihDRu4HpQd97XkcF36P48jVVadMh7UfEPdklIVd
	 VI0tlq6eIpszK0HYBnu6BHtyVPeViEnE9BILHOrXAdvOObjZiIZCeygC6GKC5/P2R/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLwr+8H+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CAC606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 11:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLwr+8H+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C8B91F00896;
	Thu,  3 Dec 2026 11:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297279;
	bh=VGRI8cLS5qL4ozHSoFHaYF1WmOa3DHLHwJK6sSBAv2o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QLwr+8H+mQ5KDc8qiOXKiF7tyMWnK132qULUHSFCZPfbt0KkRKIyCdA0PFq0W/bSh
	 cNI2SvOFvSkW2CSf4qLGGJ1NKCGelZabHj3j5JeGXW7BytnnmnaN8frS3dsZwGjEPD
	 I2z89CFJWDmLsT525qgWdvk6WheZeH7uhwM4HA62pcgTyKqwRhaIZ6JuLkFR3k46B1
	 fgC8FeTl04VHzV1WiSU05nOmpfIc2YPStSkMA3LYKYuyQ0QVGLoRaqVSuAfqyRHasU
	 YRHaoBzuB8qx/DxA00xxhnfJRLW+FdyJb5Ij79NxDEGqLKBhoGJ/mb7xXK/j2bizuV
	 vBp0H5YlqgdJA==
Subject: Re: [PATCH net v4] bonding: unbind 802.3ad slaves on enslave failure
From: netdev-bot+sashiko@kernel.org
To: ljp1205831794@gmail.com
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sfeldma@cumulusnetworks.com, netdev@vger.kernel.org, jiapenglin@tencent.com,
 corvus@tencent.com
Date: Thu, 03 Dec 2026 11:27:58 +0000
Message-ID: <179629727814.3146.14253341822069253147@kernel.org>
In-Reply-To: <20261202111120.99494-1-ljp1205831794@gmail.com>
References: <20261202111120.99494-1-ljp1205831794@gmail.com>
X-sashiko-severity: Critical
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

Critical: 1 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] The patch moves bond_3ad_initialize() and
  bond_3ad_bind_slave() in bond_enslave()…
- [Medium] bonding: slave_arr_work armed on DOWN bond device in
  bond_enslave() rollback

--

bonding: unbind 802.3ad slaves on enslave failure

This commit moves bond_3ad_initialize() and bond_3ad_bind_slave() in
bond_enslave(). They now run only after bond_master_upper_dev_link()
succeeds. On later failures the error unwind now unbinds the 802.3ad
port, updates the carrier and rebuilds the slave array, which is meant
to fix a use-after-free in ad_agg_selection_logic().

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 042d7c75548fa..950c04af762a4 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c

[ ... ]

> @@ -2185,19 +2186,6 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  		 * aggregator
>  		 */
>  		bond_set_slave_inactive_flags(new_slave, BOND_SLAVE_NOTIFY_NOW);
> -		/* if this is the first slave */
> -		if (!prev_slave) {
> -			SLAVE_AD_INFO(new_slave)->id = 1;
> -			/* Initialize AD with the number of times that the AD timer is called in 1 second
> -			 * can be called only after the mac address of the bond is set
> -			 */
> -			bond_3ad_initialize(bond);
> -		} else {
> -			SLAVE_AD_INFO(new_slave)->id =
> -				SLAVE_AD_INFO(prev_slave)->id + 1;
> -		}
> -
> -		bond_3ad_bind_slave(new_slave);
>  		break;
>  	case BOND_MODE_TLB:
>  	case BOND_MODE_ALB:
> @@ -2246,13 +2234,30 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  		slave_dbg(bond_dev, slave_dev, "Error %d calling bond_master_upper_dev_link\n", res);
>  		goto err_unregister;
>  	}
> +	upper_linked = true;
>  
>  	bond_lower_state_changed(new_slave);
>  
> +	if (BOND_MODE(bond) == BOND_MODE_8023AD) {
> +		if (!prev_slave) {
> +			SLAVE_AD_INFO(new_slave)->id = 1;
> +			/* Initialize AD with the number of times that the AD
> +			 * timer is called in 1 second; can be called only after
> +			 * the mac address of the bond is set
> +			 */
> +			bond_3ad_initialize(bond);
> +		} else {
> +			SLAVE_AD_INFO(new_slave)->id =
> +				SLAVE_AD_INFO(prev_slave)->id + 1;
> +		}
> +
> +		bond_3ad_bind_slave(new_slave);
> +	}

[Severity: Critical]
With this change, the bind now runs after two earlier steps.
netdev_rx_handler_register() has already made bond_handle_frame() live,
and bond_master_upper_dev_link() has already put the slave on
bond->dev->adj_list.lower.

Can the 802.3ad worker or the LACPDU RX path now see a half-built port
during a normal, successful enslave?

bond_3ad_bind_slave() runs without bond->mode_lock. It sets port->slave
before it sets up the aggregator:

drivers/net/bonding/bond_3ad.c:bond_3ad_bind_slave() {
    ...
		port->slave = slave;
    ...
		ad_initialize_agg(aggregator);
    ...
		aggregator->slave = slave;
    ...
}

The only per-port readiness check in bond_3ad_state_machine_handler()
is:

		port = &(SLAVE_AD_INFO(slave)->port);
		if (!port->slave) {
			net_warn_ratelimited("%s: Warning: Found an uninitialized port\n",
					    bond->dev->name);
			goto re_arm;
		}

Take the case of enslaving the first slave into an 802.3ad bond that is
already up. ad_work has been queued since bond_open(). Suppose the
worker runs after port->slave is stored but before aggregator->slave is
set. Could it take this path?

bond_3ad_state_machine_handler()
  ad_rx_machine(NULL, port)     /* AD_PORT_BEGIN -> INITIALIZE */
  ad_port_selection_logic()     /* picks the new slave's zeroed aggregator */
    ad_agg_selection_logic(__get_first_agg(port), ...)
      struct bonding *bond = agg->slave->bond;  /* agg->slave is NULL */

This oops would happen while the worker holds
spin_lock_bh(&bond->mode_lock). Anything that takes mode_lock afterwards
would spin forever: LACPDU RX, bond_update_slave_arr() and unbind.
bond_3ad_set_carrier()->__get_active_agg() also does
aggregator->slave->bond.

Non-first slaves look exposed too. If every existing aggregator is in
use, the worker could link the new port into the new slave's aggregator
and mark it SELECTED. The later ad_initialize_agg() in the bind would
then clear lag_ports and num_of_ports. Wouldn't port->aggregator then
point at an aggregator that does not list the port, with no further
selection for that port?

There is also the window between the upper link and the bind, which
covers the NETDEV_CHANGEUPPER and NETDEV_CHANGELOWERSTATE notifier
chains. In that window every worker tick hits "Found an uninitialized
port" or "bond's first port is uninitialized" and jumps to re_arm. That
skips the state machines for every port in the bond.

During the same window, LACPDUs that reach the new slave through
bond_3ad_rx_indication() are dropped with "port of slave ... is
uninitialized".

Before this patch the bind finished before the slave was listed and
before the RX handler was registered, so these readers only ever saw a
fully initialized port. The commit message only looks at the
"unlisted-but-bound" interval.

Could the bind stay ahead of publication, with the upper-link failure
unwind handled another way? Alternatively, bond_3ad_initialize() and
bond_3ad_bind_slave() could run under bond->mode_lock with port->slave
set last. The readers would then skip an unbound port rather than abort
the whole tick.

> +
>  	res = bond_sysfs_slave_add(new_slave);
>  	if (res) {
>  		slave_dbg(bond_dev, slave_dev, "Error %d calling bond_sysfs_slave_add\n", res);
> -		goto err_upper_unlink;
> +		goto err_unregister;
>  	}

[ ... ]

> @@ -2357,11 +2362,18 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  err_sysfs_del:
>  	bond_sysfs_slave_del(new_slave);
>  
> -err_upper_unlink:
> -	bond_upper_dev_unlink(bond, new_slave);
> -
>  err_unregister:
>  	netdev_rx_handler_unregister(slave_dev);
> +	if (upper_linked) {
> +		if (BOND_MODE(bond) == BOND_MODE_8023AD)
> +			bond_3ad_unbind_slave(new_slave);
> +		bond_upper_dev_unlink(bond, new_slave);
> +		if (BOND_MODE(bond) == BOND_MODE_8023AD) {
> +			bond_set_carrier(bond);
> +			if (bond_update_slave_arr(bond, new_slave))
> +				bond_slave_arr_work_rearm(bond, 0);
> +		}
> +	}
>  
>  err_detach:
>  	vlan_vids_del_by_dev(slave_dev, bond_dev);
>

[Severity: Medium]
If bond_update_slave_arr() fails here, for example because
kzalloc_flex() returns NULL, this queues bond->slave_arr_work on
bond->wq. Nothing checks whether bond_dev is up at that point.

Is that safe when the failing enslave targets an 802.3ad bond that is
down? As far as I can see, the only place that cancels slave_arr_work
is bond_work_cancel_all(), and that is only called from bond_close().
If the bond is never opened and is later deleted, bond_close() never
runs, so nothing cancels the work.

bond_slave_arr_handler() also re-arms itself with a 1 jiffy delay when
rtnl_trylock() fails or when bond_update_slave_arr() fails again:

	if (!rtnl_trylock())
		goto err;
	...
err:
	bond_slave_arr_work_rearm(bond, 1);

RTNL can easily be held when the work first runs. The failing
bond_enslave() or a following unregister_netdevice() may still hold
it. If the item is sitting as a pending timer when bond_destructor()
calls destroy_workqueue(), the drain does not wait for it. That would
let free_netdev() free struct bonding while slave_arr_work.timer is
still armed, and delayed_work_timer_fn() would then use freed memory.

The handler could instead run after bond_uninit() has called
bond_set_slave_arr(bond, NULL, NULL). In that case it would install
new usable_slaves and all_slaves arrays that are never freed.

Is the re-arm needed here at all? On failure with a non-NULL
skipslave, bond_update_slave_arr() already calls bond_skip_slave() on
both existing arrays. That removes new_slave from them before
kobject_put() frees it. __bond_release_one() calls
bond_update_slave_arr(bond, slave) without re-arming the work.

Could the rollback do the same? Or should it re-arm only when
netif_running(bond_dev) is true?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202111120.99494-1-ljp1205831794%40gmail.com
