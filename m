Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951431;
	b=hxoRSlndRqkjvG0HmsbAqzcOLTVJZQnzvS2z64jaqFYVbc34v2/PBadggvWU+Ub8k4wL
	 XANbl24ayxcKZZP0lHb6sH+LeE61tD3Y6OaY9IrKa9KAzVAOCoZLOdY7axDsZsM6un/Bt
	 Us9sz21LHnDAlm8e8Vq9cQOHtMyzbxxk2WFGjSrSjlCAGPScGtT6Ej5HYG2D8uVqoTd+J
	 g5e8LQckeiYbf4SEy0VYRJb3/1GLcn1GgYN6T+I2kJGmr6Qw2VgLRMZPxAuK31WqksA44
	 YxBBW5VcW5AR1jClm26JiQ75JAo86m55TSFsXlwMuHlWWy2oLTcQ4ss1kRK5xrLhUhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951431;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wsGa6xCVDbfkyJg8Qe9F6K6iCFt4cxUWgvECDQnBoiY=;
	b=qFS9QqdAP+XasHvok5WFjyRAHwQ+unWUNRy4mgzaKe5mggkCDjdteurc99GUE3Vlgu7z
	 Do65mrW0izwIKAsIaCJCQE3LPBc/aQ9aukQhfrVkhykD7l++o0migKt1R7E+rqynA5awG
	 lGAhLjNZCiLRPlxDbtecOdu7SvjLyZidxxayT8ykACjWkFUSlKFh62Qx8OirwoIr6dM+T
	 U3iWNmiEXmvuHEYTH/nTyOuHESMOy19wRT1Q/gLfMAyNXoezguQALQcOYE7TNn+Qr6/aH
	 X2/ppSxc+TN1EkjdoJ51yu3YKyu5PqcGJxKq/QHw5MemZmf66faRi2tzathbPUlNgvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKrGxTK2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22175606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKrGxTK2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7631F0092B;
	Fri, 11 Dec 2026 01:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951431;
	bh=wsGa6xCVDbfkyJg8Qe9F6K6iCFt4cxUWgvECDQnBoiY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SKrGxTK2VI/ipZPeD2eNpFcBXrU8uVSRogE/bTFrUgUEvX5gAyhZN4xXFYFAsOYAJ
	 azAhuRHivkF/duGZ6Spg7BHAvbKPbDQcxgct+S2phXOoi6E0qY6K8KnUDQKD9N2eRs
	 DEH34aPLzCQTR0aXwps2caMGOTLevCU/fuKAwmDMn3cL+pHtpKpuUt5IDZxOUzj8uZ
	 tTaRjBvtfAMdCHNDbWh+f2f0xcsjOcX8rZTSgtYPUr9aBzQT7CtFhIDi3UlyZBvfY0
	 gXsFCnXmYxiJQXke+2X7l36KrqkXGv6sLiv9s4L/rbPohlOG0THOEmMKVdYzAr/Zgt
	 i5tngollzPD9w==
Subject: Re: [PATCH net-next v6 06/10] bnxt_en: Reinit IRQ when configuring
 LRO/GRO/HDS
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Fri, 11 Dec 2026 01:10:30 +0000
Message-ID: <179695143005.3148.13505034322095718619@kernel.org>
In-Reply-To: <20261210003552.3501459-7-michael.chan@broadcom.com>
References: <20261210003552.3501459-7-michael.chan@broadcom.com>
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] bnxt_en: disabling AGG rings leaves irq_re_init false,
  corrupting IRQ maps

Pre-existing issues:
- [High] In `__bnxt_open_nic()`
  (drivers/net/ethernet/broadcom/bnxt/bnxt.c), if an open with…

--

bnxt_en: Reinit IRQ when configuring LRO/GRO/HDS

When new RX aggregation rings may be needed, this patch sets irq_re_init
to true in bnxt_set_features() and bnxt_set_ringparam(). The FW may grant
fewer agg rings, which can reduce the number of channels and change the
IRQ/NAPI count. Without this change, unused NAPIs and IRQs may not be
unregistered before the bnapi memory block is freed.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c b/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c
> index ef4bea4a0f8cc..0739cd80a9660 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c

[ ... ]

