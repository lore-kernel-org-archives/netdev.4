Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774956;
	b=meiUXAvSmoK66Q/m2GryXsKPLTyUCuPNGdn9j6LtWAf2obFzpHMV1lIlTT6UBnz3PeeU
	 CnzbA9aX7lZIBtMHXta0vHnZ3eu/u/QLW9rcF0O4wtsmiaUvU0u3IPs7TD86B9tDo7mYe
	 W6Nq4k6kcmRqFiKk8n7N+mQ2NXDro4kDjzS+VCtgB6cCksR+aZO4TXlDDEXLj0BDPRvht
	 laDetpgbIe670m3g/EEFfvbhEkzHkx+hkOm5aOgHQzRHpCYnXAE/MRvpfp391Pqi9Dq1G
	 mScUciGpoHbZGDc2Ls2tTo9v6NrhaEuSLlYvXr1R9PQ7cCC8NxqnicF5T8iHWg2pM/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774956;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=U+HXpHLMiX+M8jubDvACWQa22SEIBSKQeWcN2l2Be0I=;
	b=rfjozYLAJgjOBshQ4BsVcSL8+RYeLvh7kfsMufkY0F1ZT+H6VTtP0j5D1nKZMOxBHkBt
	 VpxfU0he4HxnXc88tMepOktqSfTMJ9FW3YcjC5tG0bEFgj8JlyM+I3UNQTtKwbaKsvoV/
	 koipdBbZ7xPeuF+JOvbGpweY6jJIArnkZVySM9lWn97ZLjYG1YDzRKkgoj+5J+UguEefX
	 NF8ee47tjl8uYv0WI6jxRDmwzKazlhPZHl7AnfqXmYUI6DlZFQ1oddnAT/iQhk+/Ppxfk
	 LEYIm0MmAX0q/2+VR0hrwm/PkHL9Wc/8xhUDL4tX9pfpuj97HPtCZPUFV5QnJ363nFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="qD/ciuDg";
	arc=none smtp.remote-ip=95.215.58.134
Received: from mta1.migadu.com (out-134.mta1.migadu.com [95.215.58.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8032606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 13:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8032606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qD/ciuDg
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kLbn0skO39hI1+4Hz/xCPE6YWSK/mha3GQtq71I3I90=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797774953; v=1; x=1798379753;
 b=qD/ciuDgWJKCiNRrsBGV+N6mX0Vzu6COUNdhnTlH488iVHtXX4rJnP/+oaq5MHbD/LhxM/+b
 o0LfCjuSjGAIoOFiIUcFiGf3pTQyaGaJP1jor60uipvRubu/PfSDCgipR2ql8AEjs/22iZyAXsZ
 wG7HBvA8wdxKJyw0vPcL5Igk=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b0c1a1bdfdc23725;
	Sun, 20 Dec 2026 13:55:53 +0000
X-Mizu-Trace-ID: b0c1a1bdfdc23725
X-Migadu-Flow: FLOW_OUT
Message-ID: <d3d0a909-cd3c-4254-87e5-0aa415bb7ff5@linux.dev>
Date: Sun, 20 Dec 2026 13:55:50 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 RESEND 1/2] ptp: serialize sysfs enable requests
 with ioctl paths
To: Ahmad Byagowi <ahmadexp@gmail.com>, netdev@vger.kernel.org
Cc: willemb@google.com, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, richardcochran@gmail.com
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
 <timecard-ptp-core-v7-resend-1-6bad78c9-ahmadexp@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <timecard-ptp-core-v7-resend-1-6bad78c9-ahmadexp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 08:20, Ahmad Byagowi wrote:
> Drivers may call ptp_find_pin() from their enable callback; that helper
> requires the caller to hold pincfg_mux. The ioctl paths hold the lock,
> but the EXTTS, PPS and periodic-output sysfs stores do not.
> 
> Take pincfg_mux around the three sysfs callbacks. Leave existing
> validation, permission checks and callback error handling unchanged.
> Return -ERESTARTSYS if lock acquisition is interrupted.
> 
> Developed with coding-assistant support during review and validation.
> 
> Fixes: 62582a7ee783 ("ptp: Avoid deadlocks in the programmable pin code.")
> Link: https://lore.kernel.org/r/179579937722.3135.2568812643544816671@kernel.org
> Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>

Hi Ahmad,

Looks like you have lost my Rb tag during re-send. Please, keep it next 
time.

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>

> ---
>   drivers/ptp/ptp_sysfs.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
> index 8e0e0aa09981..90fdddc1e6a7 100644
> --- a/drivers/ptp/ptp_sysfs.c
> +++ b/drivers/ptp/ptp_sysfs.c
> @@ -60,7 +60,10 @@ static ssize_t extts_enable_store(struct device *dev,
>   	if (req.extts.index >= ops->n_ext_ts)
>   		goto out;
>   
> +	if (mutex_lock_interruptible(&ptp->pincfg_mux))
> +		return -ERESTARTSYS;
>   	err = ops->enable(ops, &req, enable ? 1 : 0);
> +	mutex_unlock(&ptp->pincfg_mux);
>   	if (err)
>   		goto out;
>   
> @@ -130,7 +133,10 @@ static ssize_t period_store(struct device *dev,
>   		goto out;
>   
>   	enable = req.perout.period.sec || req.perout.period.nsec;
> +	if (mutex_lock_interruptible(&ptp->pincfg_mux))
> +		return -ERESTARTSYS;
>   	err = ops->enable(ops, &req, enable);
> +	mutex_unlock(&ptp->pincfg_mux);
>   	if (err)
>   		goto out;
>   
> @@ -157,7 +163,10 @@ static ssize_t pps_enable_store(struct device *dev,
>   	if (cnt != 1)
>   		goto out;
>   
> +	if (mutex_lock_interruptible(&ptp->pincfg_mux))
> +		return -ERESTARTSYS;
>   	err = ops->enable(ops, &req, enable ? 1 : 0);
> +	mutex_unlock(&ptp->pincfg_mux);
>   	if (err)
>   		goto out;
>   
> 
> base-commit: 4392bb809812ac79449cd0cf1f5e00469ee102d1
