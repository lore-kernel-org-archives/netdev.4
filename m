Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048731;
	b=mnAi+liQIqTDFmhhGE8nw6MWhRteu6huucaBzyL46Sfmg6VVvncr2oqJ9QOdDsNS+Fo2
	 Wg3nXqxIeIU3/dUK15OBpTRzKEXsjXLL9VIQZSzRQNV9KXUiSN6ynN6PR+/J4rBDUXzhA
	 XlxKiXckuQwX9PjUax+2o6oZnS28eMa+PwcE1FCEku/gQz3MTB5xoaY7vJwct2MI3OQex
	 87OtblJlTYsdlRA9KYrz7juOZsB+HjQfrlp9sIBTGbQQnbT2zezuJ1/HT5eSRGPKVVmbK
	 Tux/fpD2JtFf017+TIgtYei3BxWQhuDU3pxNb3JB7S4dsqbGpYc+kZhiYAEcY44Ol2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LYbEjJtMNh6H1Vxh5gKX7KEUK4Mqg8f1JC3r2GX1oHA=;
	b=sJ38hcnVvP6d/tWuGLVLEot+Y+V8rXhu2h8lMaZj/nG6cTPdo/9du3Pd5kmLEKbP6axD
	 5HZvNCQ3XV+Xs/WQMQIA7vDPqZk7eUarJtLzooPvSkBcr+IOJL9EmuZT4wQ/Xytlki3IA
	 rBYRdoHZlHIuVOhWWjBRFCqDYyV/aEbbXSiy7GEVU30Ae4IyLSiK6rAfCjJNraSAqFQty
	 D6SzpwQyx4mSvB5TyCSC5kA8Zg5k5x6hK/AZmQ7FvdFjuRZPzYHL/CUp5BWivwz5Atdde
	 OnIpvbkNzh/dpQzD/81iGeA5Gt3TCDR3l8rGpNjpylFS4Z3LTbvt62g2mE8PqEVXN6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kAoRNVcE;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C33B606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C33B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kAoRNVcE
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f5a03b2257so15355735ad.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1798048730; x=1798653530; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LYbEjJtMNh6H1Vxh5gKX7KEUK4Mqg8f1JC3r2GX1oHA=;
        b=kAoRNVcEN1CdgzYh718vw0odL/tJyLQkxC2voNSDnzGAJVADpFwRC0hz89E/EYzHRN
         eElbFUz3RCbtURi0L/Nmz4NyC/FwOsEI8OGQ3wPyjYEI5EiB3bMtbtUg+sSDyAuCQtKe
         MHIF1hNJ7sea97n4STVylMRLwiq1NoPeXYoT26loh8qxGcds1MH6wZ++Jg50esultb37
         i64WKWL0necxYaFHaR54narVnGljDQMfIMCojRKQp1NoQ+dcK8mfCz69hpL9PsrazIlG
         zXuf9DpXxId8Qj6cBSRMPDTQAeQnU0HfSlQ6GIBvCBLmcVVRmLAwlEFzQO59uaeEPb+R
         lDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048730; x=1798653530;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LYbEjJtMNh6H1Vxh5gKX7KEUK4Mqg8f1JC3r2GX1oHA=;
        b=pBxzhLpnp8f8O9KZM+E2vgPoH6688vL1bT+jG4gUV1pXHNigZk2wIS6kHfFb3JmXHE
         mcMe/Az4XbcbGJTfw9MiE26VKHGTKLVbImbN6ReFxq57D8wtrMcFVCfPGYSzzLl3A2cx
         uUPlg9bP51K31O1Gl07Ta7R69HsFvElPZROgSE+ECwPyRpLA2WCMo3nHMj9To37lkg0p
         wIsSpcP3pMUr0A2K8Ehq1y+iriiM5i07zJQM1krDzglE7aXylKDOaNkPkHwet5eX4fCH
         09eJgk1B9ggkja3aEGrRxYFD5KfCmHWX2UTPjkaNpCWRM8c5pnzs3ZuhVRt57+PX+O0A
         sU3Q==
X-Forwarded-Encrypted: i=1; AL+hErEvlJW8LDh0FpeYMHgbqhXgfqnvYSA5KclOwhT8BDRm/4S77Z9jolZGA9X9qkP+s5ivoJfIHUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8YfdXeM2KQgca9U7qRaYTTuZYuAmrY6BnV+Tph62krEz1/W84
	/ZE3bN6M7auUfDJv+m/Gf8Iirti+c15mbrJHDktOkp2zA0L0kG3fnAEOmsqI80QADRk=
