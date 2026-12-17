Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478436;
	b=uGHzmFa+5h66057O1wRjEP8eqywBO/s6p54g239jbgaAb0obFbkCARcy4amm7dBluBeB
	 ZRNhPugHgJbybYFpTZLlcmJxJQesE9iV6eU/uVKZ/37ez/RTR3rJJT8J8jGzvrwN1yW/t
	 WV/tUey6KMCGohP/Zb97MFqn/eiz+E8qYUVm4Y26LtfimJ9BCHUF27EZ9CPTP831og4nb
	 0VWx5BuJjR3BdoT04xJ0yG4bpAW/wuDCAonCmfAxGabHNDsahiIswXSRS7/bl4W58VUQ2
	 I+MM2hdia92CQv7aRsz5zpuWKWMpUCb7zp3JmKbHboRWUz5OQjfkpAkpETapuXQ81Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478436;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PaZQDUAQ9cVhPDRNfiPUbdDUmFpq+HVhQT7zFBO5kp4=;
	b=EtuFfghUZhjOydipnR2j6CC26Glf376oKKTC80Y4hjQGURrHIQjZkrWI6L10rJUK41kj
	 VelS+98JSiXhzgomD+L+Xvuek1xlAyITpDtpf1uzY81GRsihjxhy5Zh6kQpM5bhmlfpZv
	 03FvgKy6wApzEcTABdhqxWVSNG9aJAJVIlQ7/H+bghQAtWeDz1d7PaFOCWORz4Cpf2vJn
	 ZuUP/Csw0/UrvOf6a7dZUwAD/ChuFJ52EknW7hnTJxJLWc6fpz5bqvf9e4KV/MOwZHlFU
	 ADL92bMsUiXx5GAX99gi6AFYjLRf0U5lntCYecF9vKsfT6ZxLVY48ZTzI1s5LGrsjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGXqbMit;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8EA606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGXqbMit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328541F00936;
	Thu, 17 Dec 2026 03:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478435;
	bh=PaZQDUAQ9cVhPDRNfiPUbdDUmFpq+HVhQT7zFBO5kp4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YGXqbMitykkmkbdvpVmxJn+ODQhA3x49Dt8v9ohh7QwWz8VmmNCLL3NG5te7qYpQw
	 N6t2gNbAMcf/DeQJIjA/H2XL7cnIIr7j/2f9M9Jz8b2Q4eBELSQQ4bGKF+E9Gt3qy+
	 gMDUc7zKzQdDVaprv+WHa0jsO73CJ+vW2guVLnQcrq1QUcF4UPACWTZ9oeWa6GNmuC
	 cAuFnBfo5pii0So/zxSbs66O9fcvV6IQfQF+/N1dUIyNhAYKrAVTiwJtU64rFWKn6M
	 xpjPnSPd1v8Mx8tbReSPDmhPgXV7Icl3dX5PcV1tOEgTshExloz7r58YVO4zKHKRCK
	 9oerNYvG2QdEA==
Subject: Re: [PATCH] ionic: clean up NAPI for hardware timestamp queues
From: netdev-bot+sashiko@kernel.org
To: 202635561@mail.sdu.edu.cn
Cc: brett.creeley@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, sln@onemain.com,
 allenbh@pensando.io, netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 03:33:54 +0000
Message-ID: <179747843473.3147.11323182575787223946@kernel.org>
In-Reply-To: <20261213103217.2087141-1-202635561@mail.sdu.edu.cn>
References: <20261213103217.2087141-1-202635561@mail.sdu.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 1 · High: 0 (1) · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] Changing the guard in ionic_lif_qcq_deinit() from
  IONIC_QCQ_F_INTR to NAPI_STATE_LISTED causes a regression on the in-…
- [Medium] The commit message understates both the bug being fixed and
  what the change affects.
- [Medium] The patch now tears down the hwstamp napi_struct with
  netif_napi_del() in every ionic_lif_qcq_deinit(), including…
- [Low] ionic: ionic_lif_qcq_deinit() inspects private NAPI_STATE_LISTED
  bit

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ionic_adminq_napi() (lines 1255-1260 and 1277-1280) reads…

--

ionic: clean up NAPI for hardware timestamp queues

This patch changes ionic_lif_qcq_deinit() so that it deletes a queue's NAPI
when NAPI_STATE_LISTED is set, instead of only when the queue owns an
interrupt (IONIC_QCQ_F_INTR). The goal is to stop the hardware timestamp
queues from being freed while their NAPI is still on the device list.

