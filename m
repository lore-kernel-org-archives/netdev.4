Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084664;
	b=owo+SbcqhZKb2ZiKFLgSsgfh4J7b8iz7StfXBikvn9PLPxHY9hoaJf9+DTBMwB6p4HKU
	 sYsoFFu4u3ClDMxw091sNq6ex96+1MNlok/BOBUfuRRbBosCbTdmRXrz1aGaNaRjWwYMe
	 DIhANIvPmKejlbhXqEClaaEtO5eCjmzMgn5DOIk4qN8Z/H/2X8lWSP9odYTo2tDtxh2p/
	 u9g+9+RzTprDTPv3RyOqApdOCWThkFPouxCCdHwjkze1dwmxCX2VhXeyQwZNIJcoo2A8F
	 7EAHy9lfcvIKl7L5BY3ws9VvPm1Qie92r6pXck/LfGyrzLxFRc3vxznyzN3MTYfSAUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084664;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KcdspzbCfLx93COSAqfU5OQp5be/o2g6W9vEK70hl40=;
	b=R1Reqmz7KL+wEGT5z0k9QBtesV0hEaDTRd3EYGpo7ppsGrUNhLJHMep975RsihoSP+u4
	 wxsPLP5oP67ki0FY7yTlTaHTFQG4pyL+8gL/yDV2qGYvsd9499BChHcSCiA1b/9dczIUe
	 NwtLK7rODCvZACMyEUgk8buZQG3V4zzomAmdJZHvYIFmb1dt23iGaSUmOGHH4HTSaY/su
	 6gjVv+h6doZSIj5jLc6nEuySzeLCoiqTjrLwXYv6bKdZh1Rts7wigcQboZ8mELXU2y/WN
	 xVuSnwTUCTTw3Z6SzGJgerOQLRV4YZc0t51IekS+b/lApNwoGY/uhpXEZbiKkSLFwxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXC4ClJU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FED606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 14:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXC4ClJU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D980F1F01562;
	Sat, 12 Dec 2026 14:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084663;
	bh=KcdspzbCfLx93COSAqfU5OQp5be/o2g6W9vEK70hl40=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TXC4ClJUYtbpoO4tmkkvSIz+GGaezFAT7Bw96s3G2W8kyScDKfx0j6y9Zp2HCdTC3
	 5LP27WZzD0H1TJLSMauFlh5r6JBffv7pBSptz3U+7jECw94NvifVTJlCwEawXg/jX+
	 uh1i0ixXVdFH7A2/g9XFnu6EgeYGk84eTfAJyKwTzpTaZDSBuxahzV0HAO7ZvJtudq
	 aIIFwDp9I1JvM2Vdd/huiVmdXsG0sjbFS9Ehh/F4H4w4NmVZOi4AgCq7B0A8058ItT
	 UphxsS4fnePIxc+zowj67HqVeSdLAK/juV9THsi3FEjEv2OKOVyXY0cmza8w29/Fsy
	 6nY0XQ3fULwdQ==
Subject:
 Re: [PATCH v3 01/11] net/xsc: add Yunsilicon XSC ethernet PCI driver skeleton
From: netdev-bot+sashiko@kernel.org
To: tianx@yunsilicon.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, leon@kernel.org,
 huangjunxian6@hisilicon.com, weihg@yunsilicon.com, netdev@vger.kernel.org,
 kerneljasonxing@gmail.com
Date: Sat, 12 Dec 2026 14:11:02 +0000
Message-ID: <179708466236.3148.12238239895784396353@kernel.org>
In-Reply-To: <20261208120454.692010-2-tianx@yunsilicon.com>
References: <20261208120454.692010-2-tianx@yunsilicon.com>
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

- [Medium] xsc_pci_init() in
  drivers/net/ethernet/yunsilicon/xsc/pci/main.c turns on PCI bus…

--

net/xsc: add Yunsilicon XSC ethernet PCI driver skeleton

