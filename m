Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895134;
	b=GxfXRWubn0dd0BfxWsZqapiQkUtmssDNgKsW3fp3zatRxz0i9PUiWPP5rk1GO1ClI36t
	 rZfq3jFft6Qvyf1IeRFHmmJMRlYeV6umhnV5PiFa7vYERyvMQxGrvwQZsDxLz8G3ydDER
	 xnQD9ICZP1pnMsrFuXPpwda/+qvxaaMRQ8RoEqx/oqvi/3rEF8hdbYXJgQP5yU0D/3ZZy
	 m0TZI5sZo78j+AmcTWeBDpC8tFMtrRuEIMlNtupRtcIKLbyay5GQEOItI1Dt4V/j2f+9N
	 1gGqdFyphnFF1BEUa6ecUs0P3mewbHmoPiSp0KTSEbj94eYTShepGWAHJ/G2r1V+7yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895134;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=To/WWmQ9kxXuul3H3dl9TdAdDZD0e9GnZYbzmr+IkRo=;
	b=rVuavFaLtrB8Pcde1b5fNJNJVcPhomadsp67oqUvK7e/XSLQxFxj8fwu26XHB+wlGOQu
	 fxt2jCmL+im3NLYBug35n1lLStipRGrOdQTtv6+X0g0SrPWnxbGlkNW7PFPhQLXmi/ezl
	 1H1kTIqJzuXpquiM6qDHv+nAKt0BZYITuy352nKAutyVv6LlZ/ofiCULYNaaHm4tRoZF4
	 81AZyqMrQZkvkJhqNX0XkKfBFv/nlbZ1Yx14Q0VyjOEw4gGyvZ8Un5ZOO/hx5tC9TvuLE
	 eqMTmA1A24D7BvQgXs0Dh5w8CCt2AGsNqC+D83e/vxCEKvixPV9nHs2TkhB+eCz/ykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=j1VLgl7D;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2Xi24zPN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A810606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A810606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=j1VLgl7D;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2Xi24zPN
Date: Thu, 10 Dec 2026 10:32:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796895131;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=To/WWmQ9kxXuul3H3dl9TdAdDZD0e9GnZYbzmr+IkRo=;
	b=j1VLgl7DJtCihrEaH+9iKLDV1yrRypx+VuCnQiADl56D+tgHDZDljO0dc/QxTq6O7aO+2p
	3opRkQQyRsCoPd135apCqbVNiuQNK3rEQ4qmKY5aLFJDFiANNpHbNWNIDRL7BC78ygFoMs
	OrO3cB3l1A5CQ2sUs0mBY9C2RhxMChqKCyrlehCKKCYN26PkST5Y+tiiam72K1nWTCTGJ1
	9xX1Z3+w0lVCh5jqjpvDcWQnL+Y+15xOhAO1THkHowFcUUk3ITFNIOaLibiYknAB25qWXg
	P7WloKmpZ4oAkY7nm9IvqJDwOb0lEgc52C/2+W2hGXIjCNVU7lCaMfJcV2Twqg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796895131;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=To/WWmQ9kxXuul3H3dl9TdAdDZD0e9GnZYbzmr+IkRo=;
	b=2Xi24zPNQEBdpXnjteDNxkf0jmIJckbswtBXdNy65QQx4XdX2CFhTQudp2uNZGmSZx44RT
	e76rqmhy8gt7AgDw==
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
Message-ID: <20261210093209.jxCw-8NH@linutronix.de>
References: <20261203-hsr_ptp-v14-2-1511ffd4c362@linutronix.de>
 <179640694996.3146.70057174470778615@kernel.org>
 <20261207111744.6dw8MZfO@linutronix.de>
 <willemb.34904d089207c@google.com>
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
In-Reply-To: <willemb.34904d089207c@google.com>

On 2026-12-09 19:30:34 [-0500], Willem de Bruijn wrote:
> Any ordinary, unprivileged UDP/TCP/raw socket sending
> non-PTP traffic over hsr0 can enable SO_TIMESTAMPING with
> SOF_TIMESTAMPING_TX_HARDWARE
> 
> Since this path already owns a private skb_shared_info after
> skb_cow_head(), clear the timestamp bits whenever the clone has no owner:
> 
>         if (!skb->sk)
>                 skb_shinfo(skb)->tx_flags &= ~SKBTX_ANY_TSTAMP;

I see. I kept this as-is. Later in the series the cloned skb gets a
socket assigned. At that point I added a removal of the timestamp bits
if the socket is missing.

Sebastian
