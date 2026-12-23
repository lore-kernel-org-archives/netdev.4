Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067652;
	b=O5UbQHke1/Hh7CxAU8NJuAi/3jVLuaHTr2VXB6Xp8d8y6gaxsB5La6/jW26vga6wr3g1
	 7QSAZIqZsQhFCtn+oh8R+COa++jKkhpm7XAcVTbrMurey5vlnAB6SR1cSC+o2vh30k0AA
	 dICixWsCr5bjY6aLf/ff4ylOLXAl1UC2fiGn7w/55z94GWIM70dOkNHrR60tyeA/J5vWW
	 Gm7aT/vboGR9W0ff5VahH8vvDAGXajLzr8UJbP0o3ps6/PVb3y/w+I/VI5Kvc3qGs9OgV
	 fAhcNiy+oSiRuBYSt5u2yPncpAzekjuhVkwZmxAb2/WwAfEWx/yxZzjfxN+mBQKhotg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067652;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1Q+ycKJiK2kztjOkmXQv56vvZHf3WPjmlSIdV7PtPi4=;
	b=HglSXLpmveL0dKtSjRihwNZHXHovpH48Z941nwW/R5D1inJiRIww1R9Mc7ugS07NcGtJ
	 7BOfPAWVNUxfImndwNXt8Z0B5vt39Gnj2/3r0FpPZBTBBpe5a5DuHLGnUpssei/Ph+SV2
	 tmoT4EnU8OcX2gNGUNaptQZJmt12p5gO0YWUA6A1Zy/OCEf8lZTcfPBzM2fv4/ZxI06Rk
	 ZMs6GVns+IJiMJ8J8VTHxOHGrpHvgCnSLU7Wd/8pPnabdg6bP1lMS2BkqXgYDwEYWp3Yx
	 qn659GYzohIKup/JR1+lFKuma8k1gqseTryZMuHsXSZRopnvBwy6k/KZaWyO4CSsfkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgO2uvfD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7F8606A339
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 23:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgO2uvfD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192651F000D9;
	Wed, 23 Dec 2026 23:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067652;
	bh=1Q+ycKJiK2kztjOkmXQv56vvZHf3WPjmlSIdV7PtPi4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YgO2uvfDY5+mzXOr1Nbw/OwzmrWhdNITa3uCZV20HkgW1AOOe2dyvmowlWp5i5zMX
	 6z0py1whTM+h4AanhDm+jMs78rUbR7J9Qz7zXAiRbygFcXCf+VwHHHCLc1Ld+Cdt4p
	 HKhPAAIXXnDcgU0sGI65c+oVa7graRiH+gt+pkh5t3+HrqmXbUMnAtm5aF3RTxnEyu
	 8jSugMtLDRbYGGTZ/MIX7fBekjoFB2TyOMX+tQaaBkkLjHSMJ19UL4JJXEhgZ7kGo6
	 Z4FNH8v1mcq0neagWCJYXFL69u6SLLfCHAMmM18RwR14Oc/hqnqpb1W7Fl2VWXxqhq
	 Lkq5l0QhW5DHQ==
Subject: Re: [PATCH] net: ti: cpts: use ordered writel()/readl() inside PTP
 timestamp bracket
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
 edumazet@kernel.org, kuba@kernel.org
Date: Wed, 23 Dec 2026 23:14:11 +0000
Message-ID: <179806765159.179043.14123306612685962459@kernel.org>
In-Reply-To: <179782992659.3852368.2268221009196513587@otcaix.iscas.ac.cn>
References: <179782992659.3852368.2268221009196513587@otcaix.iscas.ac.cn>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Switching the TS_PUSH write in cpts_update_cur_time() from
  writel_relaxed() to writel() puts a heavy write barrier inside the…
- [Low] The commit message does not say what goes wrong.
- [Low] The commit message contains text that does not belong in a kernel
  commit: markdown code fences, an 'Affected Location: Repository:…
- [Low] The patch presents itself as fixing a defect in the gettimex64
  timestamp bracket of cpts_update_cur_time() but has no Fixes: tag.
- [Low] cpts.c defines its own register accessors, '#define
  cpts_read32(c, r) readl_relaxed(&c->reg->r)' and '#define…

--

net: ti: cpts: use ordered writel()/readl() inside PTP timestamp bracket

This patch changes the TS_PUSH write and readback in cpts_update_cur_time()
to use writel()/readl() instead of the relaxed cpts_write32()/cpts_read32()
helpers. Both accesses sit between ptp_read_system_prets() and
ptp_read_system_postts(), so the system timestamps for gettimex64 are now
ordered against them.

> Analysis:
> relaxed-MMIO bracketing defect in `drivers/net/ethernet/ti/cpts.c:200-203` (`cpts_update_cur_time`).

[Severity: Low]
Could the changelog explain what actually goes wrong here? This line
describes the change, not a problem.

It doesn't name a memory ordering rule, an architecture, or a symptom users
would see. One example would be PTP_SYS_OFFSET_EXTENDED returning a PHC
sample outside the [pre_sts, post_sts] window.

