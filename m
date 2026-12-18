Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602616;
	b=TtWsxvoZIwyTVWbj2o7JhSinym+Cccs0F0rwFu/XkGXCtPtD+BRRzCCeq7UCxStVGean
	 vyQ1KWEtjbDz+nwMxemNMKp+B1ET6f4Uz93d9hM/fkq+FSL9lfcfhU5kaBQr585h6r1Fk
	 lH1686ZoDTmZMnHFGRt9yO+Cf7B16LqJ8WViZNRjqgaDZPsjAbWWtxm/Jfe+pYJ/8jEph
	 t+4ggTIMnkWT6SZ1ruVGaz2gkmfa8DiztP3alypj1im1OxZ92HbiGrTVpWNseJWg/5yjp
	 HhnFwVteslDJpmTmU3vR5pJW4IsmthW6eEUEDMECXSpCTlfPDTA4QAjde+xZcZICcYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602616;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1Es2RM91EIx5X+uISW0wsUU7S1KXFgDbIpPfowNhYX4=;
	b=teStO0zW7H/et21cV74gmo3zHVurXkTXt3XljL6fhyco9obOywSh7OGUHSxCx4kJKaJ1
	 856SIhRx/L4h9nORTclLf3UffEiYdu910LRA/uiALXJoTsPG1snsVziZhu/RBsfBKPT33
	 2oqulsNA3TewjfSZ4vx64CXKta6J+/8Sq9DvBTR8eCyz/aPO3EQWL9U66yMODrU64Ewvk
	 lTYveZ72Uvh9FLSPWu0ABk9MonNujollKs0U2KV8vKPdMbGvmM0GoHzKaj/FlwBOKcEbA
	 Dqd0OZNCW44xYR8hp/4Tiy0vZO11JYBUHKu3KCRFOOudcMP8lOT/EKh8oPiBUr7GG4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=sypJmZAD;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DDD606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=sypJmZAD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797602616; x=1829138616;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=oV2CSYhsjqo8Lz8hDhTHuMBHDeGViOJ+PJZLqBSuydk=;
  b=sypJmZADKgVi6Oxz9lTD87NwrQRirGgOtrxZecdftrMzKY66NGpvlUcN
   Sd7ydL+jnhptYO2pF8Cw5ATDPJ6ZzbnJwcht6HgXKwZuokjFLtJ21EcBF
   CAx5NCtrdLDzWtNDf4Tv21g5w2V91T9pHhQxUah6V1HFzsbYiHTkp14gD
   XTjQL97f0kR4T+CVQ6pglJ4bGsIVgC05cP/AYjEtlDqj29emoMNIQwHGG
   kS6lbwQbsvLBQn3vUhpqvgUGfRvdOywrgQ/q+66zFwBBlJCq12byKP1Z0
   hekxmKYYryU+UiwA2lp7ztyvTxzfnvm5j8D3VGqGI8xiBNN9kPGP4UWck
   w==;
X-CSE-ConnectionGUID: SvkwgTJURGKgy3pjpEMpvw==
X-CSE-MsgGUID: 4x54Y+EnRNy09qL7JUWFRg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="67094001"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 07:03:29 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 18 Dec 2026 07:03:28 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 18 Dec 2026 07:03:26 -0700
Date: Fri, 18 Dec 2026 15:03:26 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Petr Machata <petrm@nvidia.com>
CC: <netdev@vger.kernel.org>, Ido Schimmel <idosch@nvidia.com>, Danielle
 Ratson <danieller@nvidia.com>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Richard Cochran
	<richardcochran@gmail.com>, <mlxsw@nvidia.com>
Subject: Re: [PATCH net-next 00/10] mlxsw: Clean up error handling in PTP and
 parsing depth config
Message-ID: <20261218140326.uv44chqrso34cf7k@DEN-DL-M70577.microsemi.net>
References: <cover.1797352127.git.petrm@nvidia.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <cover.1797352127.git.petrm@nvidia.com>

