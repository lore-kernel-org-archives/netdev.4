Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445711;
	b=2ebzH8T4mOEkWyOZpjI1BIkz6xTA10XeTc6LUQjXqdUfh7yFRLmY1O0wvNjLFKP+aHpS
	 mc28Y0f5ze2XLFmIcRXjmnwtSJZM/HzBPUtAR4RJImjQEMpsyTvF4ZsGDUGXGVVXraHa5
	 N5uMH8InrZlb6b+BUg4YlOIACzyMG4cqy46teXAxIqF9o7CnQll+kiBmTBrx1sMDuC1Ma
	 sLyEvHkmgKjuo2yQpExNqQ0iXn7926i9bQ4AABGar4uQudlktKIjgAY0vZfgixkL15Rwy
	 w6RAWceeEMTIx0LAQzac9h0wEescXnTFHtUM21lPA88m2GqTiiv2JCZl8+O4CI4yJiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BKZZD+LAWSwaqqNrtzkl+n6VCxN3m0YPrBwJpOYx8Bg=;
	b=oEM2+XCn0LJRX9re9R6tkOhKPlHd9H9FOWXSj0Zs+5khem+6pvyVXACQJaIJGPER67v4
	 Oj34C+ngk4HgDUixTc0IYYrQgHwhXOD04l1OmoVfPEMxzFRwuebMfHgHfP9PEd3fDjokX
	 FDUT84XNXTce2HMqC6Mjq6qdhzKOXRycG1TCa7Qf5B4i+VAmv2VuGjz1Pv9RBrM2DAXO9
	 8VzSTLkIKoBeHXuKnL6hg5bCE9NYFB3JTJlQyttES/QHJ0t8gx0x+eBz+CmM3cCdyxKUR
	 bCh2Ix84WOaaOmA6jvAFyQwtzcdG+4aeGaGbW5sGDSYU/8Y16GP8UdFTHTTHpk3HVsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=pGc1r4jW;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D58606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D58606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=pGc1r4jW
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2efddf749e5so1870425ad.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797445710; x=1798050510; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BKZZD+LAWSwaqqNrtzkl+n6VCxN3m0YPrBwJpOYx8Bg=;
        b=pGc1r4jWbYOnVZhHcSoRlPzze1PMJyLkyoQY10k9lzWMRtU1WoXWRoDnp2wO/vWtHo
         0Xo+QxTs2yyBZXx4LK4I2DNQ8fasX4t48duK2AGzO2L2igAi5pPhErreiUAsPmWwYm1T
         lwAnwqSB6YEbp7+t270Si4qouBOyIsRIB8KOIsWerHWccZdcCCFI+0DkPx6UF522LitS
         y9x+afMQPgBVVh9CoAtNTeY/y2aqwzi4Ssyq97uWVZ1oITrealGqDcg9fF9/PPQL8OS2
         3ojKCm6a/Is7VMI8BQ1r54C3DHB9jO78EQczIRCZ3pkEbGr4n/WtvmlMC8cDA3BECy3x
         5+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445710; x=1798050510;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BKZZD+LAWSwaqqNrtzkl+n6VCxN3m0YPrBwJpOYx8Bg=;
        b=PFXvvYujG+FX24SMmQlcU7M7pzzBQsMv/AaaFMxjEn5k/r418pOkbOrSx+pUytLzbO
         QLTkF3nmzDMnA2/8dw2fwMqvYk7MWbvP4PtG3kyYFsURmWgaIvVUsN2IEUlUkiZviz9l
         6RazSezTvikc0lHvIMPCdsOkkVTr5eVc27JtJVon9CwjEoViI/Z0BzdHAL4UFbX84RIW
         hkx8MQ7OeNg2PlguCCERAUi7rNIBijx72ppxLTRyZw2Yar6i8oGBI/Fg5HQ6/uiarklI
         04FqUtpFiTdEZ0zRne3Kp+cP8zhaN9BfLjKm3mmv0DLJbpKRPrAPt0bn/SDxJ0XlBHtw
         PMOg==
X-Forwarded-Encrypted: i=1; AL+hErF+rRtK5qeiSSs5VRSpIU5T/MaC0uOGkKe5oStt5aBymSO9KIb8hEgcNfRid8PXIqGVWDt1EVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw7PpuBybqTvSnbB1ZGomnhvbkSJIAgAyGTsESSQi6GLSYNudp
	UKif02P75ldplvx7i3rM8mAAkuA+uMvKyACeYB1bP/tTLosSlnsKn3H3vGkoXQo5RSSPkJ0BVEn
	ZD354Y9hZ
