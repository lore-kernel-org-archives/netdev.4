Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727622;
	b=Nv+KLsJM3dz0dWy+mViQo2/k4Wj6XOu4v2eHRFYS0sy0cPO846+wQWVX3nrFz+4MfEJG
	 jVCvVG4BBsgV3Aof57mrW/oQcQef7Jt8pljpPQNqD/2Bk1UyH/OfpIgqALttqFvK2S0HI
	 Gq2uE684VCtox7puQ6v/mYCkg4hlD9NuiDrl/Vv1CpCinoEXwPp7n7wjz79HAFKrQsuQp
	 GDhs4yaMNyIVE1FJp130v3um49eh+/4tniF/tPlaPgxfNujeZgqUzYhrIH3KzBqq3MMht
	 GK89gT0CxIreePbXoMWRHEcs3+XZtnnyiNY7f/gv4BqCAr/jfxOaIjyNlAKnLktTStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727622;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dW+DGk0ICeQRaRPV1WRa8Kago0SFR0ZWIAROo4zAWeY=;
	b=c833UJ0PQY7JM4e1vCWJk3mOkKHkqAOtcF+L5NiHnyqH71RIUABPMn2EoWUd2FPX/p50
	 1EoVXatQfIfkyUEDNOUs32XVQt4o94AZc+QEgXLTPg2Ny/Y/mjTw28vrcnFgIWIo2NghI
	 Uf05mgl5RkC7hx6GxfjueOyHayU56TVoDlLNKRyx/W7kZakrPTfyLiFXLY7h+/zfOwufJ
	 /rV7Ys/Tlh3oXcpDJlNHasuFILNcxzODW/ipqnFHlYTs2Ihxn41wdaz64vtTsXbq8D+PW
	 pVZxskvEemiLN16YjIcdQAD2DOZeGauV5zTiSc7O6tu66QPI5Ei1lB5gIHXJVCRDuHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE2HGCq4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19462606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE2HGCq4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 712D61F000DA;
	Sun, 20 Dec 2026 00:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727622;
	bh=dW+DGk0ICeQRaRPV1WRa8Kago0SFR0ZWIAROo4zAWeY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QE2HGCq4K8KTY60V2//X8DERxXhrZQFTUECxLMRN3vh6ymKakmIRi8ZTumQZ67JVY
	 TqZTcZ+ZHcC2/wxTmnjjraJ2g5KEwtEe3HVM7LnQzO0Xmi7xmwX9CdSywU2GlwjTCP
	 qkJralI9W6YGV9a92fOlh42JvtmYJzIaglgddiUxJCfTYmmK8CGVRyk26kQdEfMSg7
	 pON755RA3T2DWNY+xCxbpUvWA66ImvgMNue+NWsAiSbGzlpkuTRNFHEXABNOikvSJs
	 qQLkzrV9+NkLcgA8LPnxqipx8iPQG//adD5VHjNdI04wINBz0FfqyISoMw3LGCG7Cx
	 6Xqopx0HMg9Og==
Subject: Re: [PATCH net-next 8/8] sfc: implement gettimex64
From: netdev-bot+sashiko@kernel.org
To: alex.austin@amd.com
Cc: andy.moreton@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, netdev@vger.kernel.org, linux-net-drivers@amd.com
Date: Sun, 20 Dec 2026 00:47:01 +0000
Message-ID: <179772762100.3147.10347498361299209671@kernel.org>
In-Reply-To: <20261217-sfc_extts_upstream-v1-8-ea14ecbedc61@amd.com>
References: <20261217-sfc_extts_upstream-v1-8-ea14ecbedc61@amd.com>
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

