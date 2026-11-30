Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027053;
	b=w3UocE8CMjT4KwCopXzf9otNkt6q/ZSioacQZMJKVDBBB6SziQdGRYVNr5zFiFwE5qUS
	 TxRh4xxvasKgebWS9tLL0NK900x/On5wWxWU9FCxWSTuM//gW8NbjEqpypmMysUvYtFGg
	 OsmAx1uj1gpn7RDe+4FWo14CJtG9Tmg+q8oAGxuMU/+LMRwN0SjGPbtI9cb5PsjlFINga
	 3yc4NOiFrybptcy3ctyRpFlBCTJwLaEUHIdA5ExNTOsNgamog7/HXeP3CbhypctsnVw3U
	 FEoiPxSOqO0Gr0eguqK/FimnV7RqqmqZB4QXoJ/+Qpotpb52QfVEOrVg32CShcUQK0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027053;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=e3A/99ZvmInUOKYeV/y7TB18hXUQaOiK1JY/XXeasl8=;
	b=4E3q6fQXVxjMuhN1vtw2yatZCIK8777LdDLdpD0fDuwDbVAxXOJ6085QbIj3RorxTNQg
	 T0GlRhRa3XL+3YYaPxlDq2+owsXrC4o0UFkTH4Mqm/G77f9dCpMExiQCUmP2e73KJ9N1c
	 TGatEO5Qs9f8drd6zcbhvMDNNYxA/rljFMziBHXLUFibOWmzOQrS49kEUwZu8h6DYnICF
	 iA2RjlyrLiMB0JY6cOQExvtypHXCpEEj3pjygkQHsm3GspyxYLJdtrY3BtpXrOwhXXpiJ
	 36EuIAG/rY6AFHHr4dSV4ciLsygv9bYPb9zktBECH83dhwtiFNT3Zgb5r2/1i8/s2nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0HtWlyM7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=AuSulz2J;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FAA606A330
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FAA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0HtWlyM7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=AuSulz2J
Date: Mon, 30 Nov 2026 09:24:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796027050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e3A/99ZvmInUOKYeV/y7TB18hXUQaOiK1JY/XXeasl8=;
	b=0HtWlyM77vgLOcGIjCrYGkhisLtMGMLIMAmFVrUXdxmeTBzWUcWyCSHzCWWOw8obLl8Koc
	nIKsgwW1+Uzee2zxPrHyDalYzPkX2ModxDKZQNIfdPLED4di6IHGkbNZECPGvVam+4UviL
	DfIXRa5g/OQGKLTPQJbYTB/Kk3+mXu2Vi6C7ALubVVxu3AqwHEzHXD3GA+iD9qsvvaZN7F
	d3sxllYXfFayk/dVMZ7Ay3EmduxhC4yLeHl41jDl9/nBEAhjQV0SdLi6HiGrgal2qNqAmV
	cQhNxJBih0f6/0dAVqBqMdjoo1Zb4255Q1x1rvW5KIpi/UoKy4kFTypT+SATUg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796027050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e3A/99ZvmInUOKYeV/y7TB18hXUQaOiK1JY/XXeasl8=;
	b=AuSulz2J05TvVRPFpdO6wBKetNhUtzyeXE3oEdVUyEpiCfSFN44bMQM9R1QmFDurcmzCB0
	oQt/Y+PUReumApBw==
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
Message-ID: <20261130082408.IBVHHWXy@linutronix.de>
References: <20261125-hsr_ptp-v12-8-9ddd2a73cb90@linutronix.de>
 <179570404248.3135.7481792168822818977@kernel.org>
 <20261127081254.HlnpJH-F@linutronix.de>
 <142fd89e-a7c4-46e7-820f-51398743a719@redhat.com>
 <20261129205339.yaDN_Oas@linutronix.de>
 <13a68272-6b2e-441b-b679-53896229a78b@redhat.com>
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
In-Reply-To: <13a68272-6b2e-441b-b679-53896229a78b@redhat.com>

On 2026-11-30 09:21:35 [+0100], Paolo Abeni wrote:
> Please resend the whole series with updated 8/8: incremental book-keeping
> is hard to track with the PW tool(s).

Understood.

> Thanks,
> 
> Paolo

Sebastian