On Tue, Dec 15, 2026 at 05:54:46PM +0100, Petr Machata wrote:
> This series started from an LLM-generated report that
> mlxsw_sp1_ptp_mtpppc_update() does not roll back its work when the final
> MTPPPC write fails. The enable side of that was fixed by
> commit 1dadb4afc18c ("mlxsw: spectrum_ptp: release parsing depth on MTPPPC
> write failure"), itself a product of an LLM report. Looking into the rest
> of the function turned up that its disable side has the same problem, and
> that fixing it properly needs a bit more than a local tweak. Subsequent
> reviews of the patches with the Sashiko LLM reviewer, using several
> different models, surfaced further issues in the same area, and the series
> grew to cover them.
> 
> The core of the original issue is that mlxsw_sp1_ptp_mtpppc_update() serves
> two kinds of callers with different needs. An ioctl that reconfigures
> timestamping comes from a user and can be bounced, so failures should be
> rolled back and reported. Port teardown (port split, devlink reload, driver
> unload) either cannot be called off in principle, or can be called off in
> theory, but practically it is impossible. The patchset recognizes these
> different needs, and the main concern is adding a new callback for
> deconfiguring PTP in a port-teardown context.
> 
> The patchset progresses as follows:
> 
> - Patches #1 and #2 address a preexisting race and missed initialization in
>   the PTP code.
> 
> - Patches #3 to #6 make adjustments that prepare the codebase for the
>   following patches and themselves do not change behavior, with the
>   exception of #5, which introduces an error message.
> 
> - Patches #7 and #8 add a dedicated teardown callback, so that the port
>   destruction path does not try to roll anything back: it releases what it
>   holds, logs an error about what it could not undo, and clears the port's
>   timestamping state so that other ports do not take it into account. This
>   also fixes a Spectrum-2 teardown path that could leave a reference
>   without an owner.
> 
> - Patches #9 and #10 then make the reconfiguration path actually roll back
>   when parsing depth or shaper configuration fails, and fail the request.
> 
> None of this was hit organically. The error paths in question need a
> register write to fail, which does not really happen in practice. The race
> and the missing initialization are real but narrow. Both were reproduced on
> HW, the race with an artificial delay injected into the window and the
> missing initialization with a kernel built with
> CONFIG_INIT_STACK_ALL_PATTERN, but neither has been observed organically.
> Hence no Fixes: tags anywhere in the series and this is meant for net-next.
> 
> The series is not exhaustive. LLM reviews have identified more issues in
> the general area, but the line had to be drawn somewhere. Either the
> connection to the core story of the patchset was too tenuous, or the fix
> looked like it would need more code.

Heh, there seems to be no end to what the bots can dig up in this area. Our
switchdev drivers get the same treatment in their PTP code.

> 
> Petr Machata (10):
>   mlxsw: spectrum_ptp: Serialize PTP shaper work against hwtstamp_set()
>   mlxsw: spectrum_ptp: Zero-initialize new_config on Spectrum-2
>   mlxsw: spectrum_ptp: Pass proposed state to
>     mlxsw_sp1_ptp_port_shaper_check()
>   mlxsw: spectrum: Drop the last parsing depth reference after the write
>   mlxsw: spectrum: Add a fallible parsing depth decrease
>   mlxsw: spectrum_ptp: Split up mlxsw_sp1_ptp_mtpppc_update()
>   mlxsw: spectrum_ptp: Do not roll back during teardown
>   mlxsw: spectrum_ptp: Do not roll back during teardown on Spectrum-2
>   mlxsw: spectrum_ptp: Roll back failed reconfiguration on Spectrum-1
>   mlxsw: spectrum_ptp: Spectrum-1: Roll back on failure to reconfigure
>     shaper
> 
>  .../net/ethernet/mellanox/mlxsw/spectrum.c    |  34 +++-
>  .../net/ethernet/mellanox/mlxsw/spectrum.h    |   3 +
>  .../ethernet/mellanox/mlxsw/spectrum_ptp.c    | 189 ++++++++++++++----
>  .../ethernet/mellanox/mlxsw/spectrum_ptp.h    |  14 ++
>  4 files changed, 193 insertions(+), 47 deletions(-)
> 
> -- 
> 2.56.1
>

For the series:

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
