Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637566;
	b=Fx7T9yclLbCrGYYJMkCO8Xs5T9tTBfQyX+ZxWG6lHpAMan4J5Bh/Rp8l+kRf3LOPjbK7
	 69GsbSCHbuVkRppXMOSNQkDtjISkgHqJeQuY805Ahhb7jOw2g9lCHCjq6MfH0gwPuRFEF
	 5h0PN3Np2cnTv9RypGf/8GJii53nZQuGPuwNA+IYchoOlq5IpIE2PsiEqdYYUEuC7viTn
	 MiGHNzR1dtwrJPPUkBFEV74pmJxsfpkf+DlYMBdRYLUjZGRjshJac5YCczdTIQiFQP9/j
	 NgvW0muA5F/6rK7GRL00zQp/3HTxPH8VHJYBrGvkxGDcORKa/2y+QdANVwanId/AdEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=N0Y5mYvrBImzVqmuJu9s4IL18HXploTYQ4HaaR01yeY=;
	b=H9/3G+bAOZ61v4FSj1XKpqTV839vnXuF7Wa9SkgyDBLRWFUPyb1UE0FlHW+He+PfTvKP
	 9Pi6n/O2ohNzlGgmkxuBhqOZ28osOQvY6jjWQgR2rmvrSqpVMSJYcay/cp+UH8bQWuGkX
	 AlFKB6SMpRSLSX2mYbJY7jWhfCHsIlEYQ77eCplRe1wBSlcvFLuvgamYaRCQdxu0X4Z+u
	 7TxLJmyFnnJX+AOSEAKRchkw62q/bTgc4ZWQ7F5tKn5iQJL7qM0lPC9Kuedn16LBG8NDY
	 Tl965XDJyFOVrmcb19QvhTrVSvlezDyTYD7nMIjLKTezk9FM1+ng0XmlLBFW94kR7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9oLM0L2;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE248606A326
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE248606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9oLM0L2
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490b7266f7bso359805f8f.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637564; x=1797242364; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N0Y5mYvrBImzVqmuJu9s4IL18HXploTYQ4HaaR01yeY=;
        b=A9oLM0L2IFTn9IZVhM7ViOrAv+KZ2Z0VrA1XUcirJ8hPJb7ujDznJQ1+rTcNLIE5al
         nxiQpBwrpsRjM8wnZ1atyGtleys4Jqs/mVSq66UCHqADgQ9+mUZ1/q3sxRwmkHKPBash
         Q55cmvWddgWfbkatrrtVlQ/55OGU7i8zO56QBrIGM8sLk8+yomSkQ84f1zrnDxdXwayS
         yDzEbd/By+Okb64JlvIESf4WDJhxJwPOM0wY/hUXxzZwcl6pWkl1D1jrzP09hjw1MvmT
         BhDecCad8Bi7Lkgz53YoObLO5B6MR+T+D7Peut3d69Y9Bu9Nf5liUwHOWep8iGSY2lVI
         n0xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637564; x=1797242364;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0Y5mYvrBImzVqmuJu9s4IL18HXploTYQ4HaaR01yeY=;
        b=Itg9wIlmyG9pD2lyppotlbw9ycEnGSddGQrWtZ8QW7884FmWe8Pp8extRvD4YfcvFU
         7yI2cpLutTZfve92dY8uUPtZNJGlBrT8lyOe/gw1q5rYCjuTnf5t+Q225z4ZA1mQAbXn
         hYBXdd+MF4VvNnQpv8zo6/S1kTHbjG0FxsJHPGTdkHTKvTtIgKOKweHjkJQJJ6xq/0nv
         UbgAtjPxCC+PndM3GrDZhgV8CWtYt5rBNb57rZPi/xbjDTigxU/I05JLCoiBF+RYi0OU
         h9eTnOqpDZy1q1oJBKvw5fZDlFXmIK6iyx/sOK7pOMMcJ2aqFUVrbQQ9ByTQLcAiV9JO
         mgrA==
X-Forwarded-Encrypted: i=1; AL+hErG9ZtoavJf2PpURepUz0EkUgu8T6mMS9lobUUlEKe6eKDmohpWIZMX229V4TckCjfbEvkZNmac=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jTUSHZEoeIK/K0zJqcszZ0sUUrPYRQwrSOaodc929+LAaJWs7
	VJsGHDY/5jPUgsFokYgot3jiKeRwHMJ5SuSMNNEf2NTpyqe4ezVSZZzJ
