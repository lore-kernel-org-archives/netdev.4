Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782897;
	b=j26Svpzpgm+QrD7BuisgQJNlA484dTfYdsO36z5FfXvlvCbW5Esx1C5fljddDB7/eVXo
	 /5tfpt4X47SIGN/TWfqbwPFYcgEBn1kVw/VnQXnV9zfzKemabjukejCRCGmxn2uWA1fP0
	 zmEzGYrU4eVUFH5sFdRLmfYNu4SWfsvnh12nTBVaAxzHMpQ2F+q+NKDFA+fOJuby2P6MQ
	 fPYS8Luf7dpjsrjoJfyFwOK8E7jqETXdwHNfB+1ZLdUIy1+TNqSELIehZ9bSWyDSKJjYm
	 9IP9gZagoSqpf5/+k9GZKpVFgaT9cn5+4gzmPL2YEI6upES/byqXN7Y4AnTN1ESAxXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aOnOKHmIwF0QcDcFLWT+4c0l3MaUHYdpZbJeRdzwZww=;
	b=TYgn9OA7NccXpzJQc3Fm6HXO6a+Ckh+p575E6nvYa2OZDVRKn3JR0kIvVxs4Qn7oKMuE
	 NCO+QOSIiU6a1jzAGEybSCp5u71MnQa6FsJGMFnBNAUjH+7wKvmBaumUTxD05zue0WAi3
	 N0Ua7ZzDuxjIxsx/ckiBfdzLNpIWavHDcGiqKD4JP7XPqc1zp6L0ElpfQRpLi3Vz6lJaH
	 M61GQOHrHITHaEA2Tnog6xJqMbjEnN0kjxvGUDDWwpM7J1vZc5B/AWs5lvvOaE+b54OJV
	 lecMjRBCULJCK9gABc1vUhxbeGCtMVed0S/bGwPoO4Rsv7T9VPD0QbOlESHmnAa7OrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Liuo0I7m;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79895606A335
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79895606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Liuo0I7m
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so56146085a.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 18:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796782896; x=1797387696; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOnOKHmIwF0QcDcFLWT+4c0l3MaUHYdpZbJeRdzwZww=;
        b=Liuo0I7ma2QnaGqmxQAjUCY7g7i+K6inMEbe3yF4hV6t4vG8c/8QJ+Gz5dfBgC3rgS
         hudxZ+gCl0ZBDJv4X6GtshSLv38/V1cYo0lQ2QlZ5fUM+xSgnHLXAmbmEGCgePtsBjHi
         HzA4xZh0tXii5OnY4JdcbInBxCfczZzLlajD+ufrpFm2GqpG2MyWjjR/6zbEMScqac3f
         s7t1RI/Jrh/18COEJ6UdS7rBMoeBc6ZMvTtr0Q2SjBmyuK/Kf6b9ripI5HPajnh7Tjs0
         xUMOTDaIgCQLYZcG3vUYzaaEwf4pMfwvMp3KWYc2jxvsA6AR+dcduVc2K8j85DAX2kuC
         a4xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782896; x=1797387696;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOnOKHmIwF0QcDcFLWT+4c0l3MaUHYdpZbJeRdzwZww=;
        b=t1qtxUnqdF3PTmN8DJ6lQOWFiGBsX0JXsUcGSmYPzbYbxY60si6w78Ud8Xme0VdbaX
         SUvMKbZrtPs0Lf2AI+qFUqFda6g04twwhe+cE0Rg7MRZhTTTLul9xXPGJ1WE6W6+M7x5
         L0ZyznE6EzJPldhzjKS/cmhb7h3Ln6vtipEk1uTJM/eL9UsxcNDDVwDg4gMPL37aHnb1
         5ZhHTCa42UNyz1VpCF+huOTBQEUCeCcRZNe8PK+CsjR5W8mcywadcrk0mgH4lY2kMGyx
         uiSuWMH+vWDPNvl8qmO/JYbYfl3aRu5kon57BRJ3sNH1EOyWzd6N6edyK1vVKPXcN9CH
         fW5Q==
X-Forwarded-Encrypted: i=1; AL+hErEUOdL7jb0kRPv4HqSHgB/YvmwZzvgmC4yeTKI7atNOWfjiJfRnRBmLJ5pWga4edglZ+185WQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bf8gqVVf4CQBY+5LxNM/H2gTQI6WlbgUIwP1QX/R0fD+ZmLhu
	GXmjfnqxwBNtOt2ZG+ftQefqE8YtEYHER3rKzvJI+s3r1rhCo540rzAInsa5ga6NTzD9250l3NL
	JeGyht/imOA==
X-Received: from qkhb20.prod.google.com ([2002:a05:620a:4f4:b0:93f:6448:7e42])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4483:b0:94a:a39:6fb7
 with SMTP id af79cd13be357-94ac2d4d108mr264340285a.46.1796782896298; Tue, 08
 Dec 2026 18:21:36 -0800 (PST)
Date: Tue, 08 Dec 2026 21:21:35 -0500
In-Reply-To: <c5ecd118-e175-47d1-a885-0ac2690cc2f8@lunn.ch>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at> <c5ecd118-e175-47d1-a885-0ac2690cc2f8@lunn.ch>
Message-ID: <willemb.2391518bd5ad5@google.com>
Subject: Re: [PATCH] net: ravb: Honor the promsicuous mode state on device re-init
From: Willem de Bruijn <willemb@google.com>
To: Andrew Lunn <andrew@lunn.ch>, David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Cc: paul@pbarker.dev, niklas.soderlund@ragnatech.se, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, upstream+netdev@sigma-star.at
Content-Type: text/plain; charset="utf-8"

Andrew Lunn wrote:
> On Mon, Nov 30, 2026 at 08:28:55AM +0100, David Oberhollenzer wrote:
> > When the device is initialized via ravb_emac_init, called from
> > the ndo_open implementation, the ECMR register is initialized
> > with a configuration that has the promiscuous mode bit cleared.
> > 
> > While this may be desireable for the default case, this device
> > (re-)initialization is also performed e.g. when changing the MTU
> > on a running device. An interface that has been set into
> > promiscuous mode (e.g because it has previously been attached to a
> > bridge), now silently drops out of promiscuous mode, but with the
> > IFF_PROMISC flag still set (leaving the bridge to no longer forward
> > frames correctly).
> > 
> > Make sure we honor the state of the IFF_PROMISC flag from the netdev
> > when initializing the ECMR.
> > 
> > Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
> 
> You are missing a Fixes: tag indicating where the problem started.
> 
> https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html
> 
> 	Andrew

Since respinning anyway: also s/promsicuous/promiscuous