X-Gm-Gg: AZFdTZfRStwal8o56pfpucTVxbKGMAk/5mpFyxV6m3OjkufPNKr9MvR2lUDJQD9Hdfd
	pFMsP31+AIDp76DqqFQzmbKNsP3+WTQ9hLbD0zTPGI3fl9E9gAHtyubgKut8GbdcWJErBzB0PG5
	Z39FwmKM6dOIIa3rEohgRny9Ei8tultyvQZJEJ2cHDyOP7DoF2hq2rbF7qsQr6KhUBq9ZbHZkGG
	zWvuAPa1nEgq9zoNOZ0x2sMHW5OKf+9B7fEadw4ysOg7FVE4jJHGgJ/L3qOza7/+8DAWy2aVJwS
	WlUSrKfndUPRjuiKa7h+qaSE9qiNLywoLAqyZ/mjCGHcRGCWHKM9/Ine1YeVTNWA3HIUhKHcBRQ
	C/sJw7Cwtpd6RLFFGasBt/7vyFfBXwlixMdgQgKpauLwfvrTjdwWaYPZkShvEE2ZRVrHzTuuwMb
	uy3e23a9e+KsNtaSpEYaYdJxyueLeyNn+93Yia2+CAc1CI52SEVYlrd+1tRNrVhgw+dThGuZ7QU
	Nlc3MHKD9radhTpIPRm+Dvrtv6sZdLoy92WwtDx7KLRxBl4VKl9fauirGvSlxm3nPtyrL72d6f1
	vshvvXcOvDhI9fk5VwGeqTMyjsXLCs3iVdsziQ4h48FB56jQtC8pwRr39Xr9FTaZhVhVkQ5IXv6
	Uq1DBD4RrPd7cHqO5igCA3jXGa+jInkRG+DfHtTMIMEJo9twmzGXfwHbfiEdY1YXyp0NPp347Jh
	HVK5EA6tmQLv80T7HOiXHtfSbm8vh/Qjfo
X-Received: by 2002:a17:90b:3f47:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b95e3edeecmr680273a91.34.1797445709833;
        Wed, 16 Dec 2026 10:28:29 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm12081318a91.9.2026.12.16.10.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:28:29 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: netdev-bot+sashiko@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Subject: Re: [PATCH net v2] sctp: preserve active associations on send errors
Date: Thu, 17 Dec 2026 03:25:23 +0900
Message-ID: <179744552391.465552.11543083401184922692@ikotaslabs.com>
In-Reply-To: <179744091517.3136.928088335280394872@kernel.org>
References: <20261215163547.1009512-1-ryosuke@ikotaslabs.com>
 <179744091517.3136.928088335280394872@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

> Can this free an association that is already linked on ep->asocs, and
> underflow sk->sk_ack_backlog?

Yes. With interleaving enabled on a one-to-one socket, I called
listen() while the send was waiting for the handshake and let T1-init
expire. On v2 the next incoming connection was refused in all three
runs. In a separate build with tracing, the association was linked
but back in CLOSED. I saw sk_ack_backlog go from 0 to 4294967295
when v2 freed it.

> Can this leak the new association when sctp_primitive_ASSOCIATE() fails
> with -ENOMEM?

Yes. I bound 8200 IPv4 loopback addresses to make the INIT too large.
sendto() returned ENOMEM. On v2 the association was still reachable
and rebinding the port after close failed with EADDRINUSE. The trace
showed COOKIE_WAIT even though the association was never linked.

In my local v3 I replaced the CLOSED check with
list_empty(&asoc->asocs), keeping the socket ownership and dead
checks. Both the incoming connection and the rebind succeeded in
all three runs each, as on the unpatched kernel.

> Does this still free a CLOSED association that another sender on the
> same socket is waiting on?

Yes. If both sends wait for buffer space before registration, the
second can still get ESRCH when the first is interrupted.

> git am drops those notes. Could this limitation be stated in the commit
> message itself?

I've moved that limitation into the commit message.

> With this change, the free also requires !asoc->base.dead and
> sctp_state(asoc, CLOSED). Should the comment be updated to match?

I've updated the comment to explain that another sender can add the
association to the endpoint while the socket lock is dropped.

Thanks,
Ryosuke

pw-bot: cr
