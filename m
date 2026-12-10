Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936785;
	b=2p0UbzTGuVImX/9IvVubvfQB6XPVxw2tg+6WX9NDdCW/yLHTKzpN2JEkxrLuT2a0mB6d
	 Y+0BAGFVy+QKVVfeMz8jOoMGT67Kli9FevkpdWvK1qI3Lg1H+pzD0g1qpe0pzqSPa2YBE
	 mBXX36jG5tNLtpFAjCJrhHOuwPy3mqWKjWcEr929vBrQgmE/awDQxDdk8FLb8Uw2n53vF
	 lV4bUH6VQgSE2oJURA5U9DlRGxoI+pjOgG/dLNj7cxxJyg4bWtHU/c+74ooeE6FqkwPWY
	 AutMgfwXEUojDJACtL6WKxYQjmLiz2WWsSyoxX7MZ9Pco2wNjzruCCbvzIXUTqq16rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936785;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qykg064T6F8fOce9MPWzREViQjna/r5D8AhgZ4iD70E=;
	b=sr4yb6O5wnJjpHd6lFlZFnenunbkV258Mqb3+s/kq5TKCdcdhJ/Urq1xDmu7Y7AIPjWY
	 UKMgNFCFoMwoeNAIypIsXP1TvGtFJWcI8/Im0V3GARWh0qTJiNgJHsiUNTOO7T0tAXp19
	 t2C6SSWx7NZ5g7Vv7ddKtPJz6xro5TZBosM7D+IkISTm7XUtdVmO5BxCFBxDzggSH9qJP
	 rB3ePKkjqRtesjcFF/CuR4zvev2wcJfFf5xKUsBROrFNTLm9NtM0YwJ5as7dn7gaBf1y6
	 VwROr4OIqnpfHiwco1Yp8v1vfXFhZhsEhkiddTFcSc3jjO5clk7mX7XAVO8cIv5m89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1crgnkaO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ul+mcE78;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E518B606A6B9
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E518B606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1crgnkaO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ul+mcE78
Date: Thu, 10 Dec 2026 22:06:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796936771;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qykg064T6F8fOce9MPWzREViQjna/r5D8AhgZ4iD70E=;
	b=1crgnkaOijBJu/8dI9lU0KG/z7XyENZaMnG4iOSdY+VF37yNr9td3nC6qxUUuj9MMUW4gT
	0EJ3htjCTy6srTor6vQzph4EsYIcwH8cGgki5s5py3QosWtFw+yRlYyFxVLqw61WhITwLQ
	MSHuDCsX/FE1ehS9qBlfepznlHcXJw2M06PTGBoHVjD1/px16jAyVitsM2WcOygZUKPZcd
	1CFR7H/fDxewBdS+uBUtRuOgfyv2cKYJSZ149/u85oYHsD5KYWlUo5AYlcbG6v9hi5CzbL
	R9EuQduCSzydrp6H600aVgwc1FPZO9ZTuZic+i2oGyplnblwa7kJ9owJ/9rrIQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796936771;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qykg064T6F8fOce9MPWzREViQjna/r5D8AhgZ4iD70E=;
	b=ul+mcE78VmPwisnToUytFiPIwzinuu1J89SAvXrFCyO7TnIJ4PFOs6RlmnAmNZRJUcwjBF
	DMd/aTahH1NGBtBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	j-rameshbabu@ti.com, andrew+netdev@lunn.ch, danishanwar@ti.com,
	d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
	kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
	pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org,
	vigneshr@ti.com, willemdebruijn.kernel@gmail.com,
	daniel.machon@microchip.com, edumazet@kernel.org
Subject: Re: [PATCH net-next v14 2/8] hsr: Use skb_clone() while adding the
 HSR header
Message-ID: <20261210210610.c7NCcmIn@linutronix.de>
References: <20261203-hsr_ptp-v14-2-1511ffd4c362@linutronix.de>
 <179640694996.3146.70057174470778615@kernel.org>
 <20261207111744.6dw8MZfO@linutronix.de>
 <willemb.34904d089207c@google.com>
 <20261210093209.jxCw-8NH@linutronix.de>
 <willemb.1346d36c8ced@google.com>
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
In-Reply-To: <willemb.1346d36c8ced@google.com>

On 2026-12-10 13:46:50 [-0500], Willem de Bruijn wrote:
> Sebastian Andrzej Siewior wrote:
> > On 2026-12-09 19:30:34 [-0500], Willem de Bruijn wrote:
> > > Any ordinary, unprivileged UDP/TCP/raw socket sending
> > > non-PTP traffic over hsr0 can enable SO_TIMESTAMPING with
> > > SOF_TIMESTAMPING_TX_HARDWARE
> > > 
> > > Since this path already owns a private skb_shared_info after
> > > skb_cow_head(), clear the timestamp bits whenever the clone has no owner:
> > > 
> > >         if (!skb->sk)
> > >                 skb_shinfo(skb)->tx_flags &= ~SKBTX_ANY_TSTAMP;
> > 
> > I see. I kept this as-is. Later in the series the cloned skb gets a
> > socket assigned. At that point I added a removal of the timestamp bits
> > if the socket is missing.
> 
> If this is only an issue in the middle of this series, not at the end,
> then it is a less serious concern.
> 
> Still, when respinning, preferable to not have this broken at any
> bisection point.

I don't understand why this is an issue rather than lost optimisation. I
may miss something. The packet is time-stamped as requested and the
time stamp is later dropped because the socket is missing.

Then I didn't include it here right away because I would have to fold
and resolve the conflicts in the middle of the series. To avoid this, I
decided to address this while the socket is added.
If you consider this needs-to-be done here (because it is broken and not
lost optimisation) then I can of course do so.

Sebastian
