Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183127;
	b=1AvTKta3+Jux2GM6DZVBMv2Ox3zGPMB5y6yiCITfbtW/mhK4KuhhoymFk6qR1O8/Pbvd
	 9FTt+ipY+BZMrD4AG/v0BEq07AhsIQ+cLpry+hEct+e0fB90Iaf9rrXVcoS4vzlU6ocP0
	 ErT1VYKDpfAsq+WUXoGd9ji8z+qKGfwvf/Nx9qyZrNA78+31bxnYD8TcE3g+alsDk+aeS
	 HnTiMpDXG67B1g5w6SvE3OABW9a4YjUiX55fy1PvCI/92GcvZmv0QovzXig63eBH+vUVw
	 xd2gPKRZ5a3u3S1apqahAMm6el5NP0LlIaay2ZCi7E2q+ar6T+YaFxt619GuQKP2hVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=DpLrSO1TjytR8T7glPGJh4Tkqa59VIbR9sNfDYQr+XM=;
	b=oEb2XFdO591qqZTx1z3mv4q4LevsH6iSPkUuGkWOL1LUroYv0/mpTve+9qVMvG4w0ziw
	 3zZDHrVbxH+z4T3zT+rdOLNFygOQ7DyRzjG+7BSYq1LXGs3E1vLLjHN1eKbjfkTRhqCtU
	 kd/I8+AImMq6ra43MfNt0EmIfMUkMz8UwmuaVn2kxZa9cV+7JOPfrjvCBaCxylA5FDn/9
	 JCD1qsbyJBFWtOln76DktDNzJoPsXruv3kMr3COludALWeTEJaAHv4Ttlvxf3IHIyqgP6
	 bj8FsOo8nTBwhZRvBQwqVdDWbmc6e/71xuB3w+z0eS+mjovRRAJQyoYdeObrvKcYoUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTsmQFDn;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7204D606A33C
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 07:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7204D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTsmQFDn
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adaf3b69aso3558610eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 23:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183124; x=1798787924; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DpLrSO1TjytR8T7glPGJh4Tkqa59VIbR9sNfDYQr+XM=;
        b=zTsmQFDnYKF/rvXeEfgICbAst9ifI4LXWQ1qmZh4CgLtUMqDT9JUAgg+3/EX6P5CFO
         Mg8YREqgxvG2+nE7NL20o7hzUubTGx+nVJIflNhbNn90vtt9+zWIVnH0/E0N5xnCon+h
         vwdtI1nd5HoP66Ofi5SyeHX4wtNGzFYiKl9jn4PgOXaAAYJ6tAKDCwuMqnjHD6GL3JWV
         XfwnGHc/V1kQRGQOpKWqVDvB3To7WrXPEo91b+ol17hSFZ7314Zi2m9GuIeLF+Tmw0Hy
         Vg6YMv865Bwe0a4tnv0awEtEdNdlEhb5fFui7pcFpO9+KrNMnvyZa4ITqVIlzYGc8Wqe
         060g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183124; x=1798787924;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DpLrSO1TjytR8T7glPGJh4Tkqa59VIbR9sNfDYQr+XM=;
        b=kZHWxVmNZG6AB0PzI24srmNL90qjk+jOLM9lZIs2UmLHHFJLspV21PpZQqF45sb9rX
         SJbr/E8HGPBDa5iXqtCYDN5nBmqy4SAg+GtAh6DH8WAAlnuzF6Me7SwGCjOkX1gJ4N8Z
         0tziF3Llhxyh5Znev7/iXcJofm22bYlqzCpGvjYcDPqW1qhfqiw6+QbhJmyYREhhCAnr
         hWV2O3rtywaDLvGbh59jYZO/THO2piK2dJPRjOscxYwGdZkJV4Jav1FdhHC6u9Li53+u
         KPdW8a5NMunSjGhE+rKV1/xGFCOSvW+HVibQZJkVU7Yh2L5RJWbvXlihuQKnR7INPZ6S
         YuXg==
X-Forwarded-Encrypted: i=1; AL+hErHp03FFi205M1OxR370Sfqd811UuWkl4JmYRpmB25LyEMQ2jFU1F806BckCG4lR908X+EkuCl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLot4H/kDsGzZjkVLSKzlb6FPFqk7QeNccBoh5tS/2pC1mMRHC
	oB3EL8hczyiKrM8MiJqJAOyoviAMUrjc8kh73VAl/e1W24EO3IRwn7cT