X-Gm-Gg: AZFdTZclWqXjpiJ8wYrbsJtSc4AOj7Ay0IvmVtA5h+F7YQH2Wouh616iDphBl/U50no
	0V//niejogGHBuigKaSOMKrixXoTsj4L6nALWax+rnqUIkCPvL2ajDmFe+M0fWimebUusy6QT8G
	9++MQC27G7w5Mg+O168k4Czv8jXWU2sUKpYFAsRhNqB/f1hf8jGOOLMoMBM/V77hk0raHJZGgcK
	93vYELMVGXxnGPOKN6AqyCAhYE0WeFIuJ3nv+/Oh/TXY//EXWzcHY95ZDWfRfxAwssKHdgnynWQ
	LKKcfCjaUQTul+y7ZhNZ73fyRUueXikpoOYQ7ju6FEHdpee9wNjRVewWcM1gc7YyoE7eFE1Tmdc
	HFNw666I3a4ETu0A1OQIrZ5HD/62HzLHynWHb4HJVMp8oqqMpXECSqpO/EHZI1MHDqQlBds9Acp
	EZLJVEfHC52emi/zRWHqKFX4bQYzGK7VzR/b87gPjnxqZARG3RqAI1WTwicGonvw3fD1MKZE2km
	ctbCqjGv138VNMfygvyxP3CrJHsNraIOYelEkSTCtoCP6U31rb9g6Y6xsYKiBZ+c4dlhm4qBoOv
	nEVGxFHNC80y9DvvL5QdaRy/1cxiFLZrOjnbTsyB+7SLkc4g1gL93AtagRmGl/3j
X-Received: by 2002:a17:903:948:b0:2f7:70f3:5a0b with SMTP id d9443c01a7336-2f7723766d1mr53329105ad.41.1798048730327;
        Wed, 23 Dec 2026 09:58:50 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:52::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f756f6f561sm64632575ad.20.2026.12.23.09.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:58:49 -0800 (PST)
Date: Wed, 23 Dec 2026 09:58:47 -0800
From: Joe Damato <joe@dama.to>
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@google.com,
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
	willemb@google.com, alazar@nvidia.com,
	sunwenbo@cmss.chinamobile.com, eric.w.multanen@intel.com,
	donald.c.skidmore@intel.com
Subject: Re: [PATCH net 3/4] dcbnl: check netif_device_present()
Message-ID: <aywL1x1jx08QLIbx@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
	netdev@vger.kernel.org, edumazet@google.com, pabeni@redhat.com,
	andrew+netdev@lunn.ch, horms@kernel.org, willemb@google.com,
	alazar@nvidia.com, sunwenbo@cmss.chinamobile.com,
	eric.w.multanen@intel.com, donald.c.skidmore@intel.com
References: <20261222163753.84577-1-kuba@kernel.org>
 <20261222163753.84577-4-kuba@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222163753.84577-4-kuba@kernel.org>

On Tue, Dec 22, 2026 at 08:37:52AM -0800, Jakub Kicinski wrote:
> Switching the mlx5 eswitch mode re-inits the registered uplink netdev.
> The netdev is detached while the driver frees and re-allocates its
> private state, but rtnl is not held the entire time, so dcbnl requests
> can call into the half-initialized device.
> 
> The mlx5e dcbnl ops dereference priv->mdev, which is NULL for part
> of the profile change. qede has the same problem after a failed error
> recovery, which leaves the netdev registered and detached with
> edev->cdev NULL. ixgbe's DCB set ops re-open the device even while
> it is detached for PCI error recovery, on older kernels this crashed
> once the recovery completed.
> 
> Check netif_device_present(), like rtnl and ethtool do.
> 
> Discovered by searching for instances of missing netif_device_present()
> checks, not able to trigger without kernel modifications.
> Window where priv->mdev is NULL is very short.
> Tested on CX7 HW: dcb ets show run during eswitch mode changes now
> gets -ENODEV instead of calling into the driver.
> 
> Fixes: 1486a61ebcd2 ("net: fix DCB setstate to return success/failure")
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> ---
> CC: willemb@google.com
> CC: alazar@nvidia.com
> CC: sunwenbo@cmss.chinamobile.com
> CC: eric.w.multanen@intel.com
> CC: donald.c.skidmore@intel.com
> ---
>  net/dcb/dcbnl.c | 3 +++
>  1 file changed, 3 insertions(+)
>

Reviewed-by: Joe Damato <joe@dama.to>
