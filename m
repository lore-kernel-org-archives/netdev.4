Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981644;
	b=JiN/lizQugRWp6J4PI4xgYyocBzwnE6eLv7Abnvq5DFaWrqZXKwGLGmNu2EdYhHhuE3t
	 d+RazaA3MWnR4xRJYog44qMr/Eu4P+QlsmIiWmifx88cirfP1jkYZ5CYf1wXn+8fFZUQP
	 9BAgnMrH1k8NWzt3FPBG0MUPzQlRsvggwUyywVfHRsl48+WO6YuIe0XNUZdlIiZXqI+xd
	 owGVJ8aEtrmypnJq+Ms8GS6c0Q3W47na/c3DP28miACzUiRzCIwUhTbuujonjXYk3UJXh
	 K5xkj+MhNjeGKTB33gdZZEKnU9+Vzu2fbF9RpwpA89hCFss7xxGfZa45HUgzreY83+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981644;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lTFKK24eQTgLivCBlO3+0SfC1AqoZCnprGVx/Y3H9oo=;
	b=48coXzApHkoB9l4YaB7fjvTcQ7qrUeCI36kfUzkfDMErAds6lVwsU6TkTF6n8jXLoSks
	 XDRXrDHyCObHZF9ZMnzuHl430c7SzuKBapcRAsO67MlTMZIaUcQojsv31CV3gd6exU4oi
	 4y8lBUoY4P9euR0qQ7Fex1PNaJSiVIyzDY9+xkRiXLHAwXU4LpsHV9r2gMQ0XXhni18W1
	 XX0/qZsbMaOl/hS5mYinJE6wMxutbJJpzVvODkpPLl8Qrdvt8tcYnLrn/h1LKna1SsoXb
	 V+GPpap6qhedfj73oFFy5fv9kYaHg1PyQBrdXMg9ydsJiSDbH46kpTBRcHJzzjVnasA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuZX9Olj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C048606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuZX9Olj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728071F00A06;
	Fri, 11 Dec 2026 09:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981644;
	bh=lTFKK24eQTgLivCBlO3+0SfC1AqoZCnprGVx/Y3H9oo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VuZX9OljCM1Pv4ElG/BcQBOubc4OJ1YGlkJFbHYcn4G6wjsGCPB9UfCQRH2pdp4YM
	 7VoBchk3uLyhEH83iQptgXEHEBuFsuYXxdGIubTGU89LPvemKuyrB0/3rHGHu4H9F+
	 AOaqslaNURXHEj7sEpHUf71mYBc4MqjR81y5sJpt6RL/7KyPd2ZJ13tWPqimoXsW/w
	 6vuN81p2n/6GUwsZfDuDkdmq0HRDwconEndXjKAmTGuaQF2RDZn/rNKayVVCW4Cfw3
	 lgKcEgDR262k5ENBOjVh/89fbzWDDn8c+vM0xspogv6+mlTReie+DJucEYu2t07oK5
	 NN70cIT3Tt5LA==
Subject: Re: [PATCH net 1/3] bnxt_en: Take RTNL in bnxt_tph_update() before
 restarting queues
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 09:34:02 +0000
Message-ID: <179698164298.3148.4588643844461554029@kernel.org>
In-Reply-To: <20261207093307.1598229-2-pavan.chebbi@broadcom.com>
References: <20261207093307.1598229-2-pavan.chebbi@broadcom.com>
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

Critical: 0 · High: 1 (2) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Incomplete fix: the defect named by the Fixes: tags is still
  reachable.

Pre-existing issues:
- [High] At the target commit, the core's recovery after a failed
  ndo_queue_start(new_mem) dereferences NULL.
- [High] At the target commit, bnxt_tph_update() handles a failed
  netdev_rx_queue_restart() with only netdev_err() and `continue`…

--

bnxt_en: Take RTNL in bnxt_tph_update() before restarting queues

This patch makes bnxt_tph_update() take its locks with bnxt_rtnl_lock_sp()
instead of bnxt_lock_sp(), so RTNL is held when netdev_rx_queue_restart()
fails and bnxt_queue_start() calls netif_close(). The other callers of the
queue restart path are left as they are.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 9f8ceca047f7b..42a476540eeba 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -14662,7 +14662,7 @@ static void bnxt_tph_update(struct bnxt *bp)
>  	struct net_device *dev = bp->dev;
>  	int i;
>  
> -	bnxt_lock_sp(bp);
> +	bnxt_rtnl_lock_sp(bp);

