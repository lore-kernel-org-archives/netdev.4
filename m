Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319919;
	b=kFRdbw/HAuKq6oJWzsmkeYF0dXLgyKaAGNRRyOATAGWVQWDvu3nbw5DEwEB+Y/5Z4wI/
	 5EsP2o0J9JnunugDaL8uGhKsVZDGwQexCW6JNmLeeb4Nk25CZE2cxOjXZEET9b7bcFu1P
	 vutwF51sWZnDMCBJSEcR0qhpG++62lhWNuMhCu2Jy7MRRC+pMC1SQmm9CSAMNSa4BhGOI
	 Brl0Sr1OZ0Suslr8SgoJOnu5Z9Sk0xWanJ2S+M+/fU7G+kJHtxBETzOTKXnOvPU8oCn6s
	 Ry/cy2+b4WMCUeamI2FVdeQz87Q4CTeAu98zJIsK7puwiTgOj+tLEiTv8BYy+xgH8hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319919;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=hK/Vvc65FWWhl6X7F/hT4Swqi9M5TKg77kQOFNq/AcQ=;
	b=TKkL4fphG4KLSsh2mCuwOB4VS8HEK3mzIbNacrDzAE0MbLFMWHgtB2YuGqUge/rbPab0
	 Mspk4/3M1yPagY6t1VJQ/uaB1nYBOl6DHTMKciOWz5cMABHCobBn4aADbph5D0VZxOyPU
	 +CrYZJdQpaaZrww0brBjQ0Jdhe68yOP5VPvL7ffr7RuPeXAv45/umLrK5/Mle0BIrFf2Q
	 h8k/yG/pvFZGMFb8K2uHe5J3dwkJP6cBQql9j++yNkfg34PuXiNQVHn2NTjB/gw5/ijot
	 23xrMG7y17Wt/bWqnlk5lH0JGM0NdLEAzHSEjYOizP/YgRNdZdCwxFgu79l7ZR2yjBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xsNRDxZw;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EEB606A321;
	Tue, 15 Dec 2026 07:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EEB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xsNRDxZw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 66A894E41953;
	Tue, 15 Dec 2026 07:31:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3280B60080;
	Tue, 15 Dec 2026 07:31:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7B502103C1C47;
	Tue, 15 Dec 2026 08:31:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797319914; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=hK/Vvc65FWWhl6X7F/hT4Swqi9M5TKg77kQOFNq/AcQ=;
	b=xsNRDxZwmvfgEHs4FvEhM3nJZF+A7xIqZTsF3bQQckkYRWrDKyXU4HFa5zOg504Za3FxyZ
	39HAEC8dAVYnbvzReKQRk1gkWi0WgIGcJs/dcthTIL4WuQPD+9Rnh/Jo1uQnV/Lt0KpWlj
	mLoSnamozC63vFGVlReol7fNqzk1Lx29fXOz8B+1d0QUMyJwpH1e15w8wlBOZlt6NsbGmj
	ek1c5/W9lh21NMjX2U5iKtV0amCasjRyfpRbKkVzHISJ6qfUmdBYF1aTvQywArfPTYeqyy
	NkTvyrLhzc7OWsSDSVxw7J/Ucxt9n5uUJmvCMQ7WuR9yNIfpl1VZfrTSo/8UXQ==
Message-ID: <1c679763-0a5f-4241-b100-d0c8c777ee04@bootlin.com>
Date: Tue, 15 Dec 2026 08:31:44 +0100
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
Subject: Re: [PATCH net-next 0/2] selftests: drv-net: Add a EEE kselftest
To: Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew@lunn.ch>,
 Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Heiner Kallweit <hkallweit1@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Florian Fainelli <f.fainelli@gmail.com>, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <willemb.b28a4a925e08@google.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <willemb.b28a4a925e08@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Willem,


> 
> This series failed to apply on current net-next; please rebase and repost
> as v2.

Yes it depends on this patch :

https://lore.kernel.org/netdev/b8b7363f-31de-459b-9afb-8d0055996709@bootlin.com/

I thought it was applied, but no, I'll resend.

Maxime

> pw-bot: cr

