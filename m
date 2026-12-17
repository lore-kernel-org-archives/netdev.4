Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518042;
	b=yocoXGZqzB5yjccT2MtO81VFp7J8FNipNQ5ZkyfKel23m3Lb7tCqcbe+epRg9MZGBIZf
	 g6j6zT+cnCIRDSbo4FGT2kEi8IQ7e8QQdWUwLnxsWi+vOkui6quVW7XE9P5/YDT3pZYIY
	 kwIzoCQGP14/ah0Z7PR+BxHuO9Y/spXthd6DQJP2TC2JRPk/6Lgz0tcv6lcNaTK6I+wax
	 QvAY/9YMYulVUy6OSE7MT27+2oKw+jUv2OOkXFQBS+wPpiZol9EdeWaUn31kc7DJZxELS
	 N2dXG4mAbBPCLQPYR5DlRa8QO5C6L+abG8lSR+8FqVq6gmDXjWhl6r+mHvV5migtysA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518042;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zvz9yRiF7ozpQPS5Wcp78gi2dO6nMISgS0zw/6Tj6xQ=;
	b=NCiwlIOJpVjeWTMWNS5LPZHgsPY5ASitkOc54tJcY+g0p3PwW1cqwYtweD8KGjSySa44
	 BmqtNiU8y1g7SNOY+O9QLTEta6daZzSou0UudCRNkRQhUOkZkSqKFspkZGXhDOZixsYgl
	 1gnzEfN5HdwNs2RiyO1Nb+wvZo6CowZ4htPHTucRNsFEvhmgM2EBYGaywBs/X36JtcstI
	 JS724efk8SBC4jlqnnGAAi0G4HIuIs2JohicY/KQ9OVBvgHIxQewdgpe1CCDmGE8LUEL+
	 OXfZdKce3Cn2KecoEgVl6+xuaE/fFg3oBYSR+izeYSIoAy/aXgocCxN2mlJrOFQi5wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II+2Q00C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFFA606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II+2Q00C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7E5E1F00936;
	Thu, 17 Dec 2026 14:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518042;
	bh=zvz9yRiF7ozpQPS5Wcp78gi2dO6nMISgS0zw/6Tj6xQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=II+2Q00C7YKEeF4k1TR9lII3ty2T9/8rWggDhVwMv6XRlpFzqlcJrPUYU/0A/izVX
	 Ad5pa3Kq4OjbovCjrKvmUEQmJfw1WWzKi7/CImm2E7VygZM60VzmtbuQw7LAyRLocr
	 GyFBkX7jMfoD5Fuhrd1OY5oHYXTIkDjZv+8JTnwlyyUE7SpOqJ+XYms0mVt7InI28P
	 J04eJ+eOfix8dJWxeVstBNDY4mfM+a9Z/zo5bpNCmJu36fMTU5gWqzR+lTDv3TL30T
	 aELsTtONjuVhUBYZ4kyEJ00rQTQiocWXgJLcn4QNi4RSkKhEvU1QAkhQj/lEQVMYZz
	 MtrtILU7A28aw==
Subject: Re: [PATCH net-next v7 09/13] bnxt_en: Rebuild the default RSS table
 in the reservation path
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Thu, 17 Dec 2026 14:34:01 +0000
Message-ID: <179751804121.3147.17330891847837035304@kernel.org>
In-Reply-To: <20261214113203.3711275-10-michael.chan@broadcom.com>
References: <20261214113203.3711275-10-michael.chan@broadcom.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] bnxt_en: bnxt_reset_dflt_rss_tbl() clobbers user RSS table
  during set_rxfh()

--

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -8120,19 +8120,11 @@ static int bnxt_get_total_rss_ctxs(struct bnxt *bp, struct bnxt_hw_rings *hwr)
>  	return 1;
>  }
>  
> -/* Check if a default RSS map needs to be setup.  This function is only
> - * used on older firmware that does not require reserving RX rings.
> - */
> -static void bnxt_check_rss_tbl_no_rmgr(struct bnxt *bp)
> +/* Rebuild the default RSS indirection table if it is not user configured */
> +static void bnxt_reset_dflt_rss_tbl(struct bnxt *bp)
>  {
> -	struct bnxt_hw_resc *hw_resc = &bp->hw_resc;
> -
> -	/* The RSS map is valid for RX rings set to resv_rx_rings */
> -	if (hw_resc->resv_rx_rings != bp->rx_nr_rings) {
> -		hw_resc->resv_rx_rings = bp->rx_nr_rings;
> -		if (!netif_is_rxfh_configured(bp->dev))
> -			bnxt_set_dflt_rss_indir_tbl(bp, NULL);
> -	}
> +	if (!netif_is_rxfh_configured(bp->dev))
> +		bnxt_set_dflt_rss_indir_tbl(bp, NULL);
>  }
>  
>  static int bnxt_get_total_vnics(struct bnxt *bp, int rx_rings)

[Severity: High]
Does this break the first custom indirection table set on a running
interface?

The ethtool core (ethtool_set_rxfh(), ethtool_set_rxfh_indir() and
ethnl_set_rss()) only updates dev->ethtool->rss_indir_user_size after
ops->set_rxfh() returns.  So while the default context is still using
the default table, netif_is_rxfh_configured() is false for the whole
of bnxt_set_rxfh().

bnxt_set_rxfh() copies the user table into bp->rss_indir_tbl through
bnxt_modify_rss().  Then, if netif_running(), it calls
bnxt_close_nic() followed by bnxt_open_nic().  That reaches
bnxt_reserve_rings() via __bnxt_open_nic().

With this patch, bnxt_reserve_rings() now calls
bnxt_reset_dflt_rss_tbl() unconditionally on the
!bnxt_need_reserve_rings() path.  __bnxt_reserve_rings() does the
same on both of its exits.  Because netif_is_rxfh_configured() is
still false, bp->rss_indir_tbl gets overwritten with the equal-weight
table right before bnxt_init_nic() programs the hardware RSS table
through bnxt_fill_hw_rss_tbl() / bnxt_fill_hw_rss_tbl_p5().

So ethtool -X reports success and the core marks the table as user
configured.  But both bp->rss_indir_tbl and the hardware are left
with the default spread.

Before this patch, the old_rx_rings vs hw_resc.resv_rx_rings
comparison kept the reopen from rewriting the table when the ring
count did not change.  The equivalent check in
bnxt_check_rss_tbl_no_rmgr() did the same on older firmware.  I
believe that guard was added by commit 98ba1d931f61 for exactly this
reason.

Can the rebuild be limited to when the table no longer matches
bp->rx_nr_rings?  For example, the driver could remember the ring
count the default table was last generated for, instead of relying
on netif_is_rxfh_configured() alone.  Or is there a better way to
tell that bnxt_set_rxfh() is in progress?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214113203.3711275-1-michael.chan%40broadcom.com
