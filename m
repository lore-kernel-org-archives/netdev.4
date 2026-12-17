Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518043;
	b=4EJUHaj5KyDSswH4vbe+S4UJ79LGXg/sewTzvCazQoXV6t8TpqFBdzCxIAi4xFqYUIO4
	 WPW5dN25paBjVgMgmqRfOnF6/KvWZfIONd3bTYA2o14LuQbl5s2I/clOqE5XijW3TpGu+
	 ymFCPTJ5xaQtRBFQAyF/Bnw0bVtJeaWuV5QvS071n+id5oQlyeTFeA2Z6QQ0I+UEMXt1G
	 1hfhZ+5Y60zAn8BNcd8rZYgvqeIdKSx+c67voDKnbCL0QD9/dkGo75YAYC5rdV+71L7Nz
	 S37jaXTDuHqS5WEq/W6Bijc8JQAAg+b9rRAoC6irbCJaKYci5GdmqTcD0cVDnEXOkfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518043;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bhGiMLfNvqlzLnhgR3ghX9JQGVY/JkNki0Rz+B4y1/0=;
	b=5Fne9clStSiW2mwl7BP/Lg+Lwqt0cdK2uTADwGJFbDKwS3CHBilztybQOTgVWigZHnFP
	 dfNh9OLtOQKxsdbeMTpoJ7jaWXTxWseKY9L9jKgStm+K82YUIY0FpxD0L+3s15/C2qnyC
	 30bdVeRnG6AKE+8x5PIFOz2vze8TOaHEImGQr44y+aL6bM3x3SZF9IRafQCGbNuLmdqLP
	 aqlY+hcS4hZ/Aa5f9f4X+JiNWPEohJipuQdnIcqCQx0wPqSghuCCJZJyiGGAuL4ANeElZ
	 xiLK/PHGk9W8SPkGcHRT2HnjvZ/LIOOm5/TwQez6SSSlftwGbCpSSgLMhr3Qkdhlqbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3w1X10x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E616606A331
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3w1X10x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2C3F1F01564;
	Thu, 17 Dec 2026 14:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518043;
	bh=bhGiMLfNvqlzLnhgR3ghX9JQGVY/JkNki0Rz+B4y1/0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F3w1X10xfvD+y8pOHjYCEP0kxX9P5PUvfCZlSinyUBjc7OYclgTSVejR8BEmHo8nS
	 A4FKZmj9RqpaWF1q7z094wlNymaqY3Kx1eJw3+x7RspVe8lIpNNQ1cgbWPNUtiKC6p
	 5Ly2wu1vwctff4cqsgMhoncHeg5lH6Zr7M7h+JEHI0bSpjWcZVO3dUxUk8+4v5oPRD
	 FHNktiM1iaEqZxyrnfFm5esfpaz9BuK0PYrKZXhgoep/FcqB27KWvsAA9papyqbT12
	 jkxVJrrpUIgB0sy8/pvgN8c6/j/+bZPVWV7LROZXrZGDCMopEKJ4UQ0ACPhEmbeEQz
	 NzREE9xLubl+A==
Subject: Re: [PATCH net-next v7 11/13] bnxt_en: Restore the TC configuration
 if the reopen fails
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Thu, 17 Dec 2026 14:34:02 +0000
Message-ID: <179751804235.3147.13537895586574493276@kernel.org>
In-Reply-To: <20261214113203.3711275-12-michael.chan@broadcom.com>
References: <20261214113203.3711275-12-michael.chan@broadcom.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On the mqprio offload path, the new restore in
  bnxt_setup_mq_tc() is overwritten by the qdisc core whenever TCs were…
- [Low] Baseline decision: discarded, because a later patch in the series
  resolves it.

--

bnxt_en: Restore the TC configuration if the reopen fails

This commit makes bnxt_setup_mq_tc() save bp->num_tc and the TX/RX ring
counts before a TC change. If bnxt_open_nic() fails, it restores them
along with dev->num_tc. A TC delete is not unwound.

