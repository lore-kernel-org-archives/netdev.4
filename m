Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752207;
	b=zmQluTH+tBIzJd2PTCc9HPBjEyThUzUCtqCFOQMtZOtfTrElEC1/Nd1J9tNS7fy2hUsU
	 2DVlO8RelryjapH4UHSxr52z75nIxB9cgHYhl7LyUTxGbV6gsvhKjXwKgkFYlSeIQrVUo
	 P7TxJtWzzlvXBw2WndY/M6xwmtSj3msD1+hoYOnqvVYiDO9FxxMdaZdYOh9H02TX+ozR2
	 goa6enyznTzENPUy6KSuR/aolT9t0y5foSk/Qt6kHge4MeT1ZxNafRQcw3tHIV1Lu+3xU
	 YxrXFMJhZVG+b05f2b+xCXXdDITBb8TVyHeB48djek1oagVKQEBJTmRKXoDHAuOSgsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=fGmYNIQ7dSADJXPaaWF2XSkqKOY2mHsyXME6K63W3ZA=;
	b=LorgNjHT1XyJKeoVFekFaUVpAjkj8IZHVSNQU5wFHHacHPOFih0eQfaQMCr63TvT9X1s
	 NY57qstW54+uR91veisU4RZ4O5WU8i1lYkkAELoFGLAjeT6Y1Xkm06qh22Z5zQjoTmVhh
	 raEdkwObH8iy+QBCE1UjWVx1yVFFkaS2gpAqKL1Gjg77i0rPp5jIoTduAqYhidWgobG2T
	 a+o5LiSKvQWqwm9ast2nHqal2eh/V2tViy6V4fenmOH2yVhnLPHn5HC7ml1mxkuzSBEfg
	 /KlhMNQxw/W9p8QZcCB1cYhTuCnTnO26MdDr64wre9c0o62pUUd+w0h58XkSZ2JXPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7I9poP7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B22606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7I9poP7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2817C1F0092B;
	Tue,  8 Dec 2026 17:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752207;
	bh=fGmYNIQ7dSADJXPaaWF2XSkqKOY2mHsyXME6K63W3ZA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g7I9poP7fPViAAlYdn/MrxXgdummHs9rnBS1+Hvfr0J7pcFSC/tdfPQNfpXuzwAmu
	 aiWWCsJGWbEFZV2QUNmAK7j+KV0W/6hKyE/5u3MZzLFQD28M4NGMapgO68vm43YAyI
	 T3emcMlWL52PZ1031twIb6Zi+f4P1loPeQboD6Qt/Dsr1tYAQdhfmHVtFCgnmaAcAG
	 KEzZD2ZZJqpqDRzzzsut897zh2lb3TjM1Ql08OsNf8k92YcY+k7LA8cBD0LlQ61JP/
	 G3IAzG8LiAJh1rza18q+3aJ5X+GrXO6xS1dufmFKWsQOJgTeHeCngevngoFJq+QWsT
	 +jYBMAE+X3hPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9A73808236;
	Tue,  8 Dec 2026 17:50:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH iproute2] uapi: remove unused headers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179675220591.1352373.6940338897736232959.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:50:05 +0000
References: <20261208170205.107976-1-stephen@networkplumber.org>
In-Reply-To: <20261208170205.107976-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Tue,  8 Dec 2026 09:02:05 -0800 you wrote:
> The sanitized uapi headers exist so iproute2 builds against a kernel newer
> than the distro's /usr/include. Eleven of them are not reachable from any
> source file under any build configuration.
> 
> Six are leftovers from 45dc1046 ("remove support for iptables action"),
> which deleted the only consumers (tc/m_ipt.c, tc/m_xt.c, tc/m_xt_old.c)
> and said it removed the no longer used headers, but missed these. They
> look live to a reachability scan only because they include each other:
> ip_tables.h and ip6_tables.h pull in netfilter_ipv4.h/netfilter_ipv6.h
> and xt_tcpudp.h, which pull in typelimits.h. The surviving xtables users,
> tc/em_ipt.c and tc/em_ipset.c, need only netfilter/ipset/ip_set.h and
> netfilter/xt_set.h.
> 
> [...]

Here is the summary with links:
  - [iproute2] uapi: remove unused headers
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=ee3f5e57992c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


