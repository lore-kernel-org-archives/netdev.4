Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727621;
	b=z0B2EJ5UuImW7l98jmsJ29A8TzbbtH2QHHXdnS0wZwV2gpWKApEGoX1QWpQ8IxheZgHI
	 36of6MSDoneB/ymz1r1+ico849xKllh9/gTBtwkvYUO+O80vRZSU1G+8fyrEmp1otjTQC
	 f+5/dT6P3rDkv79WZuX3uakhZ8RzSxuDvxn4QjHY6yBmmyhpk0mNQ4Yj6NX576gzbRgYl
	 ksT9yeDPbp+hCdv7zqtC1g2JmljVkiHD1Zz62UDsl9KMhMGcq+sYcAj2wXuX/SZDVfDtv
	 pX3FtrYVtCseFY8O0Cra6cnZb2F5EcBiq0bvwiArceZvupw8xE2W43T0gAz/XS+HNdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727621;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NDok0NWd0ztGMkV/bkFDuD363tpfrlZU9Hjt8VLdN2g=;
	b=hd/EpQWMQe+T8Zo7hUhktYy86owZCdbBqUnHcQNFFmlLwXfY0AVV3jDXqYHjxm/4zBIy
	 ccHsK/53//nRoJwu0p7ZqbiGBq0S9VrX8kuzg2iHiZ5Erj44JlRrOG1juQ1A9DYak2Tsk
	 vvFacg/QlHf6MKvtnvNYw1WKqdDvWjGMaC8Ka6WetTCFExpSWBzf+gUgP6VXO2rNArZKI
	 UmQwdpEiHaYN3nDszyLbrQtmI3oineCAZ1sKyKm9yw9gS/hKpCq5VL9HagGhwlVvLieVd
	 y5Mtoj8AZZpom653KgplS5ir95vc/RWH8en1ekB0znkdSEXKFrPzmedQw8Z0/9NmZ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9SJBLZW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE33606A339
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9SJBLZW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5623B1F000D9;
	Sun, 20 Dec 2026 00:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727620;
	bh=NDok0NWd0ztGMkV/bkFDuD363tpfrlZU9Hjt8VLdN2g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=T9SJBLZWlL2CWiMczNzPeIX/fMuFdqvevkeQFNKu34DeFQ/Xytl0Q6+r7rg+HYhH8
	 +NSVcVphMx5Lkh+HXjiohkpt8X+ScA3UlDhnKQx52caqliCqd+Y6RL04fSynEo5Bav
	 73Pv0J8SaFVALJhzniJeG2gfGyrk+Gio+cAr/v5nJ/BisUGCf0hCeq8/W4zhd6pwjZ
	 Pfsj36KZeA53DlRsQfEXPCGIQ5blRrlXxLWxTtSWRFxMO0vKVT0rSpUFL43E02T8XR
	 JgSNU+1Z/GJIh2Mqb7nyh5VPKIslM6eSBMe7bRNez9p1DPkn2ZU8q15j3aOcT2w2fO
	 PERw2MxHwBH0Q==
