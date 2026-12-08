Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697250;
	b=MgAc+cADzpsriG3tE6vCyHlhfVhEEelzlMylLQZl9Jh++tmaCN1O3NyBSTSA9NO7i/64
	 bX187CUgi2alvRUHuLB49kcByfYPD95CYHHYYOox5oBJUdTouBMNDCeCAGU57ArboB6/R
	 tOJM2LFSxUUrGXw2zN+qxzwbP+ce2/zRBHi2pZ8w71gZ/Oq126h+mwgLJNGVfCEgFLesp
	 TzVxcq3hKD3xsNrmT1vz6T0XOjsFrfCsxIjypxo5jJNGFhW9+ILGuopyRShoBc9nVZqSu
	 9HIbOTgXCSzaht66Wfu8ucfDAYJnpH1/3D0fAkK4QR+y5H9YdIpx5mhPgRtYqQuPfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697250;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rvuYvZMiT3FOhwkjq13Xp0KFD3Kd8LZW9kWTaF1ZgrY=;
	b=ErE04TVCt19/5OukWucS1FT00zoaVGFBBZcjdNrSTP3ji+cE/eIiwmPH6SYnvh8mvzmc
	 HtfTSQEYNaV6fRu8OdfTCviUBVkHQWiO8hgS7B3voI9CTsMiPtXnpuUsDwibNr7OmWzLI
	 Dcv3BNWJkH09EZDU7Iy6uGJAEgIdBSuNhTnDUvTALjFEKvAZEFAcLMK9HM8DB/34o8pAu
	 86+pH3MzwwFFhycTe9bxCoVydNFGauA2Tj7PyRgovlRTu+0mzIHohV0oFG+QakKvTzMWB
	 L+CHCxhtwdkT+kAouGDnLLjDDNf+ji6FFbXOdYCdFrMHwHrK0rLhu2tgCa7cMEDUEXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3yadtrD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4CA606A692
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3yadtrD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F15941F0092B;
	Tue,  8 Dec 2026 02:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697249;
	bh=rvuYvZMiT3FOhwkjq13Xp0KFD3Kd8LZW9kWTaF1ZgrY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=c3yadtrDniGCo3OmxOhd9g0ZsModVhzswHSWSa1YjIgqQHHlXwKv6zYVXCqB4AzyK
	 4+Bx3wQ1LP/EOUWGj+HKxXhNNXqjHTYip+7bw4e6cjM5pfF8otJnCY23x00Hub/Y75
	 Z2n2cGO0QLvmv36gtqpngiLTxXPp6mfLeLFO3nRbkxbjL5Q2UvUcIkXDzzVcOv8p49
	 fvGITVM+3SjR1jBEZ//LIPk1inbD/FJZMMoAMsB8egsyBO5zw2ZNjgv9ghM6TGaoyq
	 p8kpL0MwDMtsMXY2h9uEmMKI2VPOUy63hNI1QDWwtXa4hri0V7GQ+OiJFK2mok6WlP
	 AzfOcJIJeFtlQ==
Subject: Re: [PATCH net-next v6 6/7] net: dsa: destroy the bridge port before
 the leave on join rollback
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Tue, 08 Dec 2026 02:34:08 +0000
Message-ID: <179669724854.3148.4408853868458262559@kernel.org>
In-Reply-To: <20261207022358.37700-7-mmyangfl@gmail.com>
References: <20261207022358.37700-7-mmyangfl@gmail.com>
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

- [Low] The patch fixes a real hardware isolation bug, but the commit has
  no Fixes: tag and does not say what users see.

Pre-existing issues:
- [High] dsa_port_bridge_join() can oops through a NULL dereference (or a
  use-after-free) when switchdev_bridge_port_offload() fails partway…

--

net: dsa: destroy the bridge port before the leave on join rollback

This commit reorders the error rollback in dsa_port_bridge_join() so that
dsa_port_bridge_destroy() runs before DSA_NOTIFIER_BRIDGE_LEAVE is
broadcast. Drivers' port_bridge_leave() then see the port as unbridged, as
they already do on the normal leave path. The JOIN failure path now destroys
the bridge port directly and returns.

