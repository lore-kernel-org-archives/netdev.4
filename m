Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770143;
	b=mIEt+t349/c1bbrxvsscI6nEy7g7WvTHLua1iU0315LLd3Tk7tMAS5JKbIi6r7+anBRk
	 IPkbHDlH1ZA5u0u66a0dLbJ2kNHOleDIsQp/ymhHr7YQIGvBuzVPiwCoRbuRIp9Pnlh74
	 20AH2PFxEX7ToHvPJ/gMqNnz+PaP/uXSp9nWDUQVPQxKJ6Pba6d5W14FKZd8wMg/LTR+5
	 ypnPohF9hZqzq0fDg28Kfgp5cjsSieyJ078bt5OTdz2hz8/+9/VKCaplXgCN6fqk2TEt/
	 DKwfhamHyHihUlSu/6zs6sjaLFGX6uWYuYBqH7XQKPcSKtpoKlzKu04E5pTxfkipz7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770143;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Och1RqVJPRtQHQX3Ya8nFZqMuGD2JNBTUslM4JG/fho=;
	b=0aoL0qY5M40G7kidIEbBzQC7VjrGriTfEs1LIzLZz9wTELZRBx4Z5OM98dUYl+GZ3jGX
	 sCDg7K1c/t9kHovqLVSoeoB7PcGYwe7ozfa/+Gy2w01ZjAB7/1xLe57H2qP9tYKVwIxbC
	 ypfP4mDDbTM1tXPAYAhyHJGsTphKUFRha/l3AbXgaJuW9HZAOzTfk6wVI2pk6cmMR7wcF
	 yGin9lUhSMdCF61FzbgCntrJHxVr6VlE5tbl5//fEu7nCP+Og08PKxdSrMpung79bWUXb
	 sD/9miQ2ZFbQFgX82jn7EN8J+GNEsJQ5DdAqB+xajvINVhNEkkZzOmw4z4OfNXG59iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olAUXf97;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C3B606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 22:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olAUXf97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21E61F0092B;
	Tue,  8 Dec 2026 22:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770142;
	bh=Och1RqVJPRtQHQX3Ya8nFZqMuGD2JNBTUslM4JG/fho=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=olAUXf978Lh9u0cEqt6ymlzYy/UMsA8r7mbu1hP2f8aC50zM6cc17H8+9mDCp44Cy
	 7WB86xVdqd2MAWXfoAd1LhhFoYDmh7CzCI+I8xoYn1Xy8Fldlg0aBrWUvksjtwJMXJ
	 0m6tRz6cjZfaX1EBMB1IWEPtK+NojbaZds4oElw5g+AJCtKDR95ffaN+KGhMSP1rzT
	 TyxvmVZTVBTtV3fwSWx2ZNgFvfEaW+Ex14O6YizIH3t1/NynDR1g1fYeUgNQjDTBzE
	 oPpbJ/oWORadTuCS8p+LQ6HCI4Ld9bOjTJi5PaM6wvArDI1/91oQ9M7KyKcD3fpReM
	 CtA1hUPI1O55g==
Subject: Re: [PATCH net] bnxt_en: Re-arm the NQ after a netpoll poll
From: netdev-bot+sashiko@kernel.org
To: joe@dama.to
Cc: netdev@vger.kernel.org, michael.chan@broadcom.com,
 pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 bjorn@kernel.org, netdev-bot+sashiko@kernel.org
Date: Tue, 08 Dec 2026 22:49:01 +0000
Message-ID: <179677014147.3148.6877685575941883901@kernel.org>
In-Reply-To: <20261207223627.1713589-1-joe@dama.to>
References: <20261207223627.1713589-1-joe@dama.to>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In bnxt_poll_p5()
  (drivers/net/ethernet/broadcom/bnxt/bnxt.c:3430), the new condition…
- [Medium] bnxt_en: unconditional NQ arm on budget 0 in bnxt_poll_p5()

--

bnxt_en: Re-arm the NQ after a netpoll poll

This patch makes bnxt_poll_p5() write the NQ arm doorbell whenever the
poll budget is 0. Under netpoll, napi_complete_done() returns false. A
poll that consumed NQ entries could therefore leave the NQ interrupt
disabled.

Link: https://lore.kernel.org/netdev/CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com/

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 9f8ceca047f7b..246beb0bae1cb 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -3427,7 +3427,7 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
>  				cpr->cp_raw_cons = raw_cons;
>  				BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
>  			}
> -			if (napi_complete_done(napi, work_done))
> +			if (!budget || napi_complete_done(napi, work_done))
>  				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
>  						  cpr->cp_raw_cons);
>  			goto poll_done;

