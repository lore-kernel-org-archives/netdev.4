Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693036;
	b=ZCmzg7KL+TX4GxfcSqP1fpoRXeiOGPvmze9GBGcNWOtu55rXjQr2Sf0+rw+PBPK5VVYB
	 yMSAyr4fIOJa2i0PN1d2XVYzjKb/LuymXwtOzxo22/w/20LrDgCZjiUywT6JYf7Yn993e
	 0EzGunC/lufv9yEsFVqC8hFp4PIfBsRwrR+sLTf5O/lRrXmZOB+LDp9oOorv9bC9ZbSzn
	 eaW/wIAMZ8JZrD0dRvqasAA1lA2aHGfvQ0gGWn0pAH8QbFA6BA1oHluSAEUs8EqmXBUqY
	 bpRNSHuLvdcEwtBxK7V9ULf1Jqf2ybRD997KwBtwIoaPkCN1JUbIKTKrcTl6WiEKIHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693036;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=W1dX5AOcDfbjgC2OGMwrlngT5bHmAFOJI+fcTQq5rhU=;
	b=MIGqnQIduoJFPMIjO7QkU1fMv75ut1cSvlOU2cbqItphaSTba9S47UnRx3sPvs+69LNs
	 MDDqi5G87JuaW1sGrxw58pVknFpi+9b13WxnwUph3tQdO7ZqG1b3CxnvkyzYAf/foaWbm
	 dObLSfmh5oP6qsIcpwiBSj2u+zTwohoHU+UHvJKWZQZ0/Ft4ch1lFh/JZ+R4kOrTexcYL
	 Xw3Yb6aL8+B5KpYwuwjDIdVZPzPaWQ/40l7YAZBksyMqQa9sEE7VNNTeFIxXiexdlomSZ
	 JRG+dFLpjrKq1zjga9a1/N1zR3shiMDODUS5h1DGWvhxNWJi2Syfl2T3Q+lu2ahIuIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQAz+uDz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2611E606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQAz+uDz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B828B1F000DC;
	Sat, 19 Dec 2026 15:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693035;
	bh=W1dX5AOcDfbjgC2OGMwrlngT5bHmAFOJI+fcTQq5rhU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZQAz+uDzMie3X+B+E4WpkYb5xon75aKunn7ks4J8VK/t/KEwlITUiqSKhFyH+io2S
	 FxffweIlMQ0jkLEax6B1nhga87Lv88bTcTLiurnB7B0gepqYENsQ3uC/1ljeYsxNBF
	 Ixim9cjBFPOOFgAMGua8L6yZV5gDSSYwanvWlh3fOIWKPzF5vPVn4MTNjiteADmTeq
	 pKso3egcBV5glcE14z2JoA1b/3kFiR6kNbK5uQ/cq27xcTV9OMHMB/5QfxkK7Bmfwv
	 t/5PBzOk/rYRhbhXi0worbzGXe3HIMtAWUwpct8DEDklUeJYejT9F5jvF5k2jQEv4V
	 xOg//g9wNRVPw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB7439358FA;
	Sat, 19 Dec 2026 15:10:35 +0000 (UTC)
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
Subject: Re: [PATCH next] net: dsa: b53: Drop unused "cpu_port" field again
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769303428.2357254.13542801668773036998.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 15:10:34 +0000
References: <20261216102103.12606-1-zajec5@gmail.com>
In-Reply-To: <20261216102103.12606-1-zajec5@gmail.com>
To: =?utf-8?b?UmFmYcWCIE1pxYJlY2tpIDx6YWplYzVAZ21haWwuY29tPg==?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, andrew@lunn.ch, olteanv@gmail.com,
 florian.fainelli@broadcom.com, jonas.gorski@gmail.com,
 netdev@vger.kernel.org, rafal@milecki.pl

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 11:21:03 +0100 you wrote:
> From: Rafał Miłecki <rafal@milecki.pl>
> 
> It was already removed once in a commit 7d5af56418d7 ("net: dsa: b53:
> Drop unused "cpu_port" field"). Somehow it got silently back. Pprobably
> while solving a conflict with a commit f927e8ef1e93 ("net: dsa: b53:
> mdio: add support for BCM53134").
> 
> [...]

Here is the summary with links:
  - [next] net: dsa: b53: Drop unused "cpu_port" field again
    https://git.kernel.org/netdev/net-next/c/178587572c7a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