- [Low] In efx_phc_gettime() (drivers/net/ethernet/sfc/ptp.c), the new
  ptp_read_system_prets()/ptp_read_system_postts() calls (lines…

--

sfc: implement gettimex64

This commit converts efx_phc_gettime() to the gettimex64 callback. The
pre and post system timestamps are taken around the MCDI call that reads
the NIC time, which adds PTP_SYS_OFFSET_EXTENDED support.

> diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
> index 9c33df719affe..f636aa9a001b5 100644
> --- a/drivers/net/ethernet/sfc/ptp.c
> +++ b/drivers/net/ethernet/sfc/ptp.c

[ ... ]

> @@ -2237,9 +2241,11 @@ static int efx_phc_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts)
>  	MCDI_SET_DWORD(inbuf, PTP_IN_OP, MC_CMD_PTP_OP_READ_NIC_TIME);
>  	MCDI_SET_DWORD(inbuf, PTP_IN_PERIPH_ID, 0);
>  
> +	ptp_read_system_prets(sts);
>  	rc = efx_mcdi_rpc(efx, MC_CMD_PTP, inbuf, sizeof(inbuf),
>  			  outbuf, sizeof(outbuf), NULL);
> -	if (rc != 0)
> +	ptp_read_system_postts(sts);

[Severity: Low]
This isn't a bug, but should the timestamp window be tighter than the
whole efx_mcdi_rpc() call?

The @gettimex64 kernel-doc in include/linux/ptp_clock_kernel.h says:

    The first reading is made right before
    reading the lowest bits of the PHC timestamp and the second
    reading immediately follows that.

Here the pre timestamp comes before
efx_mcdi_rpc()->_efx_mcdi_rpc_evb_retry()->_efx_mcdi_rpc()->
efx_mcdi_rpc_start(), and efx_mcdi_rpc_start() waits for the shared
MCDI interface with no timeout before it rings the doorbell:

drivers/net/ethernet/sfc/mcdi.c:efx_mcdi_rpc_start() {
    ...
	efx_mcdi_acquire_sync(mcdi);
	efx_mcdi_send_request(efx, cmd, inbuf, inlen);
    ...
}

drivers/net/ethernet/sfc/mcdi.c:efx_mcdi_acquire_sync() {
	wait_event(mcdi->wq,
		   cmpxchg(&mcdi->state,
			   MCDI_STATE_QUIESCENT, MCDI_STATE_RUNNING_SYNC) ==
		   MCDI_STATE_QUIESCENT);
}

efx_phc_gettime() doesn't take phc_lock, so it can run while
efx_ptp_synchronize() holds the MCDI interface. That function holds it
from efx_mcdi_rpc_start() through a udelay() busy-wait of up to
MAX_SYNCHRONISE_WAIT_MS, and all of that time would fall inside the
window.

On VFs, the window can also include the proxy-auth wait and resend in
_efx_mcdi_rpc(). It can also include the MC_CMD_ERR_NO_EVB_PORT retry
loop in _efx_mcdi_rpc_evb_retry(), which calls usleep_range() for
10-100 ms per try, for up to MCDI_RPC_TIMEOUT.

The bracket stays correct (pre <= T_nic <= post). But time spent
queueing before the doorbell only adds to the pre side. Consumers such
as phc2sys take the midpoint, so under MCDI contention the offset
estimates could be biased or noisy.

This isn't a regression, since PTP_SYS_OFFSET_EXTENDED wasn't supported
before. The basic PTP_SYS_OFFSET path already brackets the whole
gettime64 call. iavf_read_phc_indirect() and
idpf_ptp_read_src_clk_reg_mailbox() also bracket the full mailbox
send and wait.

Would it be possible to take the pre timestamp after the interface is
acquired, just before efx_mcdi_send_request(), and the post timestamp
as soon as completion is seen? Since efx_mcdi_rpc_start() does the
acquire and the send together, this would probably need a hook in the
MCDI layer.

> +	if (rc)
>  		return rc;
>  
>  	kt = ptp_data->nic_to_kernel_time(

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-sfc_extts_upstream-v1-0-ea14ecbedc61%40amd.com
