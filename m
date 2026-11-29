Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974019;
	b=hgOnzX3naO1wCa+0SI1XazLjyH8Xtbq2i8F2Y02lexPemxvtNFoknBH0B7u3wVTTUr6A
	 yptUPAPGL86qqdU4AMZpKAbFptBewMqjBr3J2m59/nRQz9SZ90QOKfVgXvMzphkfYCCB4
	 YvbJGXCPrz+TSRbJnHa1bwsMeVjO9LV3yyGBzzym9ZuNQFg8oatnztvedQ+HlfrNckwdU
	 pk4Ps1vSuQGumgypB8gZ6I9isnlbuPP3VHM+tl0czwlCmXmSU9bZe73nQ/mAwG9FSpnnB
	 0G/UOTNRaIqN/ree47picyjuUOcKjOE+hjiXuZb/0C8MBalH4tPI42vMASdSM9gnUCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974019;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cMVZ2yWEOvXArOzDukdJz98fAnPZ246TlNAIDc0+rlQ=;
	b=ZHpfSEJWMCCZoMw6ALJ8HCwBSi4Rcmp1N2ILccTEYYOm/jIU5gwwC0OEsG4OrNqgEVEq
	 6LOBnAtDpEX2ZjU8TLYQpmCj1SJbD6qZA06WdR1HNj1gdUVE7hoLb/25LtQsrV4/roG/E
	 i7Ql5yRM3TikB26+P1leGjXMhh9wpRMxtUHTfCHutpaC3m+RDB/vomyAKjLQ/MC/Uuvsc
	 NkHbz7nVKeWTXOJzfmpg3+wFetl+m38l7izyZq2VzFh1NQLj1+h4d/lBHuIERxyQhWT/w
	 SAOvjvUs/DEPbXRWq8d/+7zLF/f1+6msCsxef8+3wgKpoJTrSaeDs2WHTAMriIQ6Lhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdNMINes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C812606A335
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 17:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdNMINes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0231F00931;
	Sun, 29 Nov 2026 17:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974018;
	bh=cMVZ2yWEOvXArOzDukdJz98fAnPZ246TlNAIDc0+rlQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jdNMINesOzjMN/P1ddVs55uM5jJGG9ksfpRsdcjdcIy1W5j1EzwhgaQ2Enh8em5QR
	 OvqUOGU1CdiOQ/dULImth/ZSvndf5Lgmqjciet9RpGgotRd5GccsNMs8HZi2JyKeDq
	 VLrFiJKMT+6i+cpNcbPAK1aWjJ9RfmYRGi++KYhZIOX1uYtXMMfeq1hOgcgkSpWMeV
	 Wbp+OOfGb7SZEOX8V9sBfutmGsl1SvdbWUxIkuP63WERkgEd7big2QHRdBsU42Itsw
	 w8aaSwAcJDKxvKd2+WLipvBD3mmuhSIWY+HsCogJSNjF+n19pOukaBpzz5+bTOQmYx
	 I1RoNNOeLSOZw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71874392B1FE;
	Sun, 29 Nov 2026 17:40:18 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: microchip: vcap: initialize the top address
 of every VCAP
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179597401699.2373400.2418002757558145283.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 17:40:16 +0000
References: 
 <20261123-microchip-vcap-top-address-v1-1-fd1953fad422@microchip.com>
In-Reply-To: 
 <20261123-microchip-vcap-top-address-v1-1-fd1953fad422@microchip.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: horatiu.vultur@microchip.com, UNGLinuxDriver@microchip.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 15:55:04 +0100 you wrote:
> The sparx5 and lan966x block init helpers initialize the address range
> of each VCAP instance, from first_valid_addr to last_valid_addr, with
> the VCAP initialize command. They pass the range as a count of
> last_valid_addr - first_valid_addr addresses.
> 
> The range is inclusive at both ends and holds one more address than
> that, so the top address is never initialized. It keeps whatever the
> TCAM held after reset, where it can match traffic until a rule is placed
> there.
> 
> [...]

Here is the summary with links:
  - [net-next] net: microchip: vcap: initialize the top address of every VCAP
    https://git.kernel.org/netdev/net-next/c/9b9cf2aa834e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