X-Gm-Gg: AZFdTZdL6YtVrJFzCeefnTtKR4mppP+Jx5aqVKge25ibq6aYmmt5G0qwGkjdXXwWgdf
	squzcSzA2fc5l61qmz0KYa6lUg4YSYsXAhHUSVj+k3iRJ0Gxp7Ucyaf8PlX6krDvzbQ43ggKNl5
	W0kBO1reN1mSH2WwAB9/WlusOC5QSc/SmAHhkNZUIs/0XZa+JIxXc21HdqvVeCfLbS5X6wwVKsH
	vYv0YdVt7jL2ozbYX5Rj6Dt0p6sIBb+K0u1ESxHld4e5AwvS6/0rpwAYklnq1o/jsWzBWPZ8aoX
	225aYDb1nJjoVG3TdjSTid+QrX8+SgLI0aQkarQwDUq7Husph39OENzHDqzG6MfyWpciMKTKy6D
	lY6mjENVTLptq54Ecd6/GdzWJ0yyrnwov3RGe+gbKYn4DFybhF1tSkzoeemK89/O0p061Wa21eN
	fzWQLXGSmMf5XoJ5GV1a8ELNBTwc+KHhPLV/OzXsCpjAZdr+Qssw/FfoXQg/tm2eL8bHn79JR6T
	Z98u5beOAN5hWrdTTwTHYor5yX8n833y9ae2EUfzks4F07P3UudQBYF4BdgqqwapCJK/TdWul06
	GxZJXB6PC5/x8Mgtqw8R0nRRkPW4n5BoVqCsosE2eImiApzlg5tK8JTJ533okpY1xcstWB/jbFA
	+YQXWwtKVoMwaJ+804Oy9Dlmh4oPxi46njqZ/xFSZ155Hb72Hi1TqUR4rVtd9oTxHMw==
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr4423581eec.0.1798183124291;
        Thu, 24 Dec 2026 23:18:44 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm12438174eec.2.2026.12.24.23.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:18:43 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Frank Li <frank.li@nxp.com>,
 Shenwei Wang <shenwei.wang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v5 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Date: Fri, 25 Dec 2026 15:18:30 +0800
Message-ID: <179818311077.1313681.9363268275570778317@gmail.com>
In-Reply-To: <179808828851.179043.4255329153767639188@kernel.org>
References: <20261222015624.1526804-1-shunsheng1218@gmail.com>
 <20261222015624.1526804-3-shunsheng1218@gmail.com>
 <179808828851.179043.4255329153767639188@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Thanks for the review.  Inline responses below, plus three hardware
confirmation questions for Wei before sending v6.

On Thu, Dec 24, 2026 at 04:58:08AM +0000, netdev-bot+sashiko@kernel.org wrote:
> > +static void fec_ptp_disarm_tcsr(struct fec_enet_private *fep, uint channel)
> > +{
> > +	u32 val;
> > +
> > +	/* TMODE updates are synchronized to the 1588 clock domain. */
> > +	do {
> > +		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(channel));
> > +		val = readl(fep->hwp + FEC_TCSR(channel));
> > +	} while (val & FEC_T_TMODE_MASK);
> > +}
>
> [Severity: Medium]
>
> Can this loop spin forever with interrupts disabled?
> [...]
> The WoL branch of fec_suspend() looks like the most exposed case:
>
> fec_suspend()
>     fec_stop()
>         fec_ptp_restore_state()       /* can re-arm PPS, TMODE != 0 */
>     fec_enet_stop_mode(fep, true)     /* asserts IPG_STOP */
>     fec_enet_clk_enable(ndev, false)
>         fec_ptp_clock_off()
>             fec_ptp_disarm_tcsr()     /* TCSR write + TMODE poll */
>
> Before this patch, nothing on this path touched ENET registers after
> stop mode was entered. If the 1588 synchronizer does not advance in
> that state, would the CPU hang here with local IRQs off and rtnl held?
> [...]
> The remove path has a similar window. fec_drv_remove() calls
> fec_ptp_stop() before unregister_netdev() and without rtnl. A
> concurrent fec_restart() from adjust_link could then rewrite
> ECNTRL/EN1588 outside tmreg_lock while this poll is running.
>
> Would a bounded poll, such as readl_poll_timeout_atomic() with a short
> timeout and a dev_warn() on expiry, be safer here? Alternatively, could
> the WoL suspend path disarm TCSR before fec_enet_stop_mode(fep, true)?

I do not want to add a speculative timeout-and-dev_warn() path: during
v3/v4 review Wei noted that TMODE synchronization normally settles in a
few 1588 cycles and advised against adding dead timeout code, and
continuing to gate clk_ptp with TCSR still armed would not be safe
without defined error handling.

On the fec_drv_remove() vs adjust_link path, the source-level audit
does not identify a direct software lock-order deadlock (fec_restart()
and fec_stop() restore FEC_ECR_EN1588 without acquiring tmreg_lock in
between and do not gate clk_ptp/clk_ipg/clk_ahb).  However,
fec_restart() and fec_stop() re-enable FEC_ATIME_CTRL
(FEC_T_CTRL_ENABLE) in fec_ptp_start_cyclecounter(), which acquires
tmreg_lock, so completion of the TMODE synchronization also depends on
hardware behavior during controller reconfiguration, which still needs
confirmation.

