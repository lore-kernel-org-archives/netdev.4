Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470877;
	b=hT2FUg9qpqMhw1kWL4Y2lit62J6vKDHCWYdkfvUtS69Nz3+q0wMO7maSeChkO5yXjJMd
	 myiqjyk273RgJr5LAPhFj9zP0CsUgswCKnrGKEtdzqM6jt1iWgpinYEGOoHNfeNdiuf4S
	 euXi4pqYbNaUs9v2CnFO/O6AEQVeTqsE3+2vTmW1QwOU5cPTn5iSZAIFyu2BFtK4azNFH
	 aIN1gj32Lg1hbdawyxPlDaHFZ1v5DfoCqkpyZq2f8onzVr2VOUiQyneC5x1FPCfS/Kmam
	 ResF0WNafjzgj93GKKl4zC1FlpgeBIKowZG/qzgxDvLrPP1nzuLOe6juKUAK9IbV7gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470877;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=6ZvEvwviowOfF7Eo+iEqXT2UWFWbdXrNcZ74Hx4DTOE=;
	b=JS3lNHpQafL6jktu+7u3syGKKjf5s2MRnbjR+8Bw2Yt69omjqI7Uv0SdlWaiAT+sP0YF
	 g+ibRxRQscROFA14sFQilbU9oEuxdI1V/moHVkKQyKKBe1uqIrDGkMGobPGv03rrUxZQL
	 sWL7GDyBsRG8wfIa+xCcZcqjmYARD267T1G44UmYx8CMyKTwXGDMeHi4GmY/lnYRr2x3R
	 wLa5iFIYEnuiC6vMfa6rK9jU2MAI2pDA6sxfloGAFmCOHS/2lw/P3KWanKRHrpVn5MbF6
	 QX4ljbR7mDjvddhOcDWl+hxX2rXAoY/R4eGy6zR7AmOGT7fi6dU2RqtNCahUgvrtmHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eZVxznSr;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAB2606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eZVxznSr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797470874;
	bh=6ZvEvwviowOfF7Eo+iEqXT2UWFWbdXrNcZ74Hx4DTOE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eZVxznSrF8nfqnCZGqNy2iWuR0L18bdq58+JN4xzQVoZZWoAWUcPZ8voQMGC5K3pz
	 vA9WWLCXDDWAjKLedcKa0S244KcEBgzJxMD7tNsaklEqB2pxZvGA7jsjoEapC0HcnQ
	 f1zC9jZwlrVBTCqhJu4IahKumIQDehVJz0gVO+9OvTAm/00FPpNG22Q0Meh9FRCgBY
	 N2sXMGV8F57ZnHl8ZgL9eFu8bICDvWTCvckcnc8MgoMhj6ue/+DrZBoOUMQ9I9zfoA
	 bP3CCx6mEweCRVxhRx4Bmz12awcVPkKJxRbL7fJAO688LjALfC9u/M9l/FppHUrKpV
	 +s1uNTavYoamQ==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 0DD7761291;
	Thu, 17 Dec 2026 09:27:54 +0800 (AWST)
Message-ID: <e3047f67434e159603ed54e231c9bd2ba57b9397.camel@codeconstruct.com.au>
Subject: Re: [PATCH net 2/6] net: mctp: serial: reset rx position when
 starting a frame
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Matt Johnston
	 <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 09:27:53 +0800
In-Reply-To: <20261216183007.55-3-ndokutovich@gmail.com>
References: <20261216183007.55-1-ndokutovich@gmail.com>
	 <20261216183007.55-3-ndokutovich@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Nikola,

> mctp_serial_push_header() and mctp_serial_push_trailer() enter STATE_ERR
> without clearing rxpos when the version byte, the length byte, or the
> closing delimiter is invalid. After STATE_ERR sees a BYTE_FRAME and
> returns to STATE_IDLE, rxpos still holds a stale offset from the aborted
> frame. The next frame then starts in mctp_serial_push_header() at that
> offset and fails again; in the observed stream every following fully
> delimited frame was dropped.
>=20
> Reset rxpos when starting a new header from STATE_IDLE, so an aborted
> frame cannot leave a stale position behind for the next one.

I was thinking we'd want to clear rxpos when entering STATE_IDLE, but
using the STATE_HEADER transition looks to be more consistent with the
data and trailer handling too.

Thanks!

Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>

Cheers,


Jeremy
