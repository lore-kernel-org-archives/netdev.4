Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229613;
	b=LBV5nCKLOwQ+PYzU+IsXsVe5mjeitAZqKNinHRnyxW69VbYyisyF3Q75YJFl0VaC3iSc
	 +55EyNe4gqtM3Wb8efX3K7KsXMKvuM80mRV770R8/Ut3qubzYav7vScTuop5l1+9AI8j8
	 jyKIRxV0fQPPPL3vgU7JnJZXN8opBqjUhpb4PapjGng0PzJN51+MSprZHSjMRHes2yRP2
	 xlmKd9W6pbrbYkLTTID2UPdvYFWSgVxiJVxNKPACDhcssEtR8a65kRYCUjurD8YkNl5pc
	 efnASE5+WX177BaavjbnlLmDuJl0DEX6x7/hM3WK0RgcZAQB7i+GyHDlulB90TGMW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229613;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BqKZPjYUVrJ27bi8gCqi3WUraJjv58QvC9854rSLF2M=;
	b=qGmQtBnElEJzWXr9hxzn3HsVuzqXgDmM9iQ1FB6MNxj+r41xsSERR7dUG2g5uqFiXwFL
	 CeXIHqiCyx3dBU1m2PUw5e/yR+UcGdzjxrBUbC927VRkkusoejK+1s6eWOverQa/rFQ5F
	 nncZxS6cLc2vnq3byoJWzhgOx8Qfesub8Ahoq9UTpON0Gi1XdAn4KBklMmTdhZDMpf2Zq
	 uhWPegHbDaKQsg/ahE95Kv0TSlhSiGoUm3Ytygej2Nj/VDoRjzJ79jhSz5kApsgnoWEpn
	 8yuHQCldgKuBbzYvT+0DnHUN3lr1Qug+Un4Zj8eoFv2LSjbLBc2LgjmAsANOKcEp+cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d60Nq/JH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3A7606A327
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d60Nq/JH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1FF1F0089B;
	Wed,  2 Dec 2026 16:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229613;
	bh=BqKZPjYUVrJ27bi8gCqi3WUraJjv58QvC9854rSLF2M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=d60Nq/JHL5Dj203ws7B3C6iCz4bzRp8L+oT0USwsD4c4sVsxR8I/j8cEil4vBCTXi
	 Rw3eY2Iy1dKBUeixkOcA+I8lFFwvAuR0eq2OHkBQ0XX4NaEECQ/Z9+1F9a5vTf/sFh
	 rIdmVYjSSkLQvIRpy7GcgA+rSiwljOnOEBLgSPnmLVF9rwwpYaPIAZsZoxKsb0GaAt
	 LAZjYRMtksAY6uIe40dz6B0dDw5ryrDwaIUlgpI2JtKrHYNwQSWk/r5r7iugK3DV2g
	 0rFM0Wyt8J4CPGfrpQrPJiX7jhJ4E5uN2TOz46KtKknGOdUdT58xUVCKU/zuY+31IB
	 Ge30NjDMaPUmQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 716713808236;
	Wed,  2 Dec 2026 16:40:13 +0000 (UTC)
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
Subject: Re: [PATCH iproute2-next v2 1/3] configure: drop leftovers from
 removed
 iptables action
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179622961199.2048714.887626033276348190.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 16:40:11 +0000
References: <20261130175706.336492-1-stephen@networkplumber.org>
In-Reply-To: <20261130175706.336492-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, jhs@mojatatu.com

Hello:

This series was applied to iproute2/iproute2-next.git (main)
by David Ahern <dsahern@kernel.org>:

On Mon, 30 Nov 2026 09:57:03 -0800 you wrote:
> Commit 45dc10463dd5 ("remove support for iptables action") deleted
> tc/m_ipt.c and tc/m_xt.c but left the build glue for them behind.
> 
> check_xt_old() and check_xt_old_internal_h() probed for xtables older
> than iptables 1.4.5 (2009); nothing has read TC_CONFIG_XT_OLD or
> TC_CONFIG_XT_OLD_H since. include/xt-internal.h was the private header
> they looked for and is now unused. $IPTC and $IPTL in check_xt() were
> never assigned. tc/Makefile still had rules to build m_xt.so and
> m_xt_old.so from the deleted sources.
> 
> [...]

Here is the summary with links:
  - [iproute2-next,v2,1/3] configure: drop leftovers from removed iptables action
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=361e990c3215
  - [iproute2-next,v2,2/3] configure: remove dead ipset compat block and IP_CONFIG_SETNS
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=26e5f574f8b4
  - [iproute2-next,v2,3/3] configure: use pkg-config instead of hand-rolled probes
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=004cc331f4a3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