It also doesn't say which of the two accessor changes matters. The readl()
change has a plausible reason: its trailing read barrier makes the TS_PUSH
readback complete before ptp_read_system_postts() samples the system clock.

The writel() change only adds a leading write barrier between
ptp_read_system_prets() and the TS_PUSH store. Nothing in the message
explains why that is needed.

> Verification:
> Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

The message also says that neither a build nor a hardware test was done.
Has the problem been seen on any CPSW/CPTS platform (AM335x, AM437x, DRA7,
Keystone)? Has this patch been shown to improve anything there?

> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `drivers/net/ethernet/ti/cpts.c:200`

[Severity: Low]
This isn't a bug, but several parts of this changelog don't belong in a
kernel commit:

- the markdown code fences
- the Affected Location block
- the copy of the unpatched code
- the Verification disclaimer

The quoted version also looks wrong. At this revision the top level
Makefile has:

VERSION = 7
PATCHLEVEL = 4
EXTRAVERSION = -rc7

That is 7.4-rc7, not v7.3-rc7.

The subject also has no target tree prefix (net or net-next).

> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
Should this have a Fixes: tag? The prets/postts bracket around the TS_PUSH
readback was added by:

commit 856e59ab7e6d3c ("net: ethernet: ti: cpts: switch to use new .gettimex64() interface")

The relaxed TS_PUSH write is older (e66dccced0cfd5). The bracket whose
ordering this patch changes has only existed since 856e59ab7e6d3c. Without
the tag, stable maintainers can't tell which kernels are affected.

> diff --git a/drivers/net/ethernet/ti/cpts.c b/drivers/net/ethernet/ti/cpts.c
> index bf4d6654daa1b..1517667108559 100644
> --- a/drivers/net/ethernet/ti/cpts.c
> +++ b/drivers/net/ethernet/ti/cpts.c
> @@ -198,8 +198,8 @@ static void cpts_update_cur_time(struct cpts *cpts, int match,
>  	/* use spin_lock_irqsave() here as it has to run very fast */
>  	spin_lock_irqsave(&cpts->lock, flags);
>  	ptp_read_system_prets(sts);
> -	cpts_write32(cpts, TS_PUSH, ts_push);
> -	cpts_read32(cpts, ts_push);
> +	writel(TS_PUSH, &cpts->reg->ts_push);

[Severity: Medium]
Does this writel() widen and bias the gettimex64 window on the SoCs this
driver runs on?

On ARM32, writel() issues its barrier before the store:

arch/arm/include/asm/io.h:
#define writel(v,c)		({ __iowmb(); writel_relaxed(v,c); })

__iowmb() is wmb(). With CONFIG_ARM_HEAVY_MB, wmb() is dsb(st) followed by
arm_heavy_mb():

arch/arm/mm/flush.c:arm_heavy_mb() {
	...
	if (outer_cache.sync)
		outer_cache.sync();
#endif
	if (soc_mb)
		soc_mb();
}

OMAP4, OMAP5 and DRA7 select OMAP_INTERCONNECT_BARRIER, which selects
ARM_HEAVY_MB. On those parts, omap_barriers_init() installs omap4_mb as
soc_mb:

arch/arm/mach-omap2/omap4-common.c:
static void omap4_mb(void)
{
	if (dram_sync)
		writel_relaxed(0, dram_sync);
}

On parts with a PL310 L2, such as AM437x, outer_cache.sync() runs as well.

So each PTP_SYS_OFFSET_EXTENDED sample now goes through:

cpts_ptp_gettimeex()
  cpts_update_cur_time(cpts, CPTS_EV_PUSH, sts)
    ptp_read_system_prets()
    writel()
      wmb() -> dsb(st) + arm_heavy_mb()
        outer_cache.sync() / omap4_mb()
      TS_PUSH store (latches the PHC)

All of that runs after the pre timestamp and before the store that latches
the PHC.

Commit 856e59ab7e6d3c says the window should cover only the time the TS_PUSH
write takes to reach the hardware. With the extra delay before the latch,
wouldn't the (pre + post) / 2 midpoint that phc2sys style consumers use be
off by about half the barrier latency? Nobody has measured the added
latency on hardware.

wmb() orders stores only. The L2 sync and the DRAM sync write add no
ordering this bracket needs. The readl() change alone already makes the
readback complete before ptp_read_system_postts().

Would it be enough to keep the relaxed write and only switch the readback to
readl()?

> +	(void)readl(&cpts->reg->ts_push);

[Severity: Low]
This isn't a bug, but this is now the only register access in cpts.c that
doesn't use the file's helpers:

#define cpts_read32(c, r)	readl_relaxed(&c->reg->r)
#define cpts_write32(c, v, r)	writel_relaxed(v, &c->reg->r)

There is no ordered helper and no comment explaining why this site needs
ordered accessors. A later cleanup that routes all register access back
through cpts_read32()/cpts_write32() could quietly make it relaxed again.

For comparison, am65-cpts.c defines am65_cpts_write32() and
am65_cpts_read32() as wrappers around writel() and readl().

>  	ptp_read_system_postts(sts);
>  	spin_unlock_irqrestore(&cpts->lock, flags);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179782992659.3852368.2268221009196513587%40otcaix.iscas.ac.cn