This commit adds a skeleton PCI driver for Yunsilicon XSC ethernet
devices. At probe it enables the PCI function, requests and maps BAR 0,
enables bus mastering and sets a 64-bit DMA mask. At remove it tears
that state back down.

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> new file mode 100644
> index 0000000000000..5686fe595c035
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> @@ -0,0 +1,146 @@

[ ... ]

> +static int xsc_pci_init(struct xsc_core_device *xdev)
> +{

[ ... ]

> +	err = pci_request_region(pdev, bar_num, KBUILD_MODNAME);
> +	if (err) {
> +		pci_err(pdev, "failed to request %s pci_region=%d: err=%d\n",
> +			KBUILD_MODNAME, bar_num, err);
> +		goto err_disable;
> +	}
> +
> +	pci_set_master(pdev);

[Severity: Medium]
Is it safe to turn on bus mastering in xsc_pci_init() before the function
has been reset or its DMA ring registers have been reprogrammed? Nothing in
this patch does DMA, but the device can bus-master as soon as
pci_request_region() returns.

The device keeps ring base addresses and producer/consumer indices in BAR
registers. xsc_reg.h defines them as CMDQM_HOST_REQ_BUF_BASE_{H,L},
CMDQM_HOST_RSP_BUF_BASE_{H,L}, CMDQM_HOST_RSP_PID and CMDQM_HOST_RSP_CID.
Later patches in the series show that this state survives an unbind and
reload, or a kexec:

  - xsc_cmd_init() reads the existing PID/CID back from hardware.

  - xsc_cmd_handle_rsp_before_reload() handles a response PID that is
    already ahead of the CID at load time:

	rsp_pid = xsc_get_cmdq_rsp_pid(xdev) & XSC_CMDQ_INDEX_MASK;
	rsp_cid = xsc_get_cmdq_rsp_cid(xdev) & XSC_CMDQ_INDEX_MASK;
	if (rsp_pid == rsp_cid)
		return;

  - A comment in xsc_cmd_cleanup() says firmware can still DMA a late
    response for a timed-out command.

At the end of the series, xsc_pci_init() still runs in this order:

  pci_set_master()
  pci_save_state()
  xsc_cmd_init()                 <- reprograms the cmdq ring addresses
  xsc_cmd_version_check()
  xsc_cmd_query_hca_cap()
  xsc_reset_function_resource()  <- firmware function reset

The driver also has no .shutdown callback. On kexec,
pci_device_shutdown() only clears Bus Master Enable and leaves the old
ring addresses programmed.

Suppose the device holds or retries a pending DMA write, such as a late
cmdq response or EQ/CQ/RX traffic from the previous instance. Could that
write reach the old physical addresses once the new probe sets bus
mastering again? The new kernel may already have reused that memory. The
source can't show whether this hardware actually holds or retries a
blocked write.

Would it help to move pci_set_master() after the rings are reprogrammed
and the function is reset? Another option would be a .shutdown handler
that quiesces the device.

Separately, the commit message says probe will:

  "enable the device, reserve and map its BAR, and set the 64-bit DMA
  mask"

It doesn't mention that probe also enables bus mastering. It also calls
pci_save_state(), which can fail probe, and xsc_set_dma_caps() caps the
DMA segment size at SZ_2G. Should the commit message mention these as
well?

> +
> +	err = xsc_set_dma_caps(pdev);
> +	if (err) {
> +		pci_err(pdev, "failed to set DMA capabilities mask: err=%d\n",
> +			err);
> +		goto err_release_region;
> +	}
> +
> +	bar_base = pci_ioremap_bar(pdev, bar_num);
> +	if (!bar_base) {
> +		pci_err(pdev, "failed to ioremap %s bar%d\n", KBUILD_MODNAME,
> +			bar_num);
> +		err = -ENOMEM;
> +		goto err_release_region;
> +	}
> +
> +	err = pci_save_state(pdev);
> +	if (err) {
> +		pci_err(pdev, "pci_save_state failed: err=%d\n", err);
> +		goto err_io_unmap;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120454.692010-1-tianx%40yunsilicon.com
