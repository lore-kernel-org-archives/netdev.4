Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627609;
	b=QPcNWjILTRLAAz8VQiBCQ9UcLMTfw79TdMjY7CIO9mF+dWU+KaeRfVplxQOUqsP8Wok3
	 XI04ls9OO3hkwx4tE5VdgJLx7rqjjoNS55hOkCOZsz4p2zLT4I4naSGlcR0jAGA1FX7Aq
	 9FF8k1vHzECum8jmB2z7CGdXUOzBANAgwClueQI0Mms0OCs9iur0fQ0Yx5cRaO2nMGYiw
	 eMJoTRYgu3AjDFJzkOW5ZLcXIN20CL4AQ8oM/wBmCrEVmH/e11uNP43TTElimU6OdA3oh
	 qJrj+JOMSUz3Jp6Fxg5va2lBFA5DrwiFW2EguKgJxK53b4L9RHYtL5QtGgGKfj9Nedw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mRo/GXxpmze2m3cy3XGksf2ZiBmGuhBcMGeZyLmsv3I=;
	b=Q3+YfhWAlm1lomdMXy5OAHxgsWEu0Ojpg2hDf/KCUd8UaArIjjHOve7jG2A8xdsNbJP6
	 pyG+fqfM5G+aReV1e7aknfPDu1dGl6csN6UesLJ2rF/hyz+c4hSm+jS5c7TN0f/wREC4T
	 CCj0/+BenFYv+u1J+bgC7zNoaeCU/phOAwv7h9EZODzWVHIIdIhqTyocFEIkQwjamIdLL
	 Vc04tAYzOxKmDIsfq0Ul6FP2XzkPqBBiI896bPtz6traec9sHOgpN+S2nz0DzRRI/GP/T
	 zZhsYCE9dyYMS+Pbf01O8q1RTg3N+EiX5X55N1mtVSRgyQfQ3PdXpHtPBJ8a7i37FNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEaLX7zz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2997606A336;
	Fri, 18 Dec 2026 21:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEaLX7zz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4005D1F000DE;
	Fri, 18 Dec 2026 21:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627609;
	bh=mRo/GXxpmze2m3cy3XGksf2ZiBmGuhBcMGeZyLmsv3I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eEaLX7zzO81/FFH7hJhXC5GLI2DWCSwsZTcDc2i8MauUScis8m0O3naguqMNhuYFA
	 gtip/Q7RRtuo0e6KLqK1X00zf2BDPnn2OmSqh0JZ/kouyhXL6tvkswEbkD6csC3KLv
	 FOx/5NOSZvEYWtZa/bRknYYc80RaBM/meWsy7G5l3HDHgq7usbZ8q++ZmHrzMM6BxG
	 ct9dLHxa65MLLj3ON7/37vASsyxmvwoeOtOs+NIA5zK0ZJy4z6V2DyVV+lu65Msms4
	 Wk0V22g1sdaDxQH8alxShMoLGlgZancPVULNDKTcD5V0x+bVNyh6Y5mVqQrQ00PSUb
	 4CJErSm/c02Fw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A04392ED58;
	Fri, 18 Dec 2026 21:00:09 +0000 (UTC)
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
Subject: Re: pull request (net-next): ipsec-next 2026-12-16
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179762760774.1954768.13110875737604668791.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 21:00:07 +0000
References: <20261216082134.3557581-1-steffen.klassert@secunet.com>
In-Reply-To: <20261216082134.3557581-1-steffen.klassert@secunet.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 herbert@gondor.apana.org.au, netdev@vger.kernel.org, ipsec@lists.linux.dev

Hello:

This pull request was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 16 Dec 2026 09:21:22 +0100 you wrote:
> 1) docs: xfrm: Fix the two aevent sysctl paths
>    Fix the sysctl names in the async event documentation, so the
>    documented paths match the ones the kernel registers.
>    From Karl Mehltretter.
> 
> 2) xfrm: check state validity under lock in xfrm_state_find()
>    Move the state validity check under the lock in the state lookup,
>    so an invalid state can't slip into the output cache.
>    From Tristan Madani.
> 
> [...]

Here is the summary with links:
  - pull request (net-next): ipsec-next 2026-12-16
    https://git.kernel.org/netdev/net-next/c/a9a61c11ba4c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