> The join rollback broadcasts DSA_NOTIFIER_BRIDGE_LEAVE before the bridge
> port is destroyed, so drivers' port_bridge_leave() see the port still
> bridged, while anywhere else (join / leave) promise the effective
> configuration is applied before that method is called.
>
> Mirror the normal leave path and destroy first.

[Severity: Low]
The code isn't wrong here, but should this have a Fixes: tag and a
description of what users see?

Before this change, the rollback broadcast DSA_NOTIFIER_BRIDGE_LEAVE while
dp->bridge was still set. Drivers that rebuild forwarding state from
dp->bridge inside port_bridge_leave() would keep the rolled-back port in
the bridge's forwarding domain.

For example, mv88e6xxx_port_bridge_leave() calls mv88e6xxx_bridge_map().
That function remaps every port where this check is true:

    if (dsa_port_offloads_bridge(dp, &bridge)) {

It also calls mv88e6xxx_port_vlan_map(), which uses dsa_port_bridge_same().
Both would count the leaving port as a bridge member. After a failed join,
the standalone port could still forward to and from the other bridge ports
in hardware.

A failed join is not hard to trigger. dsa_switch_ageing_time() returns
-ERANGE when the bridge ageing_time is outside ds->ageing_time_min/max, and
switchdev_bridge_port_offload() can also fail.

The LEAVE-before-destroy order in the rollback seems to come from:

Fixes: 5961d6a12c13 ("net: dsa: inherit the actual bridge port flags at join time")

947c8746e2c3 ("net: dsa: assign a bridge number even without TX
forwarding offload") kept the same order.

The other fixes in this series have Fixes: tags. Without one here, might
stable backporters miss this patch?

> diff --git a/net/dsa/port.c b/net/dsa/port.c
> index 54c9709840952..66dba29fade84 100644
> --- a/net/dsa/port.c
> +++ b/net/dsa/port.c

[ ... ]

> @@ -534,9 +536,11 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
>  					&dsa_user_switchdev_blocking_notifier);
>  	dsa_flush_workqueue();
>  out_rollback_unbridge:
> -	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
> -out_rollback:
> +	/* Align with dsa_port_bridge_leave(), so that drivers' implementations
> +	 * always see the port unbridged.
> +	 */
>  	dsa_port_bridge_destroy(dp, br);

[Severity: High]
This is a pre-existing issue, but can work items still queued on dsa_owq
dereference a NULL or freed dp->bridge after this rollback?

The code jumps straight to out_rollback_unbridge when
switchdev_bridge_port_offload() fails. That failure can happen partway
through FDB replay:

switchdev_bridge_port_offload()
  br_switchdev_port_offload()
    nbp_switchdev_sync_objs()
      br_switchdev_fdb_replay()
        dsa_user_fdb_event()
          dsa_schedule_work(&switchdev_work->work);

Each replayed entry allocates a work item with GFP_ATOMIC and queues it on
dsa_owq. If a later allocation fails, the replay returns -ENOMEM.
nbp_switchdev_sync_objs() passes that error up:

	err = br_switchdev_fdb_replay(br_dev, ctx, true, atomic_nb);
	if (err && err != -EOPNOTSUPP)
		return err;

br_switchdev_port_offload() then calls only nbp_switchdev_del(). It does
not cancel the works that are already queued.

Only out_rollback_unoffload calls dsa_flush_workqueue(). This path goes
straight to dsa_port_bridge_destroy(), which sets dp->bridge = NULL and may
kfree() the struct dsa_bridge.

The queued works run later, without rtnl:

dsa_user_switchdev_event_work()
  dsa_port_bridge_host_fdb_add() / dsa_port_fdb_add() / dsa_port_lag_fdb_add()
    .bridge = *dp->bridge,

Would that be a NULL pointer dereference, or a read of the freed
struct dsa_bridge?

The normal leave path through dsa_port_pre_bridge_leave() flushes before
the destroy, and so does out_rollback_unoffload. This patch moves
dsa_port_bridge_destroy() ahead of the LEAVE broadcast, so pending works now
have less time to finish while dp->bridge is still valid.

Could dsa_flush_workqueue() move below the out_rollback_unbridge label, so
that both rollback paths flush before dsa_port_bridge_destroy()?

> +	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
>  	return err;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207022358.37700-1-mmyangfl%40gmail.com