> If ionic_qcq_enable() fails, ionic_lif_qcq_deinit()
> skips NAPI deletion because the queue lacks IONIC_QCQ_F_INTR. The error
> path then frees the queue while its embedded NAPI is still on the device
> list.

[Severity: Medium]
The commit message limits the problem to the ionic_qcq_enable() failure
path. Before this patch, wasn't the hwstamp NAPI left listed on every
ionic_lif_qcq_deinit()? These queues never have IONIC_QCQ_F_INTR.

That covers the normal ifdown path
ionic_stop()->ionic_txrx_deinit()->ionic_txrx_free(). It also covers the
ionic_open() error unwind, ionic_cmb_reconfig() and the FW reset path.

All of these devm_kfree() the qcq while its napi_struct is still on
dev->napi_list. The next
ionic_open()->ionic_lif_hwstamp_recreate_queues()->netif_napi_add() then
links the new NAPI next to the freed entry.

The change is in the shared helper, so it also changes these paths and the
in-place reconfig path described below. Could the commit message describe
this wider scope?

> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_lif.c b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
> index 339a3c4c5b432..8e75de33f2d18 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_lif.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
> @@ -393,11 +393,12 @@ static void ionic_lif_qcq_deinit(struct ionic_lif *lif, struct ionic_qcq *qcq)
>  		return;
>  
>  	ionic_unregister_rxq_info(&qcq->q);
> -	if (qcq->flags & IONIC_QCQ_F_INTR) {
> +	if (qcq->flags & IONIC_QCQ_F_INTR)
>  		ionic_intr_mask(idev->intr_ctrl, qcq->intr.index,
>  				IONIC_INTR_MASK_SET);
> +
> +	if (test_bit(NAPI_STATE_LISTED, &qcq->napi.state))
>  		netif_napi_del(&qcq->napi);

[Severity: Low]
This tests NAPI_STATE_LISTED directly in qcq->napi.state. That bit is
core NAPI bookkeeping. It is set in netif_napi_add_weight_locked() and
cleared with test_and_clear_bit() in __netif_napi_del_locked() under
netdev_lock. As far as I can see, no other driver under drivers/net/
looks at it.

Reading it here ties ionic to how the core happens to track NAPI
registration today. If that changes, this check can quietly stop
meaning what the driver expects.

Could the driver track this itself instead? For example, a new
IONIC_QCQ_F_NAPI bit in qcq->flags, next to IONIC_QCQ_F_INITED and
IONIC_QCQ_F_INTR. It would be set where netif_napi_add() is called in
ionic_lif_rxq_init() and ionic_lif_txq_init(), and cleared here when
netif_napi_del() runs.

A related point on the add side, in ionic_lif_txq_init(). There,
netif_napi_add() is gated on IONIC_LIF_F_SPLIT_INTR rather than on
IONIC_QCQ_F_INTR. So in split-interrupt mode lif->hwstamp_txq gets a
NAPI instance, plus a kthread when threaded NAPI is enabled, even
though:

  - it has no interrupt of its own,
  - it is never napi_enable()d,
  - its CQ is serviced directly from ionic_adminq_napi() via
    ionic_tx_cq_service().

Is that registration needed for the hwstamp TX queue at all? If not,
skipping it for queues without IONIC_QCQ_F_INTR would avoid the unused
instance. It would also make the cleanup condition here easier to keep
in sync with the add side.

[Severity: Critical]
After this change, ionic_txrx_deinit() deletes the hwstamp_rxq NAPI.
However, the in-place reconfiguration paths do not free the queue. Those
paths are ionic_change_mtu(), ionic_tx_timeout_work() and
ionic_reconfigure_queues():

ionic_stop_queues_reconfig()
  ionic_txrx_deinit()
    ionic_lif_qcq_deinit(lif, lif->hwstamp_rxq)
      netif_napi_del(&qcq->napi)
ionic_start_queues_reconfig()
  ionic_txrx_init()

ionic_txrx_init() only loops over the lif->nxqs regular queues. As a result,
ionic_lif_rxq_init() and netif_napi_add() never run again for the hwstamp
queue.

ionic_lif_hwstamp_recreate_queues() is not called on this path either. It
would also return early, because lif->hwstamp_rxq is still non-NULL.

Afterwards, ionic_txrx_enable() refills and re-enables the queue:

	if (lif->hwstamp_rxq) {
		ionic_rx_fill(&lif->hwstamp_rxq->q, NULL);
		err = ionic_qcq_enable(lif->hwstamp_rxq);

>From then on, ionic_adminq_napi()->ionic_rx_service()->ionic_rx_clean()
keeps calling napi_gro_receive() and napi_gro_frags() on the deleted
hwstamp NAPI.

Can this cause a use-after-free in the GRO lists?
__netif_napi_del_locked()->gro_cleanup() frees the skbs on gro->rx_list and
gro->hash[].list, but it does not reinitialize the list heads.

Nothing polls the hwstamp NAPI itself. Its rx_list is only flushed when
gro_normal_one() reaches gro_normal_batch, so it can easily hold pending
skbs when it is deleted. The next gro_normal_one() would then call
list_add_tail() through a freed skb.

Before this patch, the hwstamp NAPI stayed listed across reconfig. Would it
be better to delete the hwstamp NAPI only where the qcq is actually freed
(the create error paths and ionic_txrx_free())? Another option is to re-init
the hwstamp queues on reconfig.

[Severity: Medium]
A related question about ordering here. The hwstamp NAPI is never scheduled
itself. Its only user is ionic_adminq_napi(), which only checks that
lif->hwstamp_rxq is non-NULL:

	if (lif->hwstamp_rxq)
		rx_work = ionic_cq_service(&lif->hwstamp_rxq->cq, budget,
					   ionic_rx_service, NULL, NULL);

ionic_rx_clean() then calls napi_get_frags(), napi_gro_frags() and
napi_gro_receive() on &qcq->napi.

In ionic_txrx_deinit(), lif->hwstamp_rxq stays published and the adminq
NAPI is not quiesced. Meanwhile, netif_napi_del() runs napi_free_frags() and
gro_cleanup() on the same napi_struct.

Suppose completions are still arriving on the hwstamp CQ. Could one CPU run
GRO on this napi_struct from ionic_adminq_napi() while another CPU frees
napi->skb and the GRO lists in __netif_napi_del_locked()?

One way this could happen is when ionic_qcq_disable() skips Q_DISABLE after
an earlier firmware timeout:

	if (fw_err == -ETIMEDOUT || fw_err == -ENXIO)
		return fw_err;

Another is the create error path after a failed Q_ENABLE.

The patch introduces this race, because these paths did not delete the
hwstamp NAPI before. Would it work to unpublish lif->hwstamp_* and
synchronize with the adminq NAPI before tearing down the hwstamp
napi_struct? Alternatively, the adminq poller could stop using the
per-queue NAPI altogether.

[Severity: High]
This isn't a bug introduced by this patch, but it is in the same teardown
code. Do the hwstamp qcq pointers have a remove-before-reclaim ordering
problem?

ionic_adminq_napi() reads lif->hwstamp_rxq and lif->hwstamp_txq with plain
loads and no lock. It then services their CQs and pokes their doorbells.

ionic_txrx_free() frees the qcqs before clearing the pointers:

	if (lif->hwstamp_rxq) {
		ionic_qcq_free(lif, lif->hwstamp_rxq);
		devm_kfree(lif->ionic->dev, lif->hwstamp_rxq);
		lif->hwstamp_rxq = NULL;
	}

In ionic_lif_create_hwstamp_rxq() and ionic_lif_create_hwstamp_txq(), this
patch makes netif_napi_del() run synchronize_net(). That happens before the
pointer is cleared, and the free follows right away with no further grace
period:

err_qcq_enable:
	ionic_lif_qcq_deinit(lif, rxq);
err_qcq_init:
	lif->hwstamp_rxq = NULL;
	ionic_debugfs_del_qcq(rxq);
	ionic_qcq_free(lif, rxq);
	devm_kfree(lif->ionic->dev, rxq);

A notifyq or adminq interrupt can start an adminq NAPI poll in either
window. That poll could then run ionic_cq_service() on a freed CQ ring and
write cq->tail_idx and cq->done_color into the freed qcq.

Would this close the window: clear the pointer first with WRITE_ONCE(),
synchronize with the adminq NAPI, then free, and have the reader use a
single READ_ONCE()?

> -	}
>  
>  	qcq->flags &= ~IONIC_QCQ_F_INITED;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213103217.2087141-1-202635561%40mail.sdu.edu.cn
