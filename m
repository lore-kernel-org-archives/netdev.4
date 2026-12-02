Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229612;
	b=XAp3XlqA0TxfowdMAM0uqmwQJRcxJ3P5qF/m5W+BL0FUrhaZ+3i7TpaqEyPFOMp98r6B
	 VbFaH55Iyjmhe4w6K9cJoYfrO3wk3N+s9ISJo9MVk4CoAz6BClW7kPLVeUV9dgtbNy6kr
	 uW/xsgeVhnI1IWgjja8im3z3DZ8/CDm3TDhqJx9M5oM9UKqG3WCDZV9yET1RCmEQTe8Ig
	 JsONoE5CZABp2egyRYJBMA1FFUJ+neG37eJlpbXyCVijZ/tfoSvIwIrMAn8nLoRZ0b9VU
	 XJBsJaQ7VZ4xDaODTsFo6PrP08ZWKjFbkJ4d2OTLedXVD5/T8oTjx0u4YMJxxw+MArg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229612;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+rDWx/RVeTyjw58wcEwsU1vbAVtRLKXXzgReGDnxudk=;
	b=yYpH01MCWnffADHdmIb9Qo+w+vtSY8mhBFkbFcGk89KdsIvhywZ9lGYFBrJphnIbmNxx
	 eRT0TXBuWmU1VAILIF4AWt3ZrXuA9vFfpeFS4CkKeYb8XWFufSNJP8hYSM9Fd/tXVsw9B
	 Hn64ZTlgvm3bTGZmc67Pu2ZOtfgW1t4oQItQ1387mUDtWo+wF/rQohFL3Rhqo8bV2EVxf
	 EQMPG9wWOy51LKLuYAkoQiLzHxyNj+pDle0L4PojRAOl7g4i2KgdyjWy8bv2R25UD1Enu
	 fpuiFx1NEHMSsTxdS61DTzZ/SmjEhcLNJTiUZrGPiqTz8moSpOjtX/jNa92ifd1RI4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCYhlP0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2B7606A32F
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCYhlP0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02AB61F00897;
	Wed,  2 Dec 2026 16:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229612;
	bh=+rDWx/RVeTyjw58wcEwsU1vbAVtRLKXXzgReGDnxudk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GCYhlP0CsUxmWLd8yzZ4sWxFvnY/tHMcgpc12KtZSMlGmemZKOBVK3RzL8wgyg78d
	 +iItvsBykOf9tRl5L5xRn2N7ebLVqXBkG+/o7lAWaf0JYI7IN8R3AOUrxJMH74VQpb
	 Fpil4s6diWbc9oOLwt2R5j6riSN6sy+HPKJHnYvEEcVtmy2zxQhpCuW3rRXzV4aUxC
	 09FrL0J5lA/oZUHP3NPrCbXTbzrdqk3spsioqvoMWBLTz+3ai0Y0+aSFSEUrbvUbb4
	 Tlv9ducgFmKfWXhFsPwFh+JtDzq40DZr8TwMtYioPEHsCH+jeRT5AL6lNR0jD8WcCs
	 Iscucrm5LUhTg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB9673808236;
	Wed,  2 Dec 2026 16:40:11 +0000 (UTC)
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
Subject: Re: [PATCH iproute2-next 1/2] configure: drop leftovers from removed
 iptables/xtables support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179622961049.2048714.17269864060549165125.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 16:40:10 +0000
References: <20261130172349.209692-1-stephen@networkplumber.org>
In-Reply-To: <20261130172349.209692-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, jhs@mojatatu.com

Hello:

This series was applied to iproute2/iproute2-next.git (main)
by David Ahern <dsahern@kernel.org>:

On Mon, 30 Nov 2026 09:23:48 -0800 you wrote:
> Commit 45dc10463dd5 ("remove support for iptables action") deleted
> tc/m_ipt.c and tc/m_xt.c, but left a trail of build glue behind.
> 
>  - check_xt_old() and check_xt_old_internal_h() probed for xtables
>    from before iptables 1.4.5 (2009). Nothing has consumed the
>    resulting TC_CONFIG_XT_OLD and TC_CONFIG_XT_OLD_H symbols since
>    that commit, so both tests only slowed configure down.
>  - include/xt-internal.h was the private header those tests looked
>    for. No source file includes it anymore.
>  - $IPTC and $IPTL in check_xt() are never assigned; they expanded to
>    nothing on every build.
>  - tc/Makefile still had rules to build m_xt.so and m_xt_old.so from
>    sources that no longer exist, plus install logic symlinking
>    m_ipt.so at whichever of them it found.
> 
> [...]

Here is the summary with links:
  - [iproute2-next,1/2] configure: drop leftovers from removed iptables/xtables support
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=361e990c3215
  - [iproute2-next,2/2] configure: remove stale ipset compat shim and unused IP_CONFIG_SETNS
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=26e5f574f8b4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


