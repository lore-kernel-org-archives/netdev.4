Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868420;
	b=jnEhUSN4qs3fnTS0dKOqpqbgWB9FuTmjFVMnma+iSKBIQ1+U1LyHYrVJj1IrGCoC2tMs
	 fVnI6nrFGpZ+uUmswnh1orpZyLmJa+Wv28js1txCgWpj/nvfxT+IYjrvnUpT3DnkMldol
	 bv6yYd4bWqxkKMtE4IsJwYMJdh2JxnFkWFthO4bEghCLfALGP+KOmwXF6z09xyK/Y+AOr
	 awCBsej8icWBuk7is5tKiYe8MjKJnh/CD9yLWIWbqdh2U45M68u6D0djf2lpKsgf4YHVk
	 EU5/OfANTKS+NpcJ5mRdA/lUftnFWxJ9C48xj7pSXoSO8e+GIWAEsPsap0O88DB4RIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kY5qMM6UlycZ0W5v26fzRwxQfpxHxvqenZW6hWAFHIg=;
	b=0NlMQgnu3y+DQcsvdKAMxOjkiTQdSBFqtwV9XidwXzLDyN9V/1blUGZTikxbM12KEmU0
	 0qf0OQY+in2I64cabp006IWVxjl6+70/1Za8lU1rOzIgfQDlnZYocJEiB3xMOhTqPrRdx
	 77QXGQXqI6fMnbnOHwLaunojRLQ+CHWXgJMfaPV3KlzENub+TuLBkBxLw61bz11R13faw
	 nPwKJ0nHbsxZygUJJSk5iu7vzdoiKIiLUfHUEQP3nJDzTyuSDvHiSMvaEgRo9960uoK3N
	 WUxjwdHL2g5ND4CEJTCQej6jZMrUF7CHlBaXzC4etyNiJkKgiWIbVo4OUNOB3Vvinyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PagUP6Ah;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EFA606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PagUP6Ah
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dd642509so34380476d6.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 18:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796868419; x=1797473219; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kY5qMM6UlycZ0W5v26fzRwxQfpxHxvqenZW6hWAFHIg=;
        b=PagUP6Ahryjz6oDhgtDRWREmDJRBxf/oRQ+KG4NK2/UCOP/lKAiVV3sZ5QX5UyTKBY
         IQ9mjsm9rPAkNEynX9qV4gpu2H65uKBZ9ivCUGX6NUhjlWRX3Zcq17X9dQ2I9blCYW1E
         /nCI9Yu9/61BAI+oFvDq1OcsxfUEog/aDTdTygWpzoZFbYdxUo2EDEJF9ywGWv/wGIDs
         mgFJG1hCvKVmhdELKqOj84W00Tl1njbn56DcaLb3dHtv/0kXYBe1NoWSuahP5Ipt5uLE
         MIHvkf9UQWgTGBAf0oN5P++fiqM2XE8FTnCKuEWGX/VKPWBxe0gRkpPzfegkB4AaYUBp
         cbnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868419; x=1797473219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kY5qMM6UlycZ0W5v26fzRwxQfpxHxvqenZW6hWAFHIg=;
        b=PCW9RWJLwPFlBGqbbADiTcmgajCxM65v3R2fPdEuRTz9z58zJ6tvZPDf/1vrTS443T
         lWwg0d1NXnemapD5udPCTUA4vBJQdwr0CpmtgRsOdEtae0uvkF9gab4unTzKzGkHXp1F
         6G5n0xtv/8GHWbZJYZtPyBaDhpMS8u6gVNlv/eqNpDrKwzLm/Z/yzUivANIQunK7NAod
         uyuCnhKVrrpBaXpv4WDvhhvpqm4iKuj5BWMrJHQQ0fKmrYvAVlS7WOVrMS5WxYN+H2cy
         PMBOVA2XWQeE0LPMKrUpaVjEWDICF35xu2ltoBbnwYSg80gQ/I+uBPm7GLKyR385tWEC
         0/4w==
X-Gm-Message-State: AB4q+uFGfOW7+BeCKFQIpIOU3k0HPU4eGQ8drShA9jvVq6buA0QTKnw1
	wvkYo3XsWkc0YWOop2p5HizhFpsslw93sazGXi5h1Dj9LAm9PgRxAXpocflMN3sq3gekYBG8qHh
	FGWjjiwK3yA==
X-Received: from qvbml2.prod.google.com ([2002:a05:6214:5842:b0:921:d55d:e3d3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:500f:b0:921:daed:584c
 with SMTP id 6a1803df08f44-923c37054e8mr73335796d6.42.1796868418580; Wed, 09
 Dec 2026 18:06:58 -0800 (PST)
Date: Wed, 09 Dec 2026 21:06:57 -0500
In-Reply-To: <20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev>
Message-ID: <willemb.3a3f136230480@google.com>
Subject: Re: [PATCH net-next v3 0/2] bonding: reseed the ARP monitor when it starts
From: Willem de Bruijn <willemb@google.com>
To: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>, 
	Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jiri Bohac <jbohac@suse.cz>, Eric Dumazet <edumazet@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>, 
	Hangbin Liu <hangbin.liu@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Ramses de Norre <ramses@well-founded.dev>
Content-Type: text/plain; charset="utf-8"

Ramses de Norre via B4 Relay wrote:
> The ARP monitor timestamps are seeded at enslave time. When the monitor
> starts later, those seeds can be stale and the first monitor run takes
> the UP slaves down. This is the follow-up announced in the v5 cover
> letter of the last_rx series. It targets net-next because it builds on
> that series.
> 
> Patch 1 reseeds the slaves when the monitor starts. Patch 2 adds a
> selftest that fails without it.
> 
> Link: https://lore.kernel.org/netdev/20261030-bonding-last-rx-v5-0-0b9b653f2f94@well-founded.dev/
> 
> Signed-off-by: Ramses de Norre <ramses@well-founded.dev>
> ---
> Changes in v3:
> - Patch 1: require netif_running() for a fresh seed (Sashiko).
> - Shorten comments and commit messages.
> - Link to v2: https://patch.msgid.link/20261203-bonding-arp-reseed-v2-0-de49c2a3bb1e@well-founded.dev
> 
> Changes in v2:
> - Patch 1: only give a fresh seed to a slave that is UP and has
>   carrier, only move the others back (Sashiko).
> - Patch 2: use net/lib.sh (Hangbin).
> - Link to v1: https://patch.msgid.link/20261201-bonding-arp-reseed-v1-0-984d4a3991cb@well-founded.dev

This fails to apply cleanly against current net-next in
drivers/net/bonding/bond_main.c:1896. Please rebase onto
latest net-next and repost as v4 (preserving Hangbin's Reviewed-by).

pw-bot: cr
