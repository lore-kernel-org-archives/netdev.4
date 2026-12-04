Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351645;
	b=X2O7RzVYiT51nCQTjOHPCzuOVKeUzRB9GcrXh2tRqxCO3bMXzZhqifpQiJxTdxEf+gse
	 bVnJQuCpRU0r5lMcpG49zL62mx5+FadyAJc3HuTJDZh5TSljQyzWexGTlnWS6bKpRz0sF
	 B2yOoNAUBoSPti54fI89op0/dQiVnHLpA+oXf6ImFWWRMWnLT9jLNIJTEH+ufHIAUUdC7
	 zBFwL0HGGw9uMw/WHdxOnY0Hgm2reaDx4dpYeXy3x2TOmOwg+9Upj7qciO3eZwHYoqZ8U
	 pT3fk1CgmPHCNr3x1mWj1c47DdIoqfRW5673NJ0J0g2NalfPnOWgGL1oNmxumLoloAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WptxTMGgN7Vi1bGqrneJ+n1OoWP1RDU8OlX8J6a4Kvc=;
	b=4AOsOnWqMJ6h7B/P02K0ayf0gRv1JoMB6+UpFWJb+BnQY/loqC7nxRZB4OHihzhT1vgC
	 HCBd+X0IVyWAq6qLrNi0bWbFrvaEQht/DlJLguAWBPlOFeJMiskPpqstxteETJSA6+cSy
	 XB1aRBWw2ps+enbuvcBRjAf4IVEYCSyNy/I6s2nBRrpyhQgNpeq1Ssx6QDv8LvAZQPQpU
	 ilebjxDI/6PGWBuPPTkUVgSigFRvn5KUqOOLjKri7ShhGwqxq9Sxsxm6pxebu86CuSarb
	 Ale/xRjzNk1XLno4V1OeuxxCTDGXb9CQXmCmFHse0WkbEw/upH4w+jL4T9knt8YswWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S95Yu0tB;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AF9606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AF9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S95Yu0tB
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0464dd6b6so3681765ad.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 18:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796351644; x=1796956444; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WptxTMGgN7Vi1bGqrneJ+n1OoWP1RDU8OlX8J6a4Kvc=;
        b=S95Yu0tB33YYHuspqbeiQlx80IYnZG9zgGUU5H+zS8uuLzpbsvPA2qx+AK3law52rF
         vA/FlS49wu+uzXCJ3YOgBgHbcEN5h6RlPe01czDIa+th0j0SOdefcyMJRUhO+mZsGGPp
         qx0OokqKayYqF3SNHNRFadqUTEL61VhnmNboXXeVpUFFe/Zn+ZVf73g3q1KTk4fsdnc4
         e8Su2gOZUbcN4n1gXzXtEgNSdXG97o7+HU1tNtmbJT6k3VBWsClS7WuI9aHcwAruKOZd
         IiQU6DLC0osQztZkyh/YeikpliUjZRt1P9MXBwewj11KjZFZPJ5mcOqx3P2vy1PGqaHI
         ylsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351644; x=1796956444;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WptxTMGgN7Vi1bGqrneJ+n1OoWP1RDU8OlX8J6a4Kvc=;
        b=hFgmqBuUpsjrm3WpqEqNJ3afhpgvkhXUKpIjHN0fGngSrD8P/SMEm0G9sPNgT3WGgH
         RRXk5iG7+axXUkdK5tDQURfzjFkUh5Ehy5GdiG4/uoBKgtUjpKwBnhpJiSENNVJIiG0q
         8Gu0DUh9Qy6fxSVLm7RqevCmpaZ12eHOpsgudceJWvl8eGJJvOX5xlVY3Sd+TF20qpzC
         /M2N1yZs9Lq53O8OR/6IZPnBKkgxPRuT3tF/0r9zxbJYNYEb81zKAQ2c8k0xZ2OeIXfP
         SwP6yVPkL8wJSyJDfrVwVEnIBv/VLFLYloWonNQfV5iAcGbqur9xWMWta/ro640ji2pf
         rR6A==
X-Gm-Message-State: APuU4Z8NW1jdXPQ+GoBVX2mK0s4oj3PPThxZ6cQ8jfdDC+Srs5HVgXnZ
	6VBMbtwF81f9RRFMKqzlAFbmIX4Erp7kZ97ErOBqUc/uOgw9DsjKcq64WFBvr0pH66wf3a76A75
	sFQ8L