X-Gm-Gg: AZFdTZdw4pITOize2/c4ZohdC8d+LMqn7MHzHokf6SiVYv09/5aKHk71SAgGN0Oewdf
	78XEjApDPqft0WN1492XGaMBELrGmPqsu74f+KfcYD/UziAUln4FYukq0AROGRvv+y2Kbe7y4Q2
	i8bpuo2RtUpZ0w2ysWbK25/f86CDKAd6HSROUgItaJGl1T/bbltp0qCTCf5dopuawmyDcNum0/V
	ItJrxqJYMoZ620zmdkHLJE0YmJuNFaVWJr5y8G622Sm1aqm08Zpn8FOFZn30EOPRHvBYXWwvQwR
	Jk9ejgAfheH0W3gbI7PW97TK5bHfQizOtYBdFsrhv6P5I1kKmIrp3DPkKSX0XR9Tz06Ygj0xLsZ
	2iypSNSJxbuiPOgDQrfcBzNLIvRyglswqWRAAntexGqCcdJfmOMnsNl1RrqmW47nVVi4cmoIdsw
	ihOzqCjAyCobJP21eVF+W7MTY8V2Jw9RFHPw1LZWzDIrHJt5edKkLcT1WHiERO2UkviDmONhqiv
	Cz7Ur7d6Zwh35g9fgq3kJTY+Vls0ejfcSMQokBDRbsFYyfoChjvUMwQIvY9ojwUqrZz8hDmJkiy
	d3nVmZduuPnTCd+N2zqK
X-Received: by 2002:a05:600c:4754:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bbf10aa453mr146778965e9.2.1796637564144;
        Mon, 07 Dec 2026 01:59:24 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:9a7e:f3cf:f681:8e3a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1714d53sm134037585e9.1.2026.12.07.01.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:59:23 -0800 (PST)
Date: Mon, 7 Dec 2026 11:59:20 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Pawel Dembicki <paweldembicki@gmail.com>, 
	Tobias Waldekranz <tobias@waldekranz.com>, Daniel Golle <daniel@makrotopia.org>, 
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 6/7] net: dsa: undo a failed bridge join in the
 order of a leave
Message-ID: <axaCzngXjsFQaQai@skbuf>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
 <20261206100504.1409651-7-julius@bairaktaris.de>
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
In-Reply-To: <20261206100504.1409651-7-julius@bairaktaris.de>

On Sun, Dec 06, 2026 at 11:05:03AM +0100, Julius Bairaktaris wrote:
> When switchdev_bridge_port_offload() or dsa_port_switchdev_sync_attrs()
> fails after the BRIDGE_JOIN broadcast, dsa_port_bridge_join() sends
> BRIDGE_LEAVE while dp->bridge is still set, and clears it afterwards.
> dsa_port_bridge_leave() does it the other way round, and drivers that
> recompute membership from dp->bridge in their leave callback rely on
> that: mv88e6xxx_port_bridge_leave() rebuilds the port VLAN maps through
> mv88e6xxx_port_vlan(), which still counts the failed port as a member
> of the bridge, so the port and the other members of the bridge keep
> forwarding to each other in the switch although the port is now
> standalone. The rollback also sends the copy of the bridge taken before
> the join, without the tx_fwd_offload the joining switch set, so
> mv88e6xxx skips the remap of the bridge's virtual device in the PVT.
> And unlike a leave, the rollback does not undo what
> dsa_port_switchdev_sync_attrs() set before it failed, so the now
> standalone port keeps the bridge port flags (learning), STP state and
> VLAN filtering of the bridge.
> 
> Undo the join as a leave does: take the bridge as it is now, clear
> dp->bridge, send BRIDGE_LEAVE, then reset the port attributes with
> dsa_port_switchdev_unsync_attrs(). When switchdev_bridge_port_offload()
> failed and nothing was synced, the reset leaves the port as
> dsa_port_bridge_leave() leaves any port: standalone flooding without
> learning, the forwarding state, and VLAN filtering changed only if the
> bridge's setting differs from what the switch needs standalone.
> 
> Fixes: 5961d6a12c13 ("net: dsa: inherit the actual bridge port flags at join time")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> v2: new, found while reviewing 5/7; also resets the port attributes
> that dsa_port_switchdev_sync_attrs() set before it failed.
>  net/dsa/port.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/net/dsa/port.c b/net/dsa/port.c
> index 7ebdc9ce6b92..f07064384f34 100644
> --- a/net/dsa/port.c
> +++ b/net/dsa/port.c
> @@ -548,7 +548,14 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
>  					&dsa_user_switchdev_blocking_notifier);
>  	dsa_flush_workqueue();
>  out_rollback_unbridge:
> +	/* Undo the join as dsa_port_bridge_leave() does: drivers see the port
> +	 * out of the bridge, and the bridge as it is now
> +	 */
> +	info.bridge = *dp->bridge;
> +	dsa_port_bridge_destroy(dp, br);
>  	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
> +	dsa_port_switchdev_unsync_attrs(dp, info.bridge);
> +	return err;
>  out_rollback:
>  	dsa_port_bridge_destroy(dp, br);
>  	return err;
> -- 
> 2.53.0
> 

Please review this patch.
https://lore.kernel.org/netdev/20261207022358.37700-7-mmyangfl@gmail.com/