Because my simulated QEMU harness cannot verify physical i.MX
cross-clock-domain behavior across these call sites, Wei, could you
please confirm three hardware details before I send v6?

1. In fec_suspend() with WoL enabled, fec_stop() sets FEC_ECR_SLEEP and
   fec_enet_stop_mode(fep, true) asserts IPG_STOP before
   fec_enet_clk_enable(ndev, false) runs.  While clk_ptp, clk_ipg, and
   clk_ahb are still enabled at that point, does the 1588 clock-domain
   synchronizer still complete a TMODE=0 write and read back 0?  Or
   should the WoL suspend path disarm FEC_TCSR before
   fec_enet_stop_mode(fep, true)?
2. On the fec_ptp_init() ptp_clock_register() error path (and
   fec_probe() failed_init before fec_restart() sets FEC_ECR_EN1588),
   does FEC_TCSR TMODE synchronization require FEC_ECR_EN1588 in
   FEC_ECNTRL, or only clk_ptp (and FEC_ATIME_CTRL enable)?
3. During a concurrent controller reset/reconfiguration
   (fec_ctrl_reset() -> fec_restart()/fec_stop() racing with
   fec_ptp_stop() in fec_drv_remove()), does FEC_TCSR TMODE
   synchronization depend on FEC_ATIME_CTRL (FEC_T_CTRL_ENABLE) being
   re-initialized by fec_ptp_start_cyclecounter() (which takes
   tmreg_lock), or does TMODE still clear to 0 while clk_ptp is on?

If all three hardware preconditions hold, I will keep the TMODE-only
helper and document the confirmed preconditions; otherwise I will
adjust the call-site ordering or serialization per your guidance before
sending v6.

> >  void fec_ptp_stop(struct platform_device *pdev)
> >  {
> >  	struct net_device *ndev = platform_get_drvdata(pdev);
> >  	struct fec_enet_private *fep = netdev_priv(ndev);
> >
> >  	cancel_delayed_work_sync(&fep->time_keep);
> > +	fec_ptp_stop_outputs(fep);
> >  	if (fep->ptp_clock)
> >  		ptp_clock_unregister(fep->ptp_clock);
> >  }
>
> [Severity: High]
>
> This is a pre-existing issue and was not introduced by this patch. The
> PTP teardown still seems to have use-after-free windows that the new
> lock-serialized stop path does not close.

This series addresses PTP channel state and clock-off register access.
The broader PHC, IRQ and netdev lifetime synchronization remains a
separate issue, as agreed in the previous review [1].

[1] https://lore.kernel.org/all/AS4PR04MB9338186FE9722C04EA90955088592@AS4PR04MB9338.eurprd04.prod.outlook.com/

> > +	spin_lock(&fep->tmreg_lock);
> > +	if (!fep->ptp_clk_on)
> > +		goto unlock;
> >
> >  	val = readl(fep->hwp + FEC_TCSR(channel));
>
> [Severity: Medium]
> Should this check also test fep->ptp_present?
> [...]
> Because fec_pps_interrupt() only looks at ptp_clk_on, which is still
> true for most of the fec_probe() unwind [...] a PPS interrupt arriving
> between disabling clk_ipg and fec_enet_clk_enable(ndev, false) reads
> FEC_TCSR with clk_ipg and clk_ahb already off.

Good catch -- this is legitimate.  In v6 I will check
`if (!fep->ptp_clk_on || !fep->ptp_present) goto unlock;` in
fec_pps_interrupt(), and initialize `fep->ptp_present = true` before
devm_request_irq() (resetting it to false if devm_request_irq() fails)
so there is no race between IRQ registration and ptp_present setup
without adding a spinlock in fec_ptp_init().

I will also include the two Low fixes in v6:
- Patch 2/3: check fep->ptp_clk_on under fep->tmreg_lock on the
  ppb == 0 early-return path in fec_ptp_adjfine() so
  ptp_clock_adjtime() does not overwrite ptp->dialed_frequency while
  the PTP clock is off (flagged on Dec 23 [2]).
- Patch 1/3: drop fep->tmreg_lock before calling dev_err() on the
  !fep->ptp_clk_on path in fec_ptp_enable() (flagged on Dec 24 [3]).

Because patches 1/3 and 2/3 change C code, I will drop Wei's
Reviewed-by from those two patches in v6 and retain it on unchanged
patch 3/3.  I will hold v6 until Wei confirms the three hardware
questions above.

[2] https://lore.kernel.org/all/sashiko-outbox-285246@kernel.org/
[3] https://lore.kernel.org/all/179808828725.179043.13653388280271497029@kernel.org/

Thanks,
Yaohan

pw-bot: cr
