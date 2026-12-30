Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643354;
	b=HKDS98G6a8ccrhD2LIzifC67+M16Z2npKc9cHEmbMrNKZfAhicW89hQj+OXmPvao95VZ
	 D7MO7vtCs2M/ITXEhH511qm0fQLYvqh2RpHYaPQovOh9mJhqO2SJ8EbcoCHRTCBi3M9/M
	 MTfiI9+oO1bRpR2auWqzKU9IN2vTXdDUnmbAFGZICLi4rolE2eTIgT/nPJKOVHPb0AhKL
	 z+h/zcFUSVKoRTW9bWAIeIH27WrYnU/l5Gr4wEgQP/Iis0TMTxsm0huRx9tU848fhsaW5
	 W6Fy5Upmvsr6ZvoerVTpucAEQYzPaprohZmBQRvcgSRrsmyleCjBENUdXX08qLi0QuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ffN6ZZg5ld+h3SrNsotIzTrkso8KJ3b1sKpXkGZr+iU=;
	b=Y5Gyo+QT8tcQxBizKSdi3OqW+ZY6FIM2BsKGkGZFHkxwdYfMClZCzpkBDfaVgqS4rmwN
	 cLd6WjaaTF/ZOGqCBtl/dPPv6GffSvv0usDZnFHS5zNs34TONAz2MxG2LMPTqYcQUvijX
	 MCEBVO3JyXBL+j69sD+jZYRg7gKpUdwvXBh97KOI7B4cv2fC0gbJ7aU79mNOGhvAU93Ig
	 yygqTx5zra5Zwcik75ZYUGI4qaKI1s4soex5B3esQ0s87KEDyH+SFZkySQFlhQuPxBOqO
	 BtIXPXpAW6bW3qYMwsRi7e2HMm0y6PrrslRMR2yVUITBSxqJ54AL7VWxe49HvArpGoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jafJmcK7;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA134606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA134606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jafJmcK7
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5624bd88beeso15143151cf.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798643353; x=1799248153; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffN6ZZg5ld+h3SrNsotIzTrkso8KJ3b1sKpXkGZr+iU=;
        b=jafJmcK7TchDm7ydh64ERedHdotqiOZ1hxxv9XW/bFYycAH5Ti1zQ5p3LQbtfZzgnI
         d+a9U8ZJeDk6IITEuRcKUzDVqyueYynNglFWlzuY+60/dNJIJKAdK7V9ENuSUQdfoylH
         i+zKpsO7TJmRqadksxRZ9UdIUwwZ398xgRccGuWBzqbMOq+XbMgXn2FQ8rtBVzLRTw0J
         nmNlrtJzJoL9rVkvYUC6mR/b4BnLdHao+Tev4OSlbMhofyAK6yqI81wlX8BOqjSRK97f
         gewa/SiEI8u8CV+uHp+fOwlHzXFUlPt4GQUb6Og3EL1LydmE5EhbysdIIBQKuBoZmpf9
         Sp5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643353; x=1799248153;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ffN6ZZg5ld+h3SrNsotIzTrkso8KJ3b1sKpXkGZr+iU=;
        b=cuMzX/GacPlq1Ev9tRW1POhmQYdX58b08G4Asn3e+kdgBIkn5hVbXAJEJvIZ+WdI1/
         AVFS3hJ7MW50kJwCCUDLFwmZaHK30A3tZyBJU9S6rhfuqKXa42VRUXw65wWIh3/wM9IT
         DMCLDPMZEX8Zn6Ljnftx5oAYLxC9NlAF6YckO07wxqahCEod3cSbvgbFJ65DX71lfh2S
         LgE6owHoY8EdmxPBGtqThPRXWPASlIglVt/Iz8Nk3EhDftWc0HOyaF2wEkhtRV6cDS7H
         lpWP7LoTtufiSEArF3XxTt+Q6g8J83JVOgxRFo31VUe33bPfzQaJ3dw+ZE+BcjEKn/DS
         1lNA==
X-Forwarded-Encrypted: i=1; AL+hErFa3CSmnil0gVSiwmQOtAFVvgKf0reIm+x4gXvEtMCNxe5MW+ENClx11gczn38DggzctopH+cw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk8o+HR0ik7jrSw59RwY6QBucEZ+lpAjW0O9U7uAfadECtf5ep
	fli9GthNBdC8soGFesLVubG2J0BCJEPGsKFOtsHz32mVp2guFbkVZaKxb8n397wOWf3I6un7ic/
	NYq9QL6r64w==
X-Received: from qtpp13-n2.prod.google.com ([2002:a05:622a:9cd:20b0:55f:4290:95bf])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622b:1d4:20b0:55b:f621:e7cb
 with SMTP id d75a77b69052e-5608f46348emr359588511cf.21.1798643352531; Wed, 30
 Dec 2026 07:09:12 -0800 (PST)
Date: Wed, 30 Dec 2026 10:09:12 -0500
In-Reply-To: <20261227.bug105.2ce961a6b6ae77d4@jaeyeong.cc>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261227.bug105.2ce961a6b6ae77d4@jaeyeong.cc>
Message-ID: <willemb.12c73285202@google.com>
Subject: Re: [PATCH net] net: linkwatch: look up the lower device in its own netns
From: Willem de Bruijn <willemb@google.com>
To: Jaeyeong Lee <lee@jaeyeong.cc>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="utf-8"

Jaeyeong Lee wrote:
> default_operstate() follows dev_get_iflink() to find out whether the
> lower device is the reason why an upper device has no carrier. The
> returned ifindex belongs to the netns the lower device lives in, but it
> is looked up in the netns of the upper device.
> 
> When the two devices are in different namespaces, the lookup finds
> either nothing or an unrelated device that happens to have the same
> ifindex, and the carrier of that unrelated device decides whether
> "down" or "lowerlayerdown" is reported.
> 
> The check for iflink == dev->ifindex has the same problem. It is meant
> to catch devices without a lower device, but ifindexes are only unique
> within a netns, so it also matches a lower device in another netns that
> has the same number.
> 
> With a veth pair whose peer was moved to another netns and then brought
> down, /sys/class/net/<dev>/operstate shows:
> 
>   peer location, state of the unrelated device     before  after
>   same netns                                       LLD     LLD
>   other netns, no device with the peer's ifindex   down    LLD
>   other netns, unrelated device has no carrier     LLD     LLD
>   other netns, unrelated device has carrier        down    LLD
>   other netns, peer has the same ifindex as dev    down    LLD
> 
>   (LLD = lowerlayerdown; unrelated device = local device that has the
>    same ifindex as the peer)
> 
> Use the link netns provided by rtnl_link_ops->get_link_net() for the
> lookup, and treat an equal ifindex as "no lower device" only if both
> namespaces are the same.
> 
> This issue was found with static analysis.
> 
> Fixes: 8c55facecd7a ("net: linkwatch: only report IF_OPER_LOWERLAYERDOWN if iflink is actually down")
> Link: https://lore.kernel.org/netdev/879af1e3232451feee4a306c1e757bef188b0ee4.1600770261.git.sd@queasysnail.net/

This commit misses your Signed-off-by

pw-bot: cr
