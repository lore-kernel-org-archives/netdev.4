Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727620;
	b=SDihVd8bitzXOYlVEISNIVVA/q+Kosnh24FIdABdRuGPp3XvuEtifwtv9xGi523S4yHT
	 2qJDU4B5REPTZ5pWGjARAwDRpGCDHfYJO/2aSyuv7sPmz2ZPOAH9QG3z0bjIv8X2f/WQo
	 e9AzG69JX73atikslBLxtaj3hU3POw+94MT+4qonSSkSDDY01NsCjv9M3ghyyZh/lBBxo
	 3aWlBcP3h/I7e21um/UVwUmNpQxBebS7Xs1k11/qxBGZqTPvbR8PbpvNh2xSfu/BuV6o5
	 lz9M9nmYu3RIFquu3J9YF3YzproxdruvF75Q/Imf818j/Jm2W6CCAKO1CP0P5yACVmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727620;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pZ9X7kZ0SKE2I3Ir/XyofT8r4HDiolMuM2czKA+hX3A=;
	b=euDq2j7UnGcAJdlxp6ElkV7Wneq4/dhIfYGldo/T56pDtIt/P3dppsLsCEF0NVL2V2bT
	 e3ESr2DAUDks44N4ZMPP1SU7d4i4qgU2HmEcZG+FUf0/xHPKevdjn4/8Tu7gp1ts1bHyj
	 1qE62iqEFknt62xKAOw1ymqq8uqQqTfq+07EviR52PAuLBIek+fDssg00EnoVCtBHridx
	 npIr1BlUe0IaSprz9dcS4vrh8QBCu6kTpXfiAw5LSgZDPhhoRoodxHgD40Xt8jzQzxwza
	 GXYZrICSJouPOzjd2QE4dk6iUL81wnutDMIVHfjycCU+1qYj1B0mXGgh+8jgcBVeNKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5CrhTtn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17C3606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5CrhTtn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038C51F000D9;
	Sun, 20 Dec 2026 00:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727619;
	bh=pZ9X7kZ0SKE2I3Ir/XyofT8r4HDiolMuM2czKA+hX3A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=m5CrhTtn0Jgz25YKoPMW4dZtOpSlEvzYDU5dSfeg/pw+ZO4jTZh81/UY2MnRFwNWp
	 noQa5l8mAsSyXNPadQBEomjRRxsXKCclIxHwamrJfiUhfv7TqFTLhqlnqgljJd7L7V
	 Fqd7g3n6lIqS6tx0YYxZE4Ykxp02EssRi0qTqIFYXjC7OR1jF0hUYz6U9wyNBRH8jT
	 IcVSgaymxfLpGPxjOIeoBw1fA5+TAqXE6FLkrPVA5eNL0KG9dJzbXvYl2c8WCdefhb
	 Z1IvRK1lLiYdI6y1EAwVD7Ew8renxpHIGharK00I1FZO3RklxGMn9JwobfnzZTurGK
	 WUe41+rx6/J3A==
Subject: Re: [PATCH net-next 6/8] sfc: deliver PPS events regardless of packet
 timestamping state
From: netdev-bot+sashiko@kernel.org
To: alex.austin@amd.com
Cc: andy.moreton@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, netdev@vger.kernel.org, linux-net-drivers@amd.com
Date: Sun, 20 Dec 2026 00:46:58 +0000
Message-ID: <179772761854.3147.14213054606921018221@kernel.org>
In-Reply-To: <20261217-sfc_extts_upstream-v1-6-ea14ecbedc61@amd.com>
References: <20261217-sfc_extts_upstream-v1-6-ea14ecbedc61@amd.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch rests on a firmware assumption that the code cannot
  confirm.
- [Low] Removing the `ptp->enabled` guard in efx_ptp_event()
  (drivers/net/ethernet/sfc/ptp.c) exposes the fragment-reassembly state…

--

sfc: deliver PPS events regardless of packet timestamping state

This commit removes the ptp->enabled check in efx_ptp_event(). Before
the patch, MCDI PTP events were dropped unless a packet timestamping
mode had been set with SIOCSHWTSTAMP. The goal is to deliver PPS events
to PHC consumers without packet timestamping being enabled.

> diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
> index 361dc6d923aea..692a6b14ba9c8 100644
> --- a/drivers/net/ethernet/sfc/ptp.c
> +++ b/drivers/net/ethernet/sfc/ptp.c
> @@ -1960,9 +1960,6 @@ void efx_ptp_event(struct efx_nic *efx, efx_qword_t *ev)
>  		return;
>  	}
>  
> -	if (!ptp->enabled)
> -		return;
> -

[Severity: Medium]
Does the MC firmware send MCDI_EVENT_CODE_PTP_PPS events while it is in
the MC_CMD_PTP_OP_DISABLE state?

The patch only helps in the case it targets (PPS requested through
PTP_CLK_REQ_PPS with no SIOCSHWTSTAMP mode) if that is true. In that
case the MC was last sent OP_DISABLE, and mcdi_pcol.h describes it as
"Disable PTP packet timestamping operation". OP_DISABLE is sent from
several places:

  efx_ptp_defer_probe_with_channel()
    efx_ptp_disable()

  efx_ptp_stop_datapath()
    efx_ptp_stop()
      efx_ptp_disable()

  efx_ptp_change_mode(efx, false, ...)
    efx_ptp_stop()

OP_ENABLE is sent only from efx_ptp_start(). That runs from
efx_ptp_change_mode() when enable_wanted is set, and from
efx_ptp_restart(), which is gated on the same flag:

  static int efx_ptp_restart(struct efx_nic *efx)
  {
  	if (efx->ptp_data && efx->ptp_data->enabled)
  		return efx_ptp_start(efx);
  	return 0;
  }

The PTP_CLK_REQ_PPS handler only flips a software flag and sends
nothing to the MC:

  efx_phc_enable() {
  	...
  	WRITE_ONCE(ptp_data->nic_ts_enabled, !!enable);
  	return 0;
  }

Suppose the firmware only generates PTP_PPS after OP_ENABLE. Then
PTP_ENABLE_PPS succeeds but no PTP_CLOCK_PPSUSR events arrive.
Disabling hwtstamp would also still stop PPS silently, because
efx_ptp_change_mode() sends OP_DISABLE while nic_ts_enabled is still
set.

Could the commit message say whether PTP_PPS generation is independent
of OP_ENABLE/OP_DISABLE, and which firmware this was tested on? This
is still open at the end of the series. PTP_CLK_REQ_PPS still only sets
nic_ts_enabled, and efx_ptp_restart() is unchanged.

[Severity: Low]
With this check gone, can efx_ptp_event() now race with efx_ptp_start()
on the fragment reassembly state?

efx_ptp_event() runs from NAPI and does an unlocked read-modify-write
of the fragment index:

  	ptp->evt_frags[ptp->evt_frag_idx++] = *ev;

During SIOCSHWTSTAMP enable, this path runs under RTNL in process
context:

  efx_ef10_ptp_set_ts_config()
    efx_ptp_change_mode()
      efx_ptp_start()
        ptp->evt_frag_idx = 0;

Before the patch, efx_ptp_change_mode() kept ptp->enabled false for the
whole of efx_ptp_start(). efx_ptp_event() therefore returned early and
did not touch evt_frag_idx, evt_code or evt_frags[] during the reset.

Neither side takes a shared lock or uses READ_ONCE()/WRITE_ONCE(), so
KCSAN will likely report it. The index stays bounded, since the only
concurrent store is 0 and the NAPI side resets at MAX_EVENT_FRAGS.

The single-fragment PTP_PPS events handled here are not affected. The
later patch in this series, "sfc: support external timestamping", adds
two-fragment HW_PPS events, and ptp_event_hw_pps() requires
evt_frag_idx == 2. A reset between the two fragments would drop that
EXTTS event and log "PTP unexpected HW PPS event length".

A similar race already exists through efx_start_datapath() ->
efx_ptp_restart() while ptp->enabled is true. This patch adds the
SIOCSHWTSTAMP path to it.

>  	if (ptp->evt_frag_idx == 0) {
>  		ptp->evt_code = code;
>  	} else if (ptp->evt_code != code) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-sfc_extts_upstream-v1-0-ea14ecbedc61%40amd.com