> @@ -876,8 +877,13 @@ static int bnxt_set_ringparam(struct net_device *dev,
>  		return -EINVAL;
>  	}
>  
> +	if (hds_config_mod &&
> +	    tcp_data_split == ETHTOOL_TCP_DATA_SPLIT_ENABLED &&
> +	    !(bp->flags & BNXT_FLAG_AGG_RINGS))
> +		irq_re_init = true;
> +
>  	if (netif_running(dev))
> -		bnxt_close_nic(bp, false, false);
> +		bnxt_close_nic(bp, irq_re_init, false);
>  
>  	if (hds_config_mod) {
>  		if (tcp_data_split == ETHTOOL_TCP_DATA_SPLIT_ENABLED)

[Severity: High]
This only covers BNXT_FLAG_AGG_RINGS going from clear to set. What
happens in the other direction?

Turning off LRO/GRO with JUMBO and HDS already off leaves irq_re_init
false. So does setting tcp-data-split back to unknown in
bnxt_set_ringparam() when no other agg ring flag is set. In both
cases bnxt_close_nic(bp, false, false) keeps the IRQs requested with
dev_id = bp->bnapi[i] and keeps the NAPIs registered.

On the way back up, bnxt_open_nic(bp, false, false) calls
bnxt_reserve_rings(bp, false). hwr.rx is halved once agg rings go
away, so bnxt_need_reserve_rings() returns true. __bnxt_reserve_rings()
then runs, but the irq_tbl resize is skipped.

On BNXT_NEW_RM devices with no RoCE ULP registered,
__bnxt_reserve_rings() recomputes ulp_msix from bnxt_get_avail_msix()
and writes it back:

	resv_msix = hw_resc->resv_irqs - bp->cp_nr_rings;
	ulp_msix = min_t(int, resv_msix, ulp_msix);
	bnxt_set_ulp_msix_num(bp, ulp_msix);

Suppose enabling LRO/GRO/HDS earlier shrank bp->cp_nr_rings, which
is the case this patch is fixing. Then the ULP vector count can grow
here on the disable path. It can also move whenever the FW returns a
different resv_irqs.

Next, bnxt_alloc_mem(bp, false) calls bnxt_alloc_cp_rings(). That
rewrites ring->map_idx = ulp_msix + i with the new offset, but the
IRQs requested at the old offset stay in place.

Doesn't bnxt_hwrm_ring_alloc() then bind completion rings to vectors
that were never requested, or to vectors whose handler has a
different bnapi as dev_id? Without dynamic MSI-X, could the new
offset plus bp->cp_nr_rings also index past the end of bp->irq_tbl?

On the next close, bnxt_free_irq() walks the shifted indices from
bnxt_cp_num_to_irq_num(). For slots that overlap, free_irq() gets the
wrong dev_id, and the original lower slots are skipped. Then
bnxt_free_mem(bp, true) frees bp->bnapi while those handlers are
still registered.

There is a separate issue at this commit. If the FW grants fewer
rings, __bnxt_reserve_rings() can still shrink the tx/rx/cp rings on
the disable path with irq_re_init false. That is the same leak this
patch closes for the enable path.

The later "bnxt_en: Fix ring accounting/validation when rings are
constrained by FW" patch turns that case into -ENOSPC when bp->bnapi
is set. That still takes the interface down, though, and it does not
stop the ULP MSI-X offset from moving.

Should irq_re_init be set whenever the agg ring state changes in
either direction, in both bnxt_set_features() and
bnxt_set_ringparam()? Or should __bnxt_reserve_rings() leave the ULP
MSI-X count alone when it is called with irq_re_init false?

[ ... ]

> @@ -891,7 +897,7 @@ static int bnxt_set_ringparam(struct net_device *dev,
>  	bnxt_set_ring_params(bp);
>  
>  	if (netif_running(dev)) {
> -		rc = bnxt_open_nic(bp, false, false);
> +		rc = bnxt_open_nic(bp, irq_re_init, false);

[Severity: High]
This isn't a bug introduced by this patch, but there seems to be another
way to leave NAPIs and IRQs registered against freed bnapi memory when
irq_re_init is false.

One example is a ring size change here that does not newly enable HDS. In
that case __bnxt_close_nic() skips bnxt_free_irq() and bnxt_del_napi(),
and bnxt_free_mem(bp, false) keeps bp->bnapi. The NAPIs stay on
dev->napi_list and the IRQs stay requested with dev_id = bp->bnapi[i].

If bnxt_alloc_mem(bp, false) then fails in __bnxt_open_nic() (for example
with ENOMEM from a ring or page_pool allocation), its error label frees
bnapi no matter what irq_re_init is:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_alloc_mem() {
    ...
alloc_mem_err:
	bnxt_free_mem(bp, true);
	return rc;
}

That call does kfree(bp->bnapi) and sets bp->bnapi = NULL.
__bnxt_open_nic() then jumps to open_err_free_mem, which skips
bnxt_del_napi():

open_err_irq:
	bnxt_del_napi(bp);

open_err_free_mem:
	bnxt_free_skbs(bp);
	bnxt_free_irq(bp);
	bnxt_free_mem(bp, true);
	return rc;

bnxt_free_irq() also returns early here:

	if (!bp->irq_tbl || !bp->bnapi)
		return;

The cleanup that follows can't fix this either:

bnxt_open_nic()->netif_close()->bnxt_close()->bnxt_close_nic(bp, true, true)

There, bnxt_del_napi() and bnxt_free_irq() bail out too, because
bp->bnapi is NULL.

Does this leave dev->napi_list pointing at napi_structs in freed memory,
with the MSI-X vectors still requested using a dangling dev_id and
irq->requested still set?

If so, a later bnxt_open()->bnxt_init_napi()->netif_napi_add_config_locked()
would add entries to a list whose tail is freed memory.
free_netdev() would also call netif_napi_del() on freed memory, and
bnxt_request_irq() would hit vectors that are still requested.

Several callers still pass irq_re_init == false after this patch:

- the re_init path in bnxt_set_features() when no agg rings are newly
  added, such as a TPA toggle on P5+ or a VLAN strip change
- the bnxt_open_nic(bp, false, false) call in the MAC address change path
- the RSS/RXFH paths in bnxt_ethtool.c
- the calls in bnxt_dcb.c and bnxt_vfr.c

A separate trigger, where bp->cp_nr_rings is updated before the
bnxt_rings_ok() -ENOMEM check in __bnxt_reserve_rings(), seems to be
fixed by the later patch "bnxt_en: Fix ring accounting/validation when
rings are constrained by FW". The bnxt_alloc_mem() and open_err_free_mem
error path is still unchanged at the end of the series.

Would it make sense for open_err_free_mem to call bnxt_free_irq() and
bnxt_del_napi() before bnapi is freed?

Another option would be for bnxt_alloc_mem() to pass irq_re_init to
bnxt_free_mem() on its error path.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210003552.3501459-1-michael.chan%40broadcom.com
