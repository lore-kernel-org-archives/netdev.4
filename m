Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728048;
	b=02niGnTebK9YOjZkK3Kr6/vC1/m3lT8TdMdHE2+3JmG1POPdGkne6cGDS5FMj04tRuGm
	 V1tlw3ivZyvbprQJA15QNbC1gLbM9qJqzhBLjGzWJd+LYNegURzE/W1nCpKYL6SqRBJEq
	 0UOQSdKA/bR9Wrf1WsHru+lpGWpru1Jde/LbDw1Jla05W+sZvmFwhoTORY6BfKeCK7Gy+
	 /cVIMtiklplLtVtye7Wc//wwAKrFe2atqWa5gtUcQFdnwkNv9VaSy9IFY1je26OZ356x3
	 U8ijVn1lgeXsW+BUa74OyDvkw4O46UamByCuPVjx+L2BRR1YJhNAefv26PB2/eagZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728048;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FsdoGTFtzAnbMmnIdYHxhBwqbD017xtX0SxliDDAgaE=;
	b=favfLDadfAN09uLZ8ushagl15boUkw8FMjdn/XvuOaU/jjduxfO4kNQbuD4XdDgqET0k
	 r9r8Cu2/gVM/lQnmFSiLewZhmeVC47IH2eO/p7rUORh1qksqyDA6bXnFJvgS68pru9q6I
	 Knis4/IrU4i0M/SsobJOZcemhSfKbp+7o7DkP2cepi97uasyv9zVOMFz9jyWM97Hhch2j
	 YG2+zQdWpk34VIDmGZQe6+ZvDKV8Y/sZ86Td2YG4b8dTNvuhDYkNS5kDOFg+v4LNaMvGO
	 2l6g7wWphjPvUdMVfQrkZBQ6XZDKnmcFcmqftdIJPXZl9LRmEVS08L4QKuNqqN8jcQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mW6ZTFRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41DE606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mW6ZTFRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E0F1F000DA;
	Sun, 20 Dec 2026 00:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728048;
	bh=FsdoGTFtzAnbMmnIdYHxhBwqbD017xtX0SxliDDAgaE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mW6ZTFRkyE33lxoaynoQdgRChcUnRF0XTiw3v1sgvQvpStyZtyX7ubD0wMrpqCGDj
	 4lyS/fDgXbAWsWuLgTnw2Tx3pptyIcRgQZo8v8lRjyqAzktB0nOsdbDj+Rpfdsn4Xn
	 3Wt5z1udpWNYpE4vfY1m+kiSBTJWwDQzzV0ld5+Un5qZypf8zmVDXxc2XzV7Vfmx+h
	 gT4rsK9G8uQdThm92++ZI1Gbw4kd/LPt5ZRFcR90JUH7HPsZymo3u3dAvc/7XWnDev
	 AG1pTKg4XuDUhJpffkFcpbPdqvcSX3MmPskBPSqfh/sm33s58XsniqgZ2n3+e87/4x
	 PDguANat0A1Hg==
Subject: Re: [PATCH net-next v8 09/13] bnxt_en: Rebuild the default RSS table
 in the reservation path
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Sun, 20 Dec 2026 00:54:07 +0000
Message-ID: <179772804770.3147.5145672679741929933@kernel.org>
In-Reply-To: <20261218041645.3889945-10-michael.chan@broadcom.com>
References: <20261218041645.3889945-10-michael.chan@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] bnxt_en: bnxt_set_rxfh() desyncs rss_indir_user_size on RSS
  table shrink

--

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -8120,19 +8120,18 @@ static int bnxt_get_total_rss_ctxs(struct bnxt *bp, struct bnxt_hw_rings *hwr)
>  	return 1;
>  }
>  
> -/* Check if a default RSS map needs to be setup.  This function is only
> - * used on older firmware that does not require reserving RX rings.
> +/* Rebuild the default RSS indirection table if it is not user configured.
> + * Keep a new user table that bnxt_set_rxfh() is applying unless it no
> + * longer fits the RX rings.
>   */
> -static void bnxt_check_rss_tbl_no_rmgr(struct bnxt *bp)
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
> +	if (netif_is_rxfh_configured(bp->dev))
> +		return;
> +	if (test_bit(BNXT_STATE_RSS_TBL_PENDING, &bp->state) &&
> +	    bnxt_get_max_rss_ring(bp) < bp->rx_nr_rings)
> +		return;
> +	bnxt_set_dflt_rss_indir_tbl(bp, NULL);
>  }
>  
>  static int bnxt_get_total_vnics(struct bnxt *bp, int rx_rings)

[Severity: Medium]
bnxt_set_rxfh() sets BNXT_STATE_RSS_TBL_PENDING to protect the new
user table across the reopen. However, the reservation done by
bnxt_open_nic() can still change that table, and nothing reports the
change back to the caller.

Case 1: __bnxt_reserve_rings() can fail to get enough HW RSS contexts
and clear BNXT_RSS_CAP_LARGE_RSS_CTX. bnxt_get_rxfh_indir_size() then
shrinks (for example from 512 to 64 entries) even if rx_nr_rings has
not changed. bnxt_get_max_rss_ring() only scans the new, smaller size,
so this check passes. The user table is silently truncated, and stale
entries are left past the new size.

Case 2: at this commit the RX rings themselves can shrink during the
reopen. The pending table then no longer fits, and
bnxt_set_dflt_rss_indir_tbl() quietly replaces it with the default
table.

In both cases bnxt_set_rxfh() still returns 0. The ethtool core
(ethtool_set_rxfh(), ethtool_set_rxfh_indir(), ethnl_rss_set()) then
sets rss_indir_user_size to the size from before the reopen. That
value no longer matches the driver's real table, which breaks later
ethtool_rxfh_indir_can_resize() checks. Also, netif_is_rxfh_configured()
is now true, so bnxt_reset_dflt_rss_tbl() will never rebuild the
default table again.

A later patch in the series returns -ENOSPC when RX rings shrink, but
the LARGE_RSS_CTX fallback case still exists there. Should the pending
path also notice a change in bnxt_get_rxfh_indir_size() and make
bnxt_set_rxfh() fail when the user table cannot be kept as given?
Calling ethtool_rxfh_indir_lost() here would not help, because the
core writes rss_indir_user_size after we return.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218041645.3889945-1-michael.chan%40broadcom.com