[Severity: Medium]
When budget is 0, this writes BNXT_DB_NQ_ARM_P5() on every netpoll
poll, even when raw_cons == cpr->cp_raw_cons and this poll never wrote
the NQ doorbell at all. Is that intended?

poll_napi() calls bnxt_poll_p5(napi, 0) for every NAPI on
dev->napi_list whose poll_owner is -1. The core sets poll_owner to -1
in several states where it deliberately leaves the NQ disarmed:

    napi_poll()
        __napi_poll()
            napi_complete_done() returns false because of
            napi_defer_hard_irqs and gro_flush_timeout, so
            napi->timer is pending
        netpoll_poll_unlock()

    busy_poll_stop()
        netpoll_poll_unlock()
        clear_bit(NAPI_STATE_SCHED, &napi->state)
        napi_timer_start()    /* SO_PREFER_BUSY_POLL */

    napi_threaded_poll_loop()
        netpoll_poll_unlock() between iterations

    bnxt_msix()
        napi_schedule(), before the softirq has polled

Could an idle netpoll poll in one of these windows re-arm the NQ and
let hard interrupts fire while the core expects them to stay masked?
poll_napi() walks every NAPI of the device. If so, this would defeat
napi_defer_hard_irqs, SO_PREFER_BUSY_POLL and IRQ suspension on all
queues, not only the one netpoll needed to service.

It also adds a 64-bit MMIO doorbell write per idle ring on each
netpoll_poll_dev(). __netpoll_send_skb() can call that in a loop with
interrupts disabled while the TX queue is stopped.

When this poll did consume NQ entries, the budget 0 path now writes
BNXT_DB_NQ_P5() and then BNXT_DB_NQ_ARM_P5() back to back with the
same cpr->cp_raw_cons. Is the first write still needed in that case?

Would it work to handle !budget ahead of the BNXT_DB_NQ_P5() block and
issue a single BNXT_DB_NQ_ARM_P5(&cpr->cp_db, raw_cons) only when
raw_cons != cpr->cp_raw_cons? That would cover the case described in
the commit message without touching rings that netpoll found idle.

[Severity: Medium]
Does this arm the NQ on every netpoll poll, including idle polls where
raw_cons == cpr->cp_raw_cons? Before this patch, an idle budget 0 poll
wrote no NQ doorbell at all.

This could matter in the driver-internal close path. __bnxt_close_nic()
stops TX first, then tears down the rings, and only disables NAPI after
that:

__bnxt_close_nic()
    bnxt_tx_disable(bp);
    ...
    bnxt_shutdown_nic(bp, irq_re_init);
        bnxt_hwrm_ring_free()
            bnxt_disable_int_sync(bp);
            /* NQs are then freed in firmware */
    ...
    bnxt_disable_napi(bp);

This close path runs from the reset task, from ethtool ring and channel
changes, and from the FW reset close. None of these take
npinfo->dev_lock, and netif_running() stays true throughout.

With a netconsole bound to a P5+ device, the TX queues are stopped at
this point. __netpoll_send_skb() then calls netpoll_poll_dev() over and
over, which reaches bnxt_poll_p5(napi, 0) while NAPI is still enabled.

Could a netpoll poll in that window re-arm an NQ that
bnxt_disable_int_sync() has just disarmed? The comment in
bnxt_hwrm_ring_free() says:

	/* The completion rings are about to be freed.  After that the
	 * IRQ doorbell will not work anymore.  So we need to disable
	 * IRQ here.
	 */

Could it also write an ARM doorbell for an NQ that firmware has already
freed? bnxt_disable_int() guards against that case:

		if (ring->fw_ring_id != INVALID_HW_RING_ID)
			bnxt_db_nq(bp, &cpr->cp_db, cpr->cp_raw_cons);

The new path in bnxt_poll_p5() has no equivalent check.

Some context: a NAPI already running from the IRQ could re-arm in the
same window before this patch. The legacy bnxt_poll() has also armed on
budget 0 without conditions for a long time. With this patch, P5 does
the same, and the arm now happens on every idle netpoll poll.

The commit message describes the bug as "a poll that consumes NQ entries
writes the NQ doorbell without the arm bit". Would it be enough to arm
in the budget 0 case only when this poll actually advanced the NQ
consumer?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207223627.1713589-1-joe%40dama.to
