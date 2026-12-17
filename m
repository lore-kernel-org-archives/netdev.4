Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477882;
	b=Ul+b+SWf1x2YmwMEDqu3C/qNWPq2ah4l8equz2upmm/HWoyMYpRFLtnC/AeK6U0b++s2
	 Ur73FZYmWLerfi501o3Z0OKXMwWDpFu6kD86EeSt268+Upi2H84LTEV0DHwaqj5tOpWik
	 ubEuDxTfApwNg+yxsEFI+gYmu78YtxM05CkFJtBVNWnkubZ7DDvSkbJJo8aGY/wtQHc3e
	 KxG1T2dR0wJjAzDfzmYRrP27gR5JMmKj+73dtkcBz8iG4+bDZ9kFCqJbpovILK6VMGGoo
	 pTTvVVAUvWdm6b4zycuD7NNUyRAcFonQei+PttVSGa0wrzjiO9W49t6w1PnImy/Z4rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477882;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mNKDE6Dbj83fdEEPr/wQSiPKmOK0yitXj5ysYEU9hG4=;
	b=JsumxXXEaLur7oolReX8aXxyg2YEcx1PTc5S9uIJAC2HlPGxwFgMPSDkI4HWBNPQobGu
	 +YOBZkPgEWRUrIyD0fWI4XFUbRW6/TgtC5UVBVUHlI4CbUJevmv71MXqDfbF90n7QSin5
	 YidyuB4PICntrJTVamoLnMoOxDM3ORxuQDdI4THeUOTkm87eh9DM1MhV1Ci9x2dZDv4Ia
	 BSxNzRnjLF22rF846gaU7S8X8LBR6eC6A8hkL1w8U8Er4MSodxmL8rdoRa0u7bnb9lqva
	 9/xwx9wKVxQpaozNcWY13M/dl+H+2wTbPqq4e0+Oa28FsVnFvabbpD7Kd/lXqp7Otlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HigYCVpW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D770606A681
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HigYCVpW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D081F00936;
	Thu, 17 Dec 2026 03:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477881;
	bh=mNKDE6Dbj83fdEEPr/wQSiPKmOK0yitXj5ysYEU9hG4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HigYCVpWrBmX9ShfSAQI/sFGALiONK1hz8TXOFMdo24nb/nY4rpslz2VtxrYyvUiv
	 /FO30dtM/p16dMRdgN6BYT90peO5p616aqB/udFXOZ1zZ7C1QDHOG02kCe2fEohav0
	 WlxvvLTay8SSAScTkr38avL7sF81Wx8bJEJv7JrsT71tVk3fewjv8x+CaaM9cNjrBE
	 1Dk57orTTTtxqYOVGgD3emXnLMqYvuLS8TdCzFr+qmf7i8j9aqCgChd3XmPTMT/a9E
	 1uwPlxLaVoMQXQGYw5uxMRX2zkfo0BObdbYrqEcX3MjGKEeggmelkUr1JnK0BySGOT
	 xeRjHmRrCzp1Q==
Subject: Re: [PATCH net-next v5 08/16] ipv4: ping: split IPv4 specific logic
 into ping_ipv4.c
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:40 +0000
Message-ID: <179747788078.3147.13663490340770329953@kernel.org>
In-Reply-To: <20261213142444.4623-9-fmancera@suse.de>
References: <20261213142444.4623-9-fmancera@suse.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "ipv4: ping: split IPv4 specific logic
  into ping_ipv4.c" describes a pure move: the IPv4 transmit functions…

--

ipv4: ping: split IPv4 specific logic into ping_ipv4.c

This commit moves ping_pre_connect(), ping_v4_push_pending_frames(),
ping_v4_sendmsg() and the AF_INET ping_prot definition from
net/ipv4/ping.c into a new net/ipv4/ping_ipv4.c. The new file is only
built with CONFIG_IPV4. The goal is to allow building INET without IPv4.

> To enable compiling INET subsystem withot IPv4, ping socket IPv4
> specific functions must be isolated from the generic ping
> infrastructure.
>
> This patch creates ping_ipv4.c and move all the functions for packet
> transmission and the AF_INET ping_prot definition from ping.c to the new
> file. The Makefile is updated to compile ping_ipv4.c only when
> CONFIG_IPV4 is enabled.

[Severity: Low]
This isn't a runtime bug, but should the commit message cover the other
changes in this patch? It reads as a pure move. The patch also adds new
IS_ENABLED(CONFIG_IPV4) guards to net/ipv4/ping.c, and that file is still
built unconditionally.

In ping_check_bind_addr():

    if (!IS_ENABLED(CONFIG_IPV4))
            return -EAFNOSUPPORT;

In ping_err(), on both IPv4 branches:

    if (IS_ENABLED(CONFIG_IPV4) && skb->protocol == htons(ETH_P_IP)) {
    ...
    if (IS_ENABLED(CONFIG_IPV4) && family == AF_INET) {
            ip_icmp_error(sk, skb, err, 0 /* no remote port */,

Take CONFIG_IPV4=n and an ETH_P_IP skb on a socket with RECVERR set. Both
blocks would be skipped. ping_err() would then reach this with err == 0
instead of returning early:

    sk->sk_err = err;
    sk_error_report(sk);

That can't happen today. The only ETH_P_IP caller of ping_err() is in
net/ipv4/icmp_ipv4.c, which isn't built without CONFIG_IPV4. The other
caller, net/ipv6/icmp.c, only passes IPv6 skbs.

The moved code was also edited, so git diff --color-moved doesn't show
it as an identical move. In ping_v4_sendmsg():

    -	ipc.addr = faddr = daddr;
    +	ipc.addr = daddr;
    +	faddr = daddr;

There are three more small edits:

  - braces added to the else if (!ipc.oif) arm
  - a blank line added after DECLARE_SOCKADDR()
  - the csum_partial() continuation line in ping_v4_push_pending_frames()
    re-indented

The result behaves the same. Would review be easier if the code moved
verbatim, with the cleanups and the new guards in separate patches? If
not, could the commit message at least describe them?

Also, there's a typo in the first paragraph: "withot" should be "without".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
