Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632450;
	b=u3Gxw2MmlJrH5khrDitIXldCo44+uPTEHpjZbpPElnfYIpj1oiaiPMxCqH7Cv3bm1UmG
	 E4FyFiXccNEJfMrWgIaPVEsQRxo81VZwkvqclqmcjSWOEpXsAETsSBex6yoDmiOXCKkHm
	 HCjDCODW7Qlko1ziQne7cXlIMCiilMjzESyiTmEK/3FLfLvBzn6MXTuzniNOBpgYAKiSx
	 W3enCf9pbKvpqPeHeFnt6iLQfxwIpRiQK4QSM3OrU11RersqgyGLZ/J0i9eXfL8UoXv9B
	 Ro59T4puQ0+G4MWYClqzbSr54rJVfFXavsFoxBjJ/OYtySDOsLb2DibINh6a2s94Qqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632450;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rJi1hhmd9U9pJ1DCVyiLLLh4hNOHatYSpzVOTFymf60=;
	b=4ZoDmaJxGclUnpeBtEwz7whyMEOlAif+/djXYQc3sazJNcFDglnTG/gig5stZmSHg3Gd
	 osURThxyqMCW2IgGHzGE3oRsf3u1lWDWxdZ+xWchzG6KGRzZlAtUh2U1MAxpFaMMf9Eyv
	 VRRuosN5P9Z3ySJw2F4EZnIbCNm+ug8+J7fBcsnTva7+YT18TrnG0h3w1XLzQOWB/tNa2
	 6uqVtdAMysJWjNmek5V4Ql9VrkXIfi2rGdpjuQTevPwWbMWHX9tSERkbrWM9hKiiIaLSF
	 IXOc+hxASbUhJJ7gtRFcXVrpbdfFnFblS1to6Z3upHFxjYoUAXtnir5h2AmR+RKvl9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMFwx6f4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519AB606A688
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMFwx6f4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83BA1F000D9;
	Wed, 30 Dec 2026 12:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632449;
	bh=rJi1hhmd9U9pJ1DCVyiLLLh4hNOHatYSpzVOTFymf60=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iMFwx6f4+IlUeoGlVleLwJzLl+SppADFih1OxRabPOvXsICeHFqRIG8+noXbO0yO3
	 DApBKWD6QO+OLH85JkvNVaRHpCIQAmTk4LsqsT50y7tKILrpP3GU3VQm77AgrR3Ukw
	 vEIWDhJG+WSksXyd8uMg1FKDyp6jV8NtnB+wVl8dO+UD1BNrUzDRLvErKXOi1Ebm6o
	 E/IFfGfO8HcauzBL5lsJtDQkgIJRQpi09JkGTCEGrf/K4u2pzCbPNTgqGnkDebkvdg
	 FHHSKComnYD0YV/ImwJpI2HANP4KuDRFk4xihvOjveVUMRk+korarcWAVdL8eSSoZG
	 KzPzaepfG/RPg==
Subject:
 Re: [PATCH net 2/3] net: hns3: fill system timestamps in hclge_ptp_gettimex()
From: netdev-bot+sashiko@kernel.org
To: saeedb@amazon.com
Cc: richardcochran@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, mlichvar@redhat.com, shenjian15@huawei.com,
 shaojijie@huawei.com, tanhuazhong@huawei.com, moyufeng@huawei.com,
 huangguangbin2@huawei.com, andrei.botila@oss.nxp.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, radu-nicolae.pirea@oss.nxp.com, akiyano@amazon.com,
 amitbern@amazon.com
Date: Wed, 30 Dec 2026 12:07:28 +0000
Message-ID: <179863244841.2435140.904514441965082222@kernel.org>
In-Reply-To: <20261226114652.3854815-3-saeedb@amazon.com>
References: <20261226114652.3854815-3-saeedb@amazon.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In hclge_ptp_gettimex()
  (drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c:141-145),…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but when
  hclge_ptp_init() fails during a reset, its error path…

--

net: hns3: fill system timestamps in hclge_ptp_gettimex()