Link: https://lore.kernel.org/netdev/179695143236.3148.5121018045055101245@kernel.org/

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index f8b8a2b1a9590..6ac679fb5a928 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -15974,10 +15982,23 @@ int bnxt_setup_mq_tc(struct net_device *dev, u8 tc)
>  	bp->tx_nr_rings += bp->tx_nr_rings_xdp;
>  	bnxt_set_cp_rings(bp, sh);
>  
> -	if (netif_running(bp->dev))
> -		return bnxt_open_nic(bp, true, false);
> -
> -	return 0;
> +	if (netif_running(bp->dev)) {
> +		rc = bnxt_open_nic(bp, true, false);
> +		/* a TC delete cannot be undone, only an add or a change */
> +		if (rc && tc) {
> +			bp->num_tc = old_tc;
> +			bp->tx_nr_rings = old_tx;
> +			bp->tx_nr_rings_per_tc = old_tx_per_tc;
> +			bp->tx_nr_rings_xdp = old_tx_xdp;
> +			bp->rx_nr_rings = old_rx;
> +			bnxt_set_cp_rings(bp, sh);
> +			if (old_tc)
> +				netdev_set_num_tc(dev, old_tc);
> +			else
> +				netdev_reset_tc(dev);
> +		}

[Severity: High]
If TCs were already configured before this call, can the mqprio core
undo this restore?

Say bp->num_tc == dev->num_tc == X, for example after
bnxt_dcbnl_ieee_setets(). Then "tc qdisc add dev ethN root mqprio hw 1
num_tc Y" is run with Y != X, and the reopen fails:

mqprio_init()
  mqprio_enable_offload()
    bnxt_setup_tc()
      bnxt_setup_mq_tc(dev, Y)
        bnxt_open_nic() fails
        bp->num_tc = X;
        netdev_set_num_tc(dev, X);
        return rc;

mqprio_enable_offload() returns the error before it sets hw_offload:

net/sched/sch_mqprio.c:mqprio_enable_offload() {
    ...
	if (err)
		return err;

	priv->hw_offload = mqprio.qopt.hw;
    ...
}

qdisc_create() still calls ->destroy() after ->init() fails. With
hw_offload == 0, mqprio_destroy() takes the else branch:

	if (priv->hw_offload && dev->netdev_ops->ndo_setup_tc)
		mqprio_disable_offload(sch);
	else
		netdev_set_num_tc(dev, 0);

The driver is not told about this. The result would be bp->num_tc = X,
with rings sized for X TCs, and dev->num_tc = 0.

On the next open, bnxt_setup_msix() loops over bp->num_tc:

	tcs = bp->num_tc;
	if (tcs) {
		...
		for (i = 0; i < tcs; i++) {
			...
			netdev_set_tc_queue(dev, i, count, off);
		}
	}

Each netdev_set_tc_queue() call would return -EINVAL because
tc >= dev->num_tc, and the return value is ignored. Would
priority-to-TC steering be silently lost here?

At this commit, the "tx ring reservation failure" branch in
bnxt_reserve_rings() used to leave both counts at 0. With this restore,
that path seems to end at X/0 instead.

bnxt_setup_mq_tc() and mqprio_destroy() are not changed later in the
series. So other bnxt_open_nic() failures could also reach the
mismatch: the ring shrinkage -ENOSPC in __bnxt_reserve_rings(), or a
failure in bnxt_alloc_mem() or IRQ setup.

Should the restore handle mqprio_destroy() resetting dev->num_tc on
this path?

[Severity: Low]
At this commit, can bnxt_reserve_rings() wipe the TC mappings before
this restore runs? Its shortage branch does:

	netdev_err(bp->dev, "tx ring reservation failure\n");
	netdev_reset_tc(bp->dev);
	bp->num_tc = 0;

netdev_reset_tc() clears tc_to_txq[] and prio_tc_map[]. The restore
above only calls netdev_set_num_tc(dev, old_tc). That leaves
dev->num_tc nonzero while tc_to_txq[] stays zeroed, until the next open
reprograms it in bnxt_setup_msix().

The comment "a TC delete cannot be undone, only an add or a change"
also doesn't quite hold in this case.

A later patch in the series, "bnxt_en: Fix ring accounting/validation
when rings are constrained by FW", removes the whole TC reset block
from bnxt_reserve_rings(). This looks limited to the intermediate state
at this commit.

> +	}
> +	return rc;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214113203.3711275-1-michael.chan%40broadcom.com
