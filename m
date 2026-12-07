Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664973;
	b=3cSCwYnUKqtlbWSrV0A6wSDlnNUuKMO+MKdf+snu45lbZ05kabtmNCG1HDkBmLg5yPmt
	 wgtWxCZWR3hJa5NQYSg6L63kJ5yBaRevEycRxtXM8iLeDq7+usTASB8j4/P9C+jMkidAq
	 qEBMR6xO9EJKDl4+egmxnY7n8C/7lSqZa7Rtmw8jjHwle4UUWT/cGe61puL2uUxVbTPhg
	 eqNscMoOvlcz2vgm/8Ux4dmDcP6wF21/YK4bYM7cHFF7l+shLKNr/YfPfGlRcPSvXYvkl
	 54ez+0IzkZsxbvXaWNFyfgBrs6LnIrnxT9qi6SpGWwhLo7fogHWxVWIGeOLUqOLXksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Lbyrb7Ddo+EkyVdS2kf3uj+0Yc8oUOxmrvkMgU3dgb4=;
	b=44RHqdxmh2D2ygzdIWCVu8tFSNsGgHwFnUMAijY5RGZ7KfprgdCImpeON9zrOFxUiqnJ
	 RlGBppsZybI6ZA8raDba1/nyNQJWfExvUpQczPQ2eGQ5d0LXg7NVOVduWNCYBIHdzF2Yq
	 D31Roykp4HuW3g69gB5ve+8qatBSazyegVPkTV5uJR14oOShX7MnVMEbphZwVXxiuLH16
	 g7oKMB3hTf3EsG+kwLgwNxrCUTYfdsS2wnLWXCAHINvFjfzjKz+4mSbL5vgMpc7xo5BvX
	 FS7QF836/bhoS+O730NdIWxpnBH1m5OFsAhhAeJfxYXtCDWsMdKcvbvhQ1KVSWPu2Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8icMG3b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97068606A322
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8icMG3b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37B01F00936;
	Mon,  7 Dec 2026 17:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664973;
	bh=Lbyrb7Ddo+EkyVdS2kf3uj+0Yc8oUOxmrvkMgU3dgb4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b8icMG3bqwemseN+0Qyf0M5GFBOddo86vEtuexvs31+pHrh7uM6xvF/GmFp954zQo
	 eHX7ouiX29ChzDFYMjZ2BkfZDxNYV7mJbuqNdqE6KlBeyuLkQjqaTiabISe6mu3rZg
	 hS5rG2m1knXFuiKMDssuAupriUzli20rfClc2dTSETukamoBMy0ddy2JPOPwK8w59O
	 d+PfX3goGLaGEYmbBXCRDh49FqbKDe2bA7Hbzm4H2l+iMbczXTpVBXYCFIaDFQPkbU
	 1ByOvYaqcFCbHjViTboWcVKDRv802Qv5lqKHqj68x3zUI7NJZfv/N6W7dAd7VpyUnc
	 HmMa6h3q63Nmw==
From: Simon Horman <horms@kernel.org>
To: ahmadexp@gmail.com
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	jiri@resnulli.us,
	kuba@kernel.org,
	milena.olech@intel.com,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	vadim.fedorenko@linux.dev
Subject: Re: [PATCH net v7 3/7] ptp: ocp: preserve timestamp routes on DPLL frequency changes
Date: Mon,  7 Dec 2026 17:35:54 +0000
Message-ID: <20261207173554.424102-1-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-timecard-driver-v7-3-ahmadexp@gmail.com>
References: <20261127-timecard-driver-v7-3-ahmadexp@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261127-timecard-driver-v7-0-ahmadexp@gmail.com?part=3
---
ptp: ocp: preserve timestamp routes on DPLL frequency changes

DPLL frequency set now programs the table's encoded selector value
instead of the table index, and keeps auxiliary input routes. A new
sma_lock mutex serializes the sysfs, PTP pin and DPLL paths that touch
SMA routing. Frequency readback now masks the enable bit and reports a
nominal frequency when the combined input routes agree.

Link: https://lore.kernel.org/r/179579808134.3135.14342336954222031404@kernel.org

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index 625a85b2dc7e5..3781f6582b7b7 100644
> --- a/drivers/ptp/ptp_ocp.c
> +++ b/drivers/ptp/ptp_ocp.c

[ ... ]

> @@ -5899,7 +5929,9 @@ static int ptp_ocp_dpll_frequency_get(const struct dpll_pin *pin,
>  	u32 val;
>  	int i;
>  
> +	guard(mutex)(&bp->sma_lock);
>  	val = bp->sma_op->get(bp, sma_nr + 1);
> +	val &= SMA_SELECT_MASK;
>  	tbl = bp->sma_op->tbl[sma->mode];
>  	for (i = 0; tbl[i].name; i++)
>  		if (val == tbl[i].value) {

[Severity: Low]
With the enable bit masked off, an enabled input with an empty selector
(0x8000 in the register) now matches the "10Mhz" entry, whose .value is
0x0000. Does that hold for every connector?

The sysfs code only treats an empty input selector as 10 MHz on SMA1:

sma1_show()
    return ptp_ocp_sma_show(bp, 1, buf, 0, 1);

sma2_show()
    return ptp_ocp_sma_show(bp, 2, buf, -1, 1);

SMA3 and SMA4 also pass -1. ptp_ocp_show_inputs() prints the default
name only in this case:

    if (!val && def_val >= 0) {

ptp_ocp_dpll_direction_set() calls ptp_ocp_sma_store_val(bp, 0, mode,
sma_nr + 1), which writes SMA_ENABLE alone into the input field.

After SMA2, SMA3 or SMA4 is switched to input through DPLL, would this
pin read back as a 10 MHz input while sysfs shows "IN:" with nothing
routed? Before this patch the unmasked 0x8000 matched no entry, and the
read returned -EINVAL.

The -EBUSY check in ptp_ocp_dpll_frequency_set() ("Some boards encode
10 MHz as an empty selector") also treats selector 0 as 10 MHz on all
connectors. The commit message says readback reports "the configured
nominal frequency", but neither path makes a per-connector distinction.

The only evidence that SMA2-4 lack a 10 MHz path is the default_in_val
values in the sysfs code, not firmware documentation. This is still the
same at the end of the series. The later patch only adds a special case
for disabled inputs.

[ ... ]

> @@ -5981,6 +6034,7 @@ ptp_ocp_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>  	 * ptp_ocp_register_resources(), so this sentinel cannot overwrite an
>  	 * adapter number the i2c notifier stores during registration.
>  	 */
> +	mutex_init(&bp->sma_lock);
>  	mutex_init(&bp->cpld_lock);
>  	spin_lock_init(&bp->cpld_adap_lock);
>  	bp->cpld_i2c_adap_nr = -1;

[Severity: Low]
The comment on this block says it comes "Before the first error path
that calls ptp_ocp_detach(), so mutex_destroy() runs on an initialised
mutex". However, ptp_ocp_detach() only does this:

    mutex_destroy(&bp->cpld_lock);

Should ptp_ocp_detach() also call mutex_destroy(&bp->sma_lock)?

The probe error paths after this point (out_dpll, out_dpll_put,
out_devlink, out) and ptp_ocp_remove() all reach devlink_free() without
destroying sma_lock. With CONFIG_DEBUG_MUTEXES, the debug checks then
cannot catch a use of sma_lock after teardown. No later patch in the
series changes ptp_ocp_detach().