X-Gm-Gg: AZFdTZc0xnEtLwP7cpcKxb4epKmMNYMJYHulj+wugEaDO2ndbCaU5qIPWugM1dHPHuI
	fA5oqLRU+ayb9mcsHF/3LAUk8SYXGx+vlQBifIERGn5S+TvmiwJTZnLNsJqJQHQhDetnNBna0co
	PfLjLuG3te8+mHMwVHLwBG+vNEM3Jk3BVZB3gn2KYRKr2V/5t/3pw2PcDVJ8tbhFmD078VnrzM4
	uxr3ay/DakZYX6u+QcjRUNb/iJ11hrN1idw8jbItDbGk5pwjNKO1Y8ow58rgBtqP2AocJ7CR8jr
	7bF/ShiH8Du1DIG5c4hbbXr9fbUSn9t5X36qKk8OIk6zN1XBJnzC0V5W1EZJTpoGvsegeTYq3Js
	muEEn6Ic+SN3JUBtVBbRKyCz7KFuN2w7xPoIBtcyNaXGsnzaQXGyTMYTIDKil9e9LBIa1cqJ/X6
	y7Xfji8d0/aprvYErbZEZdKYlKxvwz2HIgvFng2F5wCf38I45vc9U+CfCbOwYa7HgVHfEW+jLiT
	Ff3DRj8cgxV92v4Jhb4WM0ilqud0VLUvfXQcxh0INogzdGwMt/4iN3TUAseQzAB7Aogn8v6aIlU
	uHyBAtp+0AY8m05sffmkAuvoyeo/p5l1b/EoiVFvaA==
X-Received: by 2002:a17:90b:4d0e:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b5e065796emr478714a91.10.1796351643859;
        Thu, 03 Dec 2026 18:34:03 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:55::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm6875802a91.9.2026.12.03.18.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:34:03 -0800 (PST)
Date: Thu, 3 Dec 2026 18:34:02 -0800
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
	selvin.xavier@broadcom.com, kalesh-anakkur.purayil@broadcom.com,
	pabeni@redhat.com, kuba@kernel.org, edumazet@google.com,
	davem@davemloft.net, andrew+netdev@lunn.ch, horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v7 0/4] bnxt_en: Make RING FREE more robust
Message-ID: <axImmkblZClXc2pc@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org,
	michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
	selvin.xavier@broadcom.com, kalesh-anakkur.purayil@broadcom.com,
	pabeni@redhat.com, kuba@kernel.org, edumazet@google.com,
	davem@davemloft.net, andrew+netdev@lunn.ch, horms@kernel.org,
	linux-kernel@vger.kernel.org
References: <20261202185628.847699-1-joe@dama.to>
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
In-Reply-To: <20261202185628.847699-1-joe@dama.to>

On Wed, Dec 02, 2026 at 10:56:21AM -0800, Joe Damato wrote:
> Greetings:
> 
> On two production systems, I saw the following dmesg pattern:
> 
>   NETDEV WATCHDOG: transmit queue 0 timed out 6073 ms
>   Resp cmpl intr err msg: 0x51                  x20
>   hwrm_ring_free type 1 failed                  x12
>   hwrm_ring_free type 2 failed                  x8
>   AMD-Vi: IO_PAGE_FAULT  x3
> 
> Since v6, I searched our fleet logs and found the same pattern, a TX
> timeout followed by RING_FREE failures, on two more hosts.

Aright, I think I replied to everything Sashiko had to say. IMHO it
suggested some changes that are good for followups in net-next.

I suppose Broadcom can decide how to proceed here after reviewing Sashiko's
complaints?

Making the free path more robust turned out to be much trickier than I
originally thought it would be.

I think if this series is not acceptable, I will probably abandon this work
and move on to other things, so I don't expect to spin a v8 on this one.

I totally understand if this is not acceptable as-is or has bigger picture
issues (e.g. do we really wanna disable DMA if the FW misbehaves and make the
device unusable unless it is rebound ?).

In that case though I'll prob move on to other stuff and keep my fingers
crossed that the FW can be improved instead. Either way lmk.
