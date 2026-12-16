Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431538;
	b=UtcwmzrK2/lUANT3T42UZrG1CMQg/3h9olhiHpQGw6TSaQZvE3rD3awcoRLmZcX2FbDB
	 +4PgQyPRL6w4cYr9gqc2kScJgO2defLtr1MdP2NGfjCeFxZPh2WEmAbQm6qYLRSWqw1tF
	 LEK/c/ODiFfE/NZ1IE7chxHx8rGFQxlNtmNfzqjHWZitX96E4G0qCYp7d7mIIwjicwp+k
	 pT+yGujMVwYaxJcmIIpXG3izVIUz0MZNhrXrSVfvsDjSCqRfKirWCAxlQmtINx26KK/nj
	 GpwRhy+H99auQxLUMg0kuibd7v6k7VD2KGnE3TjcLxJhyRO86wSPEs2+fntZ8NTzX/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431538;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=PrIcnrVG/Yji4rZM/Q5/KntkGEQQ0HDE2h+U9mwmvAM=;
	b=jvu3HHhUDXVhgQMvbvHesoKXL+blpb02zg5zxY2s8lBPtf/0n96n/7BDjwgNFwTuMbAu
	 E5J/1GYLN8nyLukGcEWn12eZ0WdVbKje6o8F4E1Kfuuzy3M5wVjuT+je5nSB+p9xtn6lD
	 GlFcE+6rZkDAuO2XQ4C8L9w2tV2M0oS41q1gujiWq7dR49s4fGO87eju5ABx763UFoPF1
	 nHBo897XvJdM16fGrreVf2kJCI8dbHqa7KLoXdVop+sJQ8AWh9GIbzwx2b5cNrdbQD6uT
	 WTXZ02fGiw96QCf2WB4tHpivNUa5/fuvf1MsQ9hT/71ZSsQY/59BG0QCHWmndr0pCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wLdDCDAt;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F433606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F433606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wLdDCDAt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BE45E1A1AE1;
	Wed, 16 Dec 2026 14:32:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 898D560887;
	Wed, 16 Dec 2026 14:32:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DC231103C104E;
	Wed, 16 Dec 2026 15:32:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797431534; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PrIcnrVG/Yji4rZM/Q5/KntkGEQQ0HDE2h+U9mwmvAM=;
	b=wLdDCDAtlH9i5px7xv1YKJKPA3VscVjGxOcnIRrX9YRmuM+5BDYUeB29unOgcJmF9xcQjv
	Pz4Z/6/aJeLRUtKyL5+KFuaAil/U9N7xFMdSisxo/tBPEQUTMHafFlAtRv9R4w4aLFqE3B
	A3u8qS1ygfxA6NfrqwHA3Y/aQMCrZ0pGKMG8n2BDeOLuqLQ+13vOHTOkbYL01pBjomkI0S
	U4Vm8XzAkTLJUEQmeIWOENUUDBznvKM1YwScmzVW+jFyZZBCSMTjOB5uINnjzarsAdkMnU
	P6am+M0HnhD7IFQ4pP4b9ttcnHkb690YFD3qzzMijl0Rxbos73J9jz5sAlTtmA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Cc: Marcin Wojtas <marcin.s.wojtas@gmail.com>,  Russell King
 <linux@armlinux.org.uk>,  zzjas98@gmail.com,  Andrew Lunn
 <andrew+netdev@lunn.ch>,  "David S. Miller" <davem@davemloft.net>,  Eric
 Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo
 Abeni <pabeni@redhat.com>,  netdev@vger.kernel.org
Subject: Re: [PATCH net] net: mvpp2: cancel stats_work before freeing the
 port on remove
In-Reply-To: <20261215-kbug-l2870-v1-1-f77cd00a4b0d@gmail.com> (Zijie Zhao
	via's message of "Tue, 15 Dec 2026 13:59:56 -0600")
References: <20261215-kbug-l2870-v1-1-f77cd00a4b0d@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:32:09 +0100
Message-ID: <87h5gd9tzq.fsf@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi Zijie,

> mvpp2_ethtool_get_stats() starts the self-rearming stats_work even
> when the interface is down, and only mvpp2_stop() cancels it. If the
> port is down when the device is removed, mvpp2_port_remove() frees the
> net_device, which embeds the port and its stats_work, while the work
> is still pending, leading to a use-after-free when it runs.
>
>
> Cancel the work after unregister_netdev() in mvpp2_port_remove(), and
> destroy gather_stats_lock only after that, once it has no users left.

Aren't you treating the symptom rather than the root cause here? The
problem comes from the fact that get_stats() arms the worker on an
interface that is already down. I believe the stats should be retrieved
but not re-arm the thread in this case unless mvpp2_open() has been
called.

Thanks,
Miqu=C3=A8l