[Severity: High]
Does this fully fix the problem the Fixes: tags point at? Callers that
hold only the instance lock can still reach the netif_close() in the
err_reset path of bnxt_queue_start():

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_queue_start() {
    ...
err_reset:
    ...
    netif_close(dev);
    return rc;
}

Before it calls ndo_queue_stop/ndo_queue_start,
netdev_rx_queue_reconfig() only checks netdev_assert_locked(dev). Several
paths get there without RTNL:

netdev_nl_bind_rx_doit()            /* netdev_get_by_index_lock() only */
  -> net_devmem_bind_dmabuf_to_queue()
    -> netif_mp_open_rxq()
      -> __netif_mp_open_rxq()
        -> netdev_rx_queue_reconfig()
          -> bnxt_queue_start()
            -> netif_close()

zcrx_register_netdev() in io_uring/zcrx.c also takes only
netdev_get_by_index_lock() before it calls netif_mp_open_rxq().

On the unbind and close side, net_devmem_unbind_dmabuf() and
io_close_queue() go through netif_mp_close_rxq() ->
__netif_mp_close_rxq() -> netdev_rx_queue_reconfig().

On these paths, a failed HWRM ring alloc in bnxt_queue_start() would run
netif_close() -> __dev_close_many() without RTNL. That function has
ASSERT_RTNL(), and the NETDEV_GOING_DOWN/NETDEV_DOWN notifiers and
rtmsg_ifinfo() would also run without RTNL.

These core callers already hold the instance lock, and the lock order is
RTNL before the instance lock, so they can't take RTNL themselves.

Could this be fixed inside bnxt_queue_start() instead? For example, it
could hand recovery to bnxt_sp_task() with bnxt_queue_sp_work(bp,
BNXT_RESET_TASK_SP_EVENT), as the MRU patch later in this series does in
bnxt_queue_stop(). That would replace the per-caller approach taken here.

The commit message says:

    Other callers of the queue restart path hold only the instance lock and
    are not changed here.

Could it also say that those callers can still reach netif_close()
without RTNL?

>  	if (!test_bit(BNXT_STATE_OPEN, &bp->state))
>  		goto unlock;
>  

[Severity: High]
This is a pre-existing issue, but even with RTNL held, the failure case
described in the commit message seems to end in an oops.

When bnxt_queue_start() takes the err_reset path, netif_close() goes
through bnxt_close() -> bnxt_close_nic(bp, true, true) ->
__bnxt_close_nic() -> bnxt_free_mem(bp, true), which does:

    kfree(bp->rx_ring);
    bp->rx_ring = NULL;

netdev_rx_queue_reconfig() then retries with the old memory and does not
check netif_running() again:

net/core/netdev_rx_queue.c:netdev_rx_queue_reconfig() {
    ...
err_start_queue:
    ...
    if (qops->ndo_queue_start(dev, qcfg_old, old_mem, rxq_idx)) {
    ...
}

bnxt_queue_start() begins with:

    rxr = &bp->rx_ring[idx];
    clone = qmem;

    rxr->rx_prod = clone->rx_prod;

Can this write through a NULL bp->rx_ring? Closing the device inside
ndo_queue_start also means the retry runs on a closed interface.

The later patch in this series, "bnxt_en: Unwind queue start when a VNIC
update fails", seems to fix this. It makes bnxt_queue_start() return
-ENETDOWN when !netif_running(dev), and it clears qmem before
netif_close(). After that change the core still hits its WARN in the
retry path, but there is no NULL dereference.

[Severity: High]
This is also a pre-existing issue. When netdev_rx_queue_restart() fails,
the loop in bnxt_tph_update() only logs the error and continues:

    err = netdev_rx_queue_restart(dev, irq->ring_nr);
    if (err) {
        netdev_err(dev, "RX queue restart failed: err=%d\n",
                   err);
        continue;
    }

If bnxt_queue_start() closed the device, bnxt_free_mem(bp, true) has set
bp->bnapi to NULL, but bp->rx_nr_rings is unchanged. Would the next
iteration then dereference NULL in bnxt_cp_num_to_irq_num()?

    struct bnxt_napi *bnapi = bp->bnapi[n];

At this commit, the oops in the core retry described above would probably
happen first and hide this one. The later patch "bnxt_en: Unwind queue
start when a VNIC update fails" adds a break on !netif_running(dev) in
this error branch.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207093307.1598229-1-pavan.chebbi%40broadcom.com
