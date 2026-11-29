Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985624;
	b=q7WmUM3d5jkOrxrUVYYpLotozFLta4PXSqhlTMlRhjNVRHPxAQmJG+SBULnEDCC7SJAQ
	 BQpgG+T2Rj0n8CjSADPfbXRpU4PjSIGtBi/iV1D+txBJBg3YIv8O6tB3fH36nQtprlcKG
	 cvb5XGxtOXe6bh9UGA6D1S4UK5s+d+yCz7FlGY2/pM0fVbn0jxGunZi34LYIoOQEYDwLd
	 9m2/GaVmvDUIerWJiTkg+ZGoyzl1px43sb0CqONjLzIxcaxBO31jgPozC57yUfZtfQU/v
	 6S6gnUZQliuH379DEuwlA3sORdKZk8S3OXpen2GnRRVZooSfDkaw/7key5jN05WwQSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985624;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=+tgI+QThmF5gtEvL6Sn01GYhiNm3hAMsfJr7lQ3J0ME=;
	b=bLVx6R0bgrJI5Gg50U1QPWui4YoTebYUaJpOj2OhQV3jnFODSYDf27AE/rv5iEMBfN2p
	 KUkuNKI2RmdK3TssAuoGB/3D3EHQm/nJ7Hl/pjVLjlg/Tev87ZcNaUgIO1lLYHPtJI6M6
	 XMWZDxkA1ufIyFOSO3E1YMfnVwbAPVJ2yOEGddvJNMGFErxPJrjG0x3eu7d1BI4XOUd8Q
	 9+jp0NPQ2c207Vs6n1LzC0UQx2VYg+UHr6fLNT+UFwIrGMC+MQKNbZfaIZxC2IX7Ukqo1
	 7VN/hZgcWzZ56hig8IxKVO1tZMpa/EsmlFjRim37k13sCA2b4UVTWgm0M9CTzxXqZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=knaj6vmW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="Z+mpIy/I";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE90606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 20:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE90606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=knaj6vmW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Z+mpIy/I
Date: Sun, 29 Nov 2026 21:53:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1795985621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+tgI+QThmF5gtEvL6Sn01GYhiNm3hAMsfJr7lQ3J0ME=;
	b=knaj6vmWg8h+aHlofuW8B4FrTEUbi2ybGXcWfz82it1SQYph8q0c+wH3Ntfo4r0g3H7C3q
	eXfCwU0wEmElWgEXM64w0X0a7uuEBtSH2sR6GSDLfrJo9ApiO+ZxmUUQz/IPRyWzz29FXf
	SdnJCU+WJC4MJc3tYSAHH44kViYHDipSvGAM3CLuFaRnYs9blPOgFvdZdRMy+MMtGb+kbu
	rRdqmXoEgCBXAITq96dfKC+mmAa3P4qenMLazhp1m0swDxlzp8/NU9Njp/SS9gUbAtT13k
	k9jlw/nktywaKMFhg83g52meHaYvEtEkY0/AvUPDxxTa74cGFkq2nldnftmoNQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1795985621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+tgI+QThmF5gtEvL6Sn01GYhiNm3hAMsfJr7lQ3J0ME=;
	b=Z+mpIy/IqVlGrZ9qc5mQmyll8hk254qkSeIZnzyfBB9zNMHOrniXneKKBJbZqfyIEhgM1G
	U5ekGVC58Gda2vDA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	j-rameshbabu@ti.com, andrew+netdev@lunn.ch, danishanwar@ti.com,
	d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
	kuba@kernel.org, neelima@ti.com, praneeth@ti.com, pratheesh@ti.com,
	richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
	willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
	edumazet@kernel.org
Subject: Re: [PATCH net-next v12 8/8] selftests: hsr: Add test for the inline
 PTP header on HSR
Message-ID: <20261129205339.yaDN_Oas@linutronix.de>
References: <20261125-hsr_ptp-v12-8-9ddd2a73cb90@linutronix.de>
 <179570404248.3135.7481792168822818977@kernel.org>
 <20261127081254.HlnpJH-F@linutronix.de>
 <142fd89e-a7c4-46e7-820f-51398743a719@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <142fd89e-a7c4-46e7-820f-51398743a719@redhat.com>

On 2026-11-29 19:42:23 [+0100], Paolo Abeni wrote:
> Is the mentioned warning a shellcheck one? If so it can be explicitly
> silenced with some explicit comment (which is the right thing to do in
> case of false positive)

It is. What is the best way to move forward here? Repost the whole
thing, send a fix for 8/8? Resending just 8/8 is not working.

> /P

Sebastian
