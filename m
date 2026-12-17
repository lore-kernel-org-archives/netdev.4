Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518044;
	b=QJM7ZgCwNOgDqj4LvyzI/g6tVrW97Mtsc3Iz3QEemi0H0iyBPwfmRhjAfozaE+DQczPm
	 UM+OMys+Alj+qaHFlf07w+rMPzWgu9+RyDj/tGpaNtQdz0XyNnNb1x+5XTAotHkC2djEt
	 pO7cxaxET0dks61U356stuIug3b4k5aJVJHVKBAXefA1n07j17ArA90EnKdizYr4LFpBd
	 nT12lro3p87vxduYMNe3vrOpPEU89DRSp+Y0WmLEvSLBMo0c7b8buL/4y7mAymFZIMH4H
	 nwiypKJMCW/O5nJTyK/dAh9mI3S4WqCdwBy5cqWhIgbX0e5ZC/JJfclyoyO/PDNAXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518044;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=We5ZWWdmXgA+de7mtoHvKSMTJZW/BN3pq9N0kNUVnGk=;
	b=rOEMwxuGu8tIYufHXubK6nhdhlAvqyey5hCVjXoKdpyJ4Ksj8L/kPB9EcNL+MblMNxm2
	 UYbvjm+6xZQFsgrfPiYtc9dexfqvqkGP709a0rkFwTga5jqOpr8fuMWVQWmnaOQtV6WmC
	 msKarW4xqbQS5KVHaIedQ1rMzRO0HgHoxHsJwDJv6IdbN6OU6ie5GdrnIMoR56fEKjuHU
	 rHsJNsSMz2KJzxGbL1OcHzw1VTuzm9mue1oFGez+IfWkuoKbhTZauT+tTM7uldwJiMEkN
	 LcIYoe4NiKyPIa6W3UWD3QnIJeFMmr1FK7QHMDKEaRHRJNY3v0CJHKeUAc4Tvh5OQEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BL+1YGm0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1555606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BL+1YGm0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9F91F01565;
	Thu, 17 Dec 2026 14:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518044;
	bh=We5ZWWdmXgA+de7mtoHvKSMTJZW/BN3pq9N0kNUVnGk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BL+1YGm0PN7P6PGpJ33qduwXs9FFt9nzH9lbSmCkxvqux/te6KqKenmOW+eB+VrKE
	 sjPXobZkAOyHaPX9CQerDcTZZcS12XvQZ1XG++MBmFvcZicnMMEgzdjZ9fYwRI54H0
	 SHK0KYf2LR/CyEYzVE53boL5DLHhT/dTAKNTXY8RK/EygN4si/ykur4WbPjkCa2oaS
	 zADyD5y/yYlFCF7UaoD7ZWej+7YKD6ADXtYoz69SICp44pBtDwxMcBK6NtAEpl+ZI9
	 MNeOohTsj6NN5TVB3PtN2GblFJVbjKlFtxDRSNy3wsWdhzjGhk57Nyv89drdCyyxsq
	 mULnjG0WhLmDw==
Subject: Re: [PATCH net-next v7 12/13] bnxt_en: Fix ring accounting/validation
 when rings are constrained by FW
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Thu, 17 Dec 2026 14:34:03 +0000
Message-ID: <179751804340.3147.14392194904295617948@kernel.org>
In-Reply-To: <20261214113203.3711275-13-michael.chan@broadcom.com>
References: <20261214113203.3711275-13-michael.chan@broadcom.com>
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

- [Low] The commit message of "bnxt_en: Fix ring accounting/validation
  when rings are constrained by FW" leaves out a new user-visible…

--

bnxt_en: Fix ring accounting/validation when rings are constrained by FW

This patch reworks the bnxt ring reservation path. A FW grant smaller
than requested no longer underflows bp->tx_nr_rings when XDP is attached.
bnxt_adj_tx_rings() becomes bnxt_adj_rings(), bnxt_rings_ok() checks a
TC/XDP aware minimum before any adjustment, and __bnxt_reserve_rings()
sends all failures through a common exit label.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 6ac679fb5a928..a655bb4fcfb77 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -8295,49 +8322,67 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
>  		hwr.stat -= bnxt_get_ulp_stat_ctxs(bp);
>  	hwr.cp = min_t(int, hwr.cp, hwr.stat);
>  	rc = bnxt_trim_rings(bp, &rx_rings, &hwr.tx, hwr.cp, sh);
> +	if (rc)
> +		goto reserve_rings_exit;
> +
> +	if (bp->bnapi && (rx_rings < req_rx_rings ||
> +			  hwr.tx < req_tx_rings)) {
> +		netdev_err(bp->dev, "Unexpected ring shrinkage %d/%d RX/TX to %d/%d\n",
> +			   req_rx_rings, req_tx_rings, rx_rings, hwr.tx);
> +		rc = -ENOSPC;
> +		goto reserve_rings_exit;
> +	}

[Severity: Low]
This isn't a bug, but could the commit message describe this new failure
mode?

Before this patch, if FW granted fewer rings than requested while
bp->bnapi was allocated, the driver only printed the "Able to reserve
only ..." warnings. It then carried on with reduced
bp->rx_nr_rings/bp->tx_nr_rings.

With this check the reservation now fails with -ENOSPC. bnxt_open_nic()
then takes the interface down:

bnxt_open_nic()
    rc = __bnxt_open_nic(bp, irq_re_init, link_re_init);
    if (rc) {
        netdev_err(bp->dev, "nic open fail (rc: %x)\n", rc);
        netif_close(bp->dev);
    }

This can happen on any reopen that keeps bnapi allocated
(irq_re_init == false) while bnxt_need_reserve_rings() is true. Examples
are bnxt_change_mac_addr(), bnxt_set_rxfh(), bnxt_set_rxfh_fields(),
bnxt_queue_remap(), bnxt_vf_reps_destroy(), and bnxt_reinit_features()
when it passes irq_re_init == false.

Point 4 of the changelog says:

    We now abort
    __bnxt_reserve_rings() for all fatal conditions through the common
    reserve_rings_exit label.

It doesn't say that ring shrinkage with bnapi allocated is now one of
those fatal conditions, or why.

The code change looks correct. Shrinking the ring counts while bnapi[],
rx_ring[]/tx_ring[], NAPI and IRQs keep their old sizes would leave the
driver in an inconsistent state.

A later patch in this series, "bnxt_en: Fix ring accounting/validation
when IRQs are constrained", already documents the matching MSI-X
behaviour: "The helper fails rather than silently trimming the rings if
bp->bnapi has already been allocated". Could a similar sentence be added
here?

The changelog also doesn't mention that __bnxt_open_nic() now calls
bnxt_adj_rings() only when irq_re_init is true:

__bnxt_open_nic()
    if (irq_re_init)
        bnxt_adj_rings(bp);

Before this patch, bnxt_adj_tx_rings() was called unconditionally.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214113203.3711275-1-michael.chan%40broadcom.com
