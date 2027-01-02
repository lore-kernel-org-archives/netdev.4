Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798923006;
	b=SNGM89FLcSuxV8Bh4BepkjhwzigPbIxhKEstrArREcsMSK7pyhrss31MY+2uuE8W1aFG
	 G6l0W7D8KbF+8LosmQXvtXiV5ST5tyM3d+kvjphESp8I+4QQrGar2c4ppTwIVafXG+FLV
	 weN6F/eXwKW+ZsbgpSMPizH8pT1n3c2mZ7spMeWvxeYxNpl0FCw31wHhJkJX+0O6swd1f
	 9XcdsSu1msdSswlPdV722ar5W2vNfdfV6ZtnQuwrBSGFThnR/dAgHaYIBk/hb8oZGDaTY
	 qBZSVsJ+dihh0v6d5QqHdCfhvcowR1OvHTIL7v/Wm+fZWm+RVAK5N3Sj2N2prZ7e8yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798923006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=C0LXQTD1I05EKqSixQwlSN2J4p+EIxZtQ62sWL3cDkk=;
	b=fKZ/bmGjY6/M7PjdYofAo0kvepFfDy46q4FeZN3W+/Xcia+zbRGzk5lYUX03nDwbV+ok
	 G81C564vUkJrKL1yK1DCj5azA8zrqKIcgYPPDHnVhvmje63EIdifujDAZZoUtmdvCA860
	 4QnSVgqM2cHuhBq6StvrNRq1z8MPt4Iafvv1kfd9MT6EvrJAX5bzzKk++EWto0ogA+hcA
	 aHOwaEJDeF6Y1QgXqGDkJQXmNGQ1CSaFDRwPLeuOQzkv3n9dmBaQ8gX3xr88WBP3QtbJJ
	 xJ1iuR7Nb0TzaRoX6RLhOeF+GdUNTkWUJQGDOHU8z2rVPvp1N+jeAojceTM+kp1ciFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJEvNS5v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCB2606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 20:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJEvNS5v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422E61F000C4;
	Sat,  2 Jan 2027 20:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798923006;
	bh=C0LXQTD1I05EKqSixQwlSN2J4p+EIxZtQ62sWL3cDkk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nJEvNS5vvybTMXPPV+f64aCcBr7DCJ76y19Crt1lYrshVboyyMBD6X2FMO2RXMcfu
	 tWQ6zVYCKBLu7fRDqI8x/5w+EL+yLfpM5NQaXg6mQdxa04z1u7x6fLUuSs7/OIQpXS
	 tnzEduO1+kLN0kgHxydhsWIbxg2MExsDewptV/3C4vl9KB18QvBZHn2ge+Rn/6tcJ3
	 E7NZ2IXf44fWjHbNdUyG/JF6KzG5poFm+TmLATDAFBhTtbf/Ju1uNY2n454ebMTyTi
	 jfCsdd4C0s8O6vToyjlyEFtagHtEBSKSELZ4roJ4j/+Sx+ZkzB33CnN+3V6ZkAm2SK
	 c94vrumOglY6Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CD00391AFC6;
	Sat,  2 Jan 2027 20:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net] ynl: regen policies from the current merge window
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179892300504.886678.4670662576799365275.git-patchwork-notify@kernel.org>
Date: Sat, 02 Jan 2027 20:50:05 +0000
References: <20270102201832.3859102-1-kuba@kernel.org>
In-Reply-To: <20270102201832.3859102-1-kuba@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@google.com,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat,  2 Jan 2027 12:18:32 -0800 you wrote:
> Commit 936040a7930a ("tools: ynl-gen: share the policy of ops that
> take the same attributes") added some rather unnecessary optimizations
> to the code gen when I was away. Regen non-netdev families from
> the current merge window otherwise the YNL CI check will keep reporting
> that YNL code is out of sync.
> 
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> 
> [...]

Here is the summary with links:
  - [net] ynl: regen policies from the current merge window
    https://git.kernel.org/netdev/net/c/ca0ee410a45d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