Subject: Re: [PATCH net-next 7/8] sfc: support external timestamping
From: netdev-bot+sashiko@kernel.org
To: alex.austin@amd.com
Cc: andy.moreton@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, netdev@vger.kernel.org, linux-net-drivers@amd.com
Date: Sun, 20 Dec 2026 00:46:59 +0000
Message-ID: <179772761971.3147.3204080396189704819@kernel.org>
In-Reply-To: <20261217-sfc_extts_upstream-v1-7-ea14ecbedc61@amd.com>
References: <20261217-sfc_extts_upstream-v1-7-ea14ecbedc61@amd.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch exposes a configurable pin `pps_in` (n_pins=1).
- [Medium] The patch re-arms MC HW PPS forwarding after a reset only in
  efx_ptp_start_datapath() (comment: "MC PPS state is lost across a…
- [Medium] sfc: NULL deref in efx_ptp_hw_pps_enable() during
  efx_realloc_channels()
- [Medium] sfc: efx_phc_enable() leaves hw_pps_requested set on disable
  failure
- [Low] efx_ptp_hw_pps_enable() decides whether this function owns PPS
  input by testing `ptp_data->phc_clock` under phc_lock…
- [Low] HW_PPS timestamps arrive as two chained MCDI event fragments and
  are reassembled in ptp->evt_frags[] / ptp->evt_frag_idx by…

--

sfc: support external timestamping

This adds an EXTTS pin ("pps_in") to the sfc PHC and wires
PTP_CLK_REQ_EXTTS to MC_CMD_PTP_OP_PPS_ENABLE. MCDI HW_PPS events are
forwarded to the PTP core as PTP_CLOCK_EXTTS events. HW PPS forwarding
is re-armed in efx_ptp_start_datapath() after a reset.

> diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
> index 692a6b14ba9c8..9c33df719affe 100644
> --- a/drivers/net/ethernet/sfc/ptp.c
> +++ b/drivers/net/ethernet/sfc/ptp.c

[ ... ]

> @@ -814,6 +820,34 @@ static int efx_ptp_disable(struct efx_nic *efx)
>  	return rc;
>  }
>  
> +static int efx_ptp_hw_pps_enable(struct efx_nic *efx, bool enable)
> +{
> +	MCDI_DECLARE_BUF(inbuf, MC_CMD_PTP_IN_PPS_ENABLE_LEN);
> +	struct efx_ptp_data *ptp_data = efx->ptp_data;
> +	MCDI_DECLARE_BUF_ERR(outbuf);
> +	int rc;
> +
> +	lockdep_assert_held(&ptp_data->phc_lock);
> +
> +	/* The function that registered the PTP clock owns PPS input */
> +	if (!ptp_data->phc_clock)
> +		return -EPERM;

[Severity: Medium]
Can efx->ptp_data be NULL at this point? efx_phc_enable() already has
a valid ptp_data from container_of(). This function reloads it from
efx->ptp_data and dereferences it straight away, both in
lockdep_assert_held() and in the phc_clock check.

efx_realloc_channels() clears that pointer for the whole channel
teardown, holding only rtnl_lock:

drivers/net/ethernet/sfc/efx_channels.c:efx_realloc_channels() {
    ...
out:
	efx->ptp_data = NULL;
	/* Destroy unused channel structures */
	for (i = 0; i < efx->n_channels; i++) {
		channel = other_channel[i];
		if (channel && channel->type->copy) {
			efx_fini_napi_channel(channel);
			efx_remove_channel(channel);
			kfree(channel);
		}
	}

	efx->ptp_data = ptp_data;
    ...
}

The PHC stays registered across that window, and neither phc_lock nor
the core's pincfg_mux is taken. PTP_EXTTS_REQUEST, PTP_PIN_SETFUNC and
writes to extts_enable all reach efx_phc_enable() without rtnl.

Suppose ethtool -G runs on one CPU while another enables or disables
EXTTS. Wouldn't efx_ptp_hw_pps_enable() then read NULL and oops on
ptp_data->phc_clock? Both sides need privilege, but it is still a
crash.

Would it be simpler to pass ptp_data into efx_ptp_hw_pps_enable() and
take efx from ptp_data->efx? efx_ptp_start_datapath() already has ptp
in hand as well.

[Severity: Low]
Does phc_lock actually protect phc_clock here? The writers don't take
it:

efx_phc_init() {
    ...
	phc_clock = ptp_clock_register(&ptp->phc_clock_info,
				       &efx->pci_dev->dev);
    ...
	ptp->phc_clock = phc_clock;
	return 0;
}

efx_phc_fini() also sets ptp->phc_clock = NULL without phc_lock.

ptp_clock_register() makes /dev/ptpN and the extts_enable sysfs
attribute visible before it returns. Suppose an EXTTS enable arrives in
that window, for example from ts2phc started by udev. Could
efx_phc_enable()->efx_ptp_hw_pps_enable() then see phc_clock == NULL and
return -EPERM, even though this function registered the clock?

The unlocked store racing with this locked read also looks like a data
race that KCSAN would report.

> +
> +	MCDI_SET_DWORD(inbuf, PTP_IN_OP, MC_CMD_PTP_OP_PPS_ENABLE);

[ ... ]

> @@ -2203,11 +2278,37 @@ static int efx_phc_enable(struct ptp_clock_info *ptp,
>  	struct efx_ptp_data *ptp_data = container_of(ptp,
>  						     struct efx_ptp_data,
>  						     phc_clock_info);
> -	if (request->type != PTP_CLK_REQ_PPS)
> -		return -EOPNOTSUPP;
> +	int rc = 0;
>  
> -	WRITE_ONCE(ptp_data->nic_ts_enabled, !!enable);
> -	return 0;
> +	switch (request->type) {
> +	case PTP_CLK_REQ_PPS:
> +		WRITE_ONCE(ptp_data->nic_ts_enabled, !!enable);
> +		break;
> +	case PTP_CLK_REQ_EXTTS:
> +		mutex_lock(&ptp_data->phc_lock);
> +		rc = efx_ptp_hw_pps_enable(ptp_data->efx, !!enable);
> +		if (!rc)
> +			WRITE_ONCE(ptp_data->hw_pps_requested, !!enable);
> +		mutex_unlock(&ptp_data->phc_lock);
> +		break;
> +	default:
> +		rc = -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return rc;
> +}
> +
> +static int efx_phc_verify(struct ptp_clock_info *ptp, unsigned int pin,
> +			  enum ptp_pin_function func, unsigned int chan)
> +{
> +	switch (func) {
> +	case PTP_PF_NONE:
> +	case PTP_PF_EXTTS:
> +		return 0;

[Severity: Medium]
What happens to hw_pps_requested when the disable fails? It is only
updated when efx_ptp_hw_pps_enable() returns 0. That is right for
enable, but the core doesn't always honour a failed disable.

ptp_set_pinfunc() ignores the return value of ptp_disable_pinfunc()
and commits the new function anyway:

drivers/ptp/ptp_chardev.c:ptp_set_pinfunc() {
    ...
	ptp_disable_pinfunc(info, pin2->func, pin2->chan);
	pin2->func = func;
	pin2->chan = chan;
    ...
}

Suppose userspace moves pps_in to PTP_PF_NONE while
MC_CMD_PTP_DISABLE_PPS fails, for example with -EIO or -EINTR because
the MC is rebooting. PTP_PIN_SETFUNC still returns 0 and the pin
reports no function, but hw_pps_requested stays true.

After recovery, efx_ptp_start_datapath() sees hw_pps_requested and
re-arms HW PPS in the MC. ptp_event_hw_pps() then forwards
PTP_CLOCK_EXTTS events for a pin that userspace has turned off.
Userspace gets no error for any of this.

The MC loses its PPS state across a reset anyway. Would it be better
to clear hw_pps_requested on disable regardless of rc? Or is there a
reason to keep it set when the MC didn't acknowledge the disable?

[Severity: Medium]
efx_phc_verify() accepts PTP_PF_NONE, so userspace can de-assign the
pps_in pin with PTP_PIN_SETFUNC or through sysfs. Should the
PTP_CLK_REQ_EXTTS case in efx_phc_enable() check that a pin is assigned
to EXTTS channel 0, for example with ptp_find_pin()?

The core doesn't check this. ptp_extts_request() and
extts_enable_store() only check that the index is below n_ext_ts before
they call ops->enable().

So after the pin is set to NONE, a later PTP_EXTTS_REQUEST still arms MC
HW PPS forwarding and sets hw_pps_requested. PTP_CLOCK_EXTTS events then
keep arriving while the pin reports no function.

Teardown has a related gap. ptp_clock_unregister() calls
ptp_disable_all_events(), and that only disables pins whose func is
PTP_PF_EXTTS:

drivers/ptp/ptp_chardev.c:ptp_disable_all_events() {
    ...
	for (i = 0; i < info->n_pins; i++)
		if (info->pin_config[i].func == PTP_PF_EXTTS)
			ptp_disable_pinfunc(info, info->pin_config[i].func,
					    info->pin_config[i].chan);
    ...
}

If EXTTS was armed while the pin was at NONE, efx_phc_enable(EXTTS, 0)
is never called. hw_pps_requested stays true, MC_CMD_PTP_DISABLE_PPS is
never sent, and efx_phc_fini() sets phc_clock to NULL.

Unless MC_CMD_PTP_OP_DISABLE in efx_ptp_remove() also stops PPS
forwarding, does the MC keep sending HW_PPS events after the PHC is
gone?

This also breaks the assumption in ptp_event_hw_pps() that a set
hw_pps_requested means phc_clock is valid. It doesn't look reachable as
a NULL dereference at remove time, because the event queues are torn
down first.

Should efx_phc_fini() disable HW PPS and clear hw_pps_requested itself?

> +	default:
> +		return -EOPNOTSUPP;
> +	}
>  }

[ ... ]

> @@ -2233,11 +2334,23 @@ void efx_ptp_defer_probe_with_channel(struct efx_nic *efx)
>  
>  void efx_ptp_start_datapath(struct efx_nic *efx)
>  {
> +	struct efx_ptp_data *ptp = efx->ptp_data;
> +
>  	if (efx_ptp_restart(efx))
>  		netif_err(efx, drv, efx->net_dev, "Failed to restart PTP.\n");
>  	/* re-enable timestamping if it was previously enabled */
>  	if (efx->type->ptp_set_ts_sync_events)
>  		efx->type->ptp_set_ts_sync_events(efx, true, true);
> +
> +	if (!ptp)
> +		return;
> +
> +	/* MC PPS state is lost across a reset, so re-arm it here */
> +	mutex_lock(&ptp->phc_lock);
> +	if (ptp->hw_pps_requested && efx_ptp_hw_pps_enable(efx, true))
> +		netif_err(efx, drv, efx->net_dev,
> +			  "Failed to restore HW PPS events\n");
> +	mutex_unlock(&ptp->phc_lock);

[Severity: Medium]
Is this re-arm reached when a reset happens while the interface is down?
efx_ptp_start_datapath() is only called through
efx_start_all()->efx_start_datapath(), and efx_start_all() returns early
in that case:

drivers/net/ethernet/sfc/efx_common.c:efx_start_all() {
    ...
	if (efx->port_enabled || !netif_running(efx->net_dev) ||
	    efx->reset_pending)
		return;
    ...
}

The PHC is registered at probe, so EXTTS can be enabled while the netdev
is down. Event queue 0 also stays active for MCDI events in that state.
efx_reset_work() still calls efx_reset() in STATE_NET_DOWN.

If the MC reboots in that state, efx_reset_up()->efx_start_all() skips
the re-arm. hw_pps_requested stays true and the PTP core still shows
EXTTS as enabled.

Would the MC then stop sending MCDI_EVENT_CODE_HW_PPS, with no error
logged, until the interface is next brought up?

[Severity: Low]
Should the event reassembly state be cleared when HW PPS is re-armed
here? Outside efx_ptp_event(), ptp->evt_frag_idx is only reset in
efx_ptp_start(). efx_ptp_restart() only calls that when ptp->enabled is
set:

static int efx_ptp_restart(struct efx_nic *efx)
{
	if (efx->ptp_data && efx->ptp_data->enabled)
		return efx_ptp_start(efx);
	return 0;
}

With this patch, HW PPS can run with packet timestamping off. Suppose
the MC reboots after it sends the first HW_PPS fragment (CONT set) but
before the second. evt_frag_idx then stays at 1, with evt_code equal to
MCDI_EVENT_CODE_HW_PPS.

The first HW_PPS pair after the reset passes the evt_code check and is
stored at indices 1 and 2. MAX_EVENT_FRAGS is 3, so the overflow check
doesn't fire, and ptp_event_hw_pps() sees evt_frag_idx == 3:

	if (ptp->evt_frag_idx != 2) {
		if (net_ratelimit())
			netif_err(efx, hw, efx->net_dev,
				  "PTP unexpected HW PPS event length: got %d expected 2\n",
				  ptp->evt_frag_idx);
		return;
	}

Is that first timestamp after the reset dropped with this error logged?
Reassembly recovers on the next pulse.

>  }
>  
>  void efx_ptp_stop_datapath(struct efx_nic *efx)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-sfc_extts_upstream-v1-0-ea14ecbedc61%40amd.com
