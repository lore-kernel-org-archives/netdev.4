Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951433;
	b=yHak/MkduC7ldfpPH80rE2sKarFUynpwmIrEMRzK3waffavP8NQ6HvzfHopUpfm8kZ0h
	 d7X5lkIuPloc6+306/m+/l80WiugsowXbXVcDbp18ngwkBWm8vqY58jlxrZAfBUH6vlKN
	 5KVbdF6W7N2CBJ/wHDTPJGkuhop6OAjf//CGzSB26ySGvG1kEVmNt5iFw8KcfJ2M+Du/m
	 5qtg0D+I1FNqIjvTLio24jgftL+izvBgLHC7PXgB6CJjT0Dus5KAkZ92M1o5cqtGY5VO6
	 PrkrWl7jB7wy48zFflBsAS1JobiPdn/yEleJAB7WEctGQtc/44OZm8nemU8lt9uTXoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951433;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4ZK8E9OljBL6L/Fgcxfib5HN20q+7MkkEQN21ef9hJQ=;
	b=2ZveSc/B7OXL+/6G3MNZ4PYgim1cUIGGT33UGgDNsU6O/pzS4pjem5iJSXDnODlVe3BE
	 WhXiDjiH1D2rlh+3D3TMOLEGF5RNsgBYPbsqjY0ImJhN6PCl30pIz7Utz8O1zABCuJFNL
	 n6cwj6q3VN7Y/JrnZ866xQ/y9LBR0GBTzTp7MS5hsviUCrNJr5h48QQWufH6Sl/t6SRlH
	 4zFOnx2Tr1AnB13EgW2mep1Phi5J+FcraIV1Wj2WGuhaXzqPmmMhMguMqGwYJTKTxNeCK
	 wlydGUf7MZDKSh4h249Jo09GqT1Q8H4Yd7YtI204FmzmKGK2dgSwLBMfScRgoJoskNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3YQUuGG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6714A606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3YQUuGG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4CFA1F0092B;
	Fri, 11 Dec 2026 01:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951433;
	bh=4ZK8E9OljBL6L/Fgcxfib5HN20q+7MkkEQN21ef9hJQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i3YQUuGGCgjhWpXq1WhZ1bFlrJu3J/6w+A1b1UgFuBy4sFJqo/cc0nDPj0KhtEotQ
	 WvbIQ5xbj+mygvnT7MrZS7hhifKZPGI71Ork8eGeqlyESk3Wvwsv71oDbmAyf9EMNF
	 Gn4vCttBnMJSX7Klt5zvTzzR2mtQjL5mrkT2ykmi0ZS0G+b/k+29DMHoNPl4ijZEuP
	 XptQftmCWGphZSH/yJEZHBcaikyX+G89s19fNlAbOx8opIz77/YbTlYiQZVJHL6Fzc
	 RMK3OAkZ8DYxYctRZBEJ16B/l0ycEBNSkJ0zlnCc7pcG2EhZge3A+dWMWghBIZi4CR
	 IjbzvXcBG4Agw==
Subject: Re: [PATCH net-next v6 10/10] bnxt_en: Fix ring accounting/validation
 when IRQs are constrained
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Fri, 11 Dec 2026 01:10:32 +0000
Message-ID: <179695143236.3148.5121018045055101245@kernel.org>
In-Reply-To: <20261210003552.3501459-11-michael.chan@broadcom.com>
References: <20261210003552.3501459-11-michael.chan@broadcom.com>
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

- [Medium] bnxt_en: missing TC rollback in bnxt_setup_mq_tc() on open
  failure

--

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -11767,17 +11823,6 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
>  		netdev_err(bp->dev, "ring reservation/IRQ init failure rc: %d\n", rc);
>  		return rc;
>  	}
> -	if (tcs && (bp->tx_nr_rings_per_tc * tcs !=
> -		    bp->tx_nr_rings - bp->tx_nr_rings_xdp)) {
> -		netdev_err(bp->dev, "tx ring reservation failure\n");
> -		netdev_reset_tc(bp->dev);
> -		bp->num_tc = 0;
> -		if (bp->tx_nr_rings_xdp)
> -			bp->tx_nr_rings_per_tc = bp->tx_nr_rings_xdp;
> -		else
> -			bp->tx_nr_rings_per_tc = bp->tx_nr_rings;
> -		return -ENOMEM;
> -	}
>  	return 0;
>  }
>  

[Severity: Medium]
With this reset removed, nothing undoes the TC change when the open
fails.  bnxt_setup_mq_tc() updates bp->tx_nr_rings, bp->num_tc and
bp->cp_nr_rings, and calls netdev_set_num_tc(), all before calling
bnxt_open_nic(bp, true, false).  It does not restore any of that if
the open fails.  After this patch, a ring or MSI-X shortage in
__bnxt_reserve_rings() or bnxt_adj_rings_to_irqs() just returns an
error.  The error path in bnxt_adj_rings_to_irqs() also puts back the
new TC-scaled ring counts.

The commit message says the user will have to reduce the TCs and
retry, but for mqprio there is nothing left to reduce.
mqprio_enable_offload() returns the ndo_setup_tc() error before
priv->hw_offload is set.  So mqprio_destroy() just calls
netdev_set_num_tc(dev, 0) without calling back into the driver.  The
result is:

  - the device is down
  - no mqprio qdisc is installed
  - dev->num_tc is 0
  - bp->num_tc is still N, and bp->tx_nr_rings is still scaled by N

After that, a plain ip link set up either keeps failing for the same
reason, or it succeeds with the mismatched state.  In the second case
the netdev_set_tc_queue() calls in bnxt_setup_msix() all fail with
-EINVAL because dev->num_tc is 0.  All N * tx_nr_rings_per_tc TX rings
are then exposed as flat queues.

Retrying the same mqprio num_tc N while the device is down hits the
bp->num_tc == tc early return in bnxt_setup_mq_tc().  So
netdev_set_num_tc() is never called, and the offloaded qdisc is
installed with dev->num_tc still 0.  bnxt_dcbnl_ieee_setets() has the
same problem when bnxt_setup_mq_tc() fails.

Should bnxt_setup_mq_tc() save the old num_tc and ring counts, and
restore them (and the netdev TC state) when bnxt_open_nic() fails,
similar to what bnxt_xdp_set() does?  Or did you intend to handle this
somewhere else?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210003552.3501459-1-michael.chan%40broadcom.com