This commit makes hclge_ptp_gettimex() fill in the system timestamps
requested through its sts argument, so that PTP_SYS_OFFSET_EXTENDED has valid
values to return. It calls ptp_read_system_prets() before and
ptp_read_system_postts() after the three reads of the PTP time registers.

> diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c
> index d9b3641f55e6c..953aa89e068ce 100644
> --- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c
> +++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c
> @@ -138,9 +138,11 @@ static int hclge_ptp_gettimex(struct ptp_clock_info *ptp, struct timespec64 *ts,
>  	u64 ns;
>  
>  	spin_lock_irqsave(&hdev->ptp->lock, flags);
> +	ptp_read_system_prets(sts);
>  	ns = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_NSEC_REG);
>  	hi = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_SEC_H_REG);
>  	lo = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_SEC_L_REG);
> +	ptp_read_system_postts(sts);

[Severity: Medium]
Should ptp_read_system_postts(sts) in hclge_ptp_gettimex() come directly after
the HCLGE_PTP_CUR_TIME_NSEC_REG read instead of after all three reads?

The gettimex64 kernel-doc in include/linux/ptp_clock_kernel.h says:

 *               the system clock. The first reading is made right before
 *               reading the lowest bits of the PHC timestamp and the second
 *               reading immediately follows that.

The lowest bits come from the NSEC register, which is read first. The SEC_H
and SEC_L reads then fall inside the pre/post window after the nanoseconds
have already been sampled.

ptp_sys_offset_extended() exports the pre, device and post times to user space
as a triple. If user space takes the midpoint of pre and post, wouldn't that
midpoint be late by roughly one MMIO round trip on every sample, always in the
same direction?

The commit message says the bracket covers all three reads because they are
not known to be atomic in hardware. A non-atomic read could give a wrong
seconds value, but the wider bracket doesn't detect or repair that.

Would something like this work instead?

	ptp_read_system_prets(sts);
	ns = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_NSEC_REG);
	ptp_read_system_postts(sts);
	hi = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_SEC_H_REG);
	lo = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_SEC_L_REG);

If a re-read is added later to handle rollover, both system timestamps would
need to be retaken around the repeated NSEC read.

>  	spin_unlock_irqrestore(&hdev->ptp->lock, flags);
>  
>  	ns += (((u64)hi) << HCLGE_PTP_SEC_H_OFFSET | lo) * NSEC_PER_SEC;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
hdev->ptp be dereferenced while NULL after hclge_ptp_init() fails during a
reset?

hclge_reset_ae_dev() in hclge_main.c calls hclge_ptp_init() again while
hdev->ptp is live and HCLGE_STATE_PTP_EN is still set from probe. If a
firmware command fails there, for example with -EBUSY because a second reset
arrived and disabled the command queue, the error path in hclge_ptp.c does:

out:
	hclge_ptp_destroy_clock(hdev);

	return ret;

hclge_ptp_destroy_clock() frees hdev->ptp and sets it to NULL, but nothing on
this path clears HCLGE_STATE_PTP_EN or HCLGE_STATE_PTP_TX_HANDLING.

A later hclge_ptp_get_ts_info() call would then pass its HCLGE_STATE_PTP_EN
check and reach:

	if (hdev->ptp->clock)
		info->phc_index = ptp_clock_index(hdev->ptp->clock);

hclge_ptp_get_cfg() and hclge_ptp_set_cfg() rely on the same check. The
get_ts_info path is reachable through ETHTOOL_GET_TS_INFO, which doesn't
require CAP_NET_ADMIN.

If a TX timestamp was pending when the reset failed, could the same work item
also hit this?

hclge_service_task()
  hclge_reset_service_task()
    ... hclge_ptp_init() fails, hdev->ptp = NULL
  hclge_ptp_service_task()
    time_is_before_jiffies(hdev->ptp->tx_start + HZ)

In that case, is the reference held in ptp->tx_skb leaked as well?
hclge_ptp_uninit() frees tx_skb, but the hclge_ptp_init() error path does not,
and a later hclge_ptp_uninit() returns early once hdev->ptp is NULL.

Could the error path do the same cleanup as hclge_ptp_uninit(), clearing both
state bits and freeing tx_skb before destroying the clock?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226114652.3854815-1-saeedb%40amazon.com
