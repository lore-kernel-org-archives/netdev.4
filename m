Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663943;
	b=HXVb9PJx9t1m9lQkjtFAbXTEm5CIe5ZPvB+yc3u/2HCH8Zjqhw3OIerz/f832zYKJLJW
	 7/qzfAt0ZgCqvZx8UktIC2Q0HbAmjwWaXIJj0MfAGQWuOPprMmOxCMjrjebz70q+mFRS2
	 CCvPbnBQtPXlwtJCRNqUFZTalupe1Dy7KpnK5rpcA34OS6GIX8V+U4f34VDlv126yQZMS
	 3gV0AZdNc+km+dCDbfQTkcPdOvSIy27/vPbgr2r4NRKysU6w21Mqpuk3isXjYzQO0yg5d
	 kYNWO/d3e81JW7QTVX14bhIqniPEjuFiNrstiAZAJVkoh7uU9q5HSSZGp0sdeFCqcPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=w3FEJ08EcK0YrOuxHC+4e8nF3R+Ct1qF+N6hZovEjX4=;
	b=SSM+gEb9HxIxd62KG9+vpEc65wH4eqtYl9W16v6+CBiwOG2uXcJhqloQAO7dzbFG1j1Y
	 RK+X4uePnn1EzJeowzaJtRqVeiPfLCDsPewGKfuI9R4NdbRqaD6HPTVMSaCCa6fH/qXX4
	 Wg/2aLUsjj5lp4p0K8lW4wuO8iMJLK3+01kXDOvEir0cQ4Zul+j9hxXlMAR9c1jSMn2tI
	 GqyboC6ATW63ywYcYuEyn8kdM+0NUrY1kTJIfXRe++Km2cyY6MLpcXepsVGmiBlWWT4f4
	 5oQKiu+fRAhYsCPkTs4jSU+Ujeyo70gXBos1Lf9m/BcSA4R+YPBSrkUz4F6mkeDzNeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnbLTDn3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606A0606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnbLTDn3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 923541F0093B;
	Mon,  7 Dec 2026 17:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663943;
	bh=w3FEJ08EcK0YrOuxHC+4e8nF3R+Ct1qF+N6hZovEjX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HnbLTDn3Xpu773ltYtyvlzwf64p8Fep+QEG3j2JVoVpHP1ikKm8RsRjV4/Nb9CtZZ
	 9zE/P+5yUXtMxuilHd28S221vqPBQxVadJ68FNCd7ouOQTEf98LOuPWRC6kT/1zw7T
	 7YXNT895G+DBRWNKUXZPTYwpy/9D95esiMJFHxfclN+ty8TwQ25t+HxchTnp6G7RD0
	 VYrH2yLHpE7n+HMq35n5W/djlJHXoPtYqCbqpz1IDy1WPxo0zzzV60I+GigqD1a2qh
	 ADyldSYuR3qFlrtynQL9eP8MX3NmVBEKjjG2bjAJBOj5Acp1sVHWgc2wbZmQRlZC2o
	 s9+4GJ015kpvA==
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
Subject: Re: [PATCH net v7 1/7] net: dsa: sja1105: keep pin function on EXTTS disable
Date: Mon,  7 Dec 2026 17:18:49 +0000
Message-ID: <20261207171849.412897-1-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-timecard-driver-v7-1-ahmadexp@gmail.com>
References: <20261127-timecard-driver-v7-1-ahmadexp@gmail.com>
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
email says "This is FYI. The problem flagged looks like it is
orthogonal to the patch under review."
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261127-timecard-driver-v7-0-ahmadexp@gmail.com?part=1
---
net: dsa: sja1105: keep pin function on EXTTS disable

This patch changes sja1105_extts_enable() so that it only switches the
shared PTP_CLK pin to EXTTS (input) mode when EXTTS is being enabled.
Before this, a disable request also reprogrammed a pin that was driving
periodic output. The existing disable and the timer drain on the off
path are unchanged.

> diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
> index 350f958dcb2af..da35805152e05 100644
> --- a/drivers/net/dsa/sja1105/sja1105_ptp.c
> +++ b/drivers/net/dsa/sja1105/sja1105_ptp.c
> @@ -816,9 +816,11 @@ static int sja1105_extts_enable(struct sja1105_private *priv,
>  	    (extts->flags & PTP_EXTTS_EDGES) != PTP_EXTTS_EDGES)
>  		return -EOPNOTSUPP;
>  
> -	rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_EXTTS);
> -	if (rc)
> -		return rc;
> +	if (on) {
> +		rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_EXTTS);
> +		if (rc)
> +			return rc;
> +	}
>  
>  	priv->ptp_data.extts_enabled = on;
>  

[Severity: High]
This is a pre-existing issue, but since this patch touches the EXTTS
enable/disable path: can extts_timer be re-armed during teardown and keep
running after the PTP clock is gone?

sja1105_ptp_clock_unregister() drains the timer and the aux worker before
the user interface is removed:

drivers/net/dsa/sja1105/sja1105_ptp.c:sja1105_ptp_clock_unregister() {
    ...
	timer_delete_sync(&ptp_data->extts_timer);
	ptp_cancel_worker_sync(ptp_data->clock);
	skb_queue_purge(&ptp_data->skb_txtstamp_queue);
	skb_queue_purge(&ptp_data->skb_rxtstamp_queue);
	ptp_clock_unregister(ptp_data->clock);
	ptp_data->clock = NULL;
}

The ioctl and sysfs interface stay live until posix_clock_unregister().
ptp_ioctl() does not check ptp->defunct, and the sysfs attributes are only
removed by cdev_device_del().

In that window a PTP_EXTTS_REQUEST2 ioctl or a write to extts_enable can
re-arm the timer:

sja1105_ptp_enable()
  sja1105_extts_enable(on=1)
    sja1105_ptp_extts_setup_timer()
      mod_timer(&ptp_data->extts_timer, ...)

ptp_disable_all_events() only calls ->enable(EXTTS, 0) for pins whose func
is PTP_PF_EXTTS:

drivers/ptp/ptp_chardev.c:ptp_disable_all_events() {
    ...
		if (info->pin_config[i].func == PTP_PF_EXTTS)
			ptp_disable_pinfunc(info, info->pin_config[i].func,
					    info->pin_config[i].chan);
    ...
}

The sja1105 pin starts out as PTP_PF_NONE, and the core does not require
a pin assignment before an EXTTS request. In that case
sja1105_extts_enable(on=0) is never called during unregister.

Since the timer callback always re-arms itself:

sja1105_ptp_extts_timer() {
	...
	ptp_schedule_worker(ptp_data->clock, 0);

	sja1105_ptp_extts_setup_timer(ptp_data);
}

the timer would keep firing after ptp_clock_unregister(). Depending on
timing, ptp_schedule_worker() would then use a destroyed kthread worker or
a released ptp_clock, or dereference NULL after ptp_data->clock = NULL.
Once the DSA private data is freed, the timer_list in priv->ptp_data would
also be freed memory still queued on the timer wheel.

Would it be better to drain the timer after ptp_clock_unregister() has
removed the user interface? For example, timer_shutdown_sync() could be
called after it, or EXTTS could be disabled explicitly at that point.
