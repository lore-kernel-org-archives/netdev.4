Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017009;
	b=IvV4OwYUaOsAvoaHJmriG3m+N0COxOXIXNn+BpBqY/yPE55PikYbbHSIIBhuxbgGoWa+
	 10Ok1uFL8xcefLOANYtCITJ5Sn3/WE+EYhxkL6X+73OaxmcW/W1Lj69x6Xly4QVz8kqEm
	 h755KlBC4J3WV+2ahr/I43QjAhiGfVqEL8njszoW6iXCTpvXE4k+I+gVLFRThlAgtDE6f
	 iu0UMOo/vhOWH9Pgp3O5Zuv7OfBVUEcoAHt23g6SD3ers69FLRQiWIypZM5RzRIyKan/x
	 dVInCODeiCLZ/46ff7hV90Ya5USb/+b1IQ0i7NNxEPP9mKkeB59NHGgxH48gpAxm8BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FrLbcKKVtW+0krpkpk3aiiZbB2jLRCtnZhaFleeCItc=;
	b=fCaH9+Tny2/4AiGcQiHMaLqfKB4HddetLNzgohN6giwdy5x33w6VBSWsqDqgWzSSf8UY
	 IJTuPfpJUaxMC1H2Uv7gvbpuSM2iRRBg0d4iv2BXJnH+GDj8MKawBCG6jUx8UKrKuJCUP
	 yXNuTHJhzfGT2vBUeLlKYI908x8xlQvbTMIA5Fi3KHX+ooG7hRLEAz7PJwdqA7yfzWncr
	 iatUi1l0LT3lyrWyPtyxCBxNmeXWt6+KgRM2hCoh2CYK/d+Win8nykrCG64O294sl69uo
	 hgJbn2tk7O7RcH+lCOvKfhFxqfxsFcEw8FViS90HppCsVJZ/5Ah+RGLrzJ3ixn3vXXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USWN4qzh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DE1606A33F;
	Wed, 23 Dec 2026 09:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USWN4qzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EE831F000DC;
	Wed, 23 Dec 2026 09:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017009;
	bh=FrLbcKKVtW+0krpkpk3aiiZbB2jLRCtnZhaFleeCItc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=USWN4qzhtMSOQRrLg+412Vr0z0kJBlko5grws1zGBPV8pjSFyEEdJFVR3d10iVZs3
	 kABY8T6lQeBITRefpQCCbW1iYQSNmdOhDL/KA8AM392Q75YMpEpQ0/xT3LnBlEkYGQ
	 kTaRnkASt4qnthKIbjfijeMEXKMhj76YUufZtube6aCPetPlJmmyW8E/Kj208V/ePR
	 pjCQc1SvZ68FZ6kNVTmcNOfVs2scAz1ZohPRBHMfgggJ+Lg2R19kPLBSonZenLjiIR
	 9wPvDjjXzOn+cEFJrcUSIBSIU1JoJ/KnWg9/1tBzZaPisGMDnT7Le4CnJHV4+Xpkh7
	 Fpihva9lzRNNQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B8F3808236;
	Wed, 23 Dec 2026 09:10:09 +0000 (UTC)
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
Subject: Re: [PATCH ipsec] xfrm6: reject transport header offset overflow
From: patchwork-bot+ipsec@kernel.org
Message-Id: 
 <179801700774.1594347.10299307732536165870.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 09:10:07 +0000
References: 
 <PH4PPFABB70E9EB9548FEEAEA33C4DCABACD8502@PH4PPFABB70E9EB.namprd11.prod.outlook.com>
In-Reply-To: 
 <PH4PPFABB70E9EB9548FEEAEA33C4DCABACD8502@PH4PPFABB70E9EB.namprd11.prod.outlook.com>
To: Andy Crichton (andcrich) <andcrich@cisco.com>
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev,
 steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net

Hello:

This patch was applied to klassert/ipsec.git (master)
by Steffen Klassert <steffen.klassert@secunet.com>:

On Mon, 14 Dec 2026 13:48:32 +0000 you wrote:
> An IPv6 packet with 32 Destination Options headers can make
> xfrm6_transport_output() assign 65536 to the 16-bit
> skb->transport_header. The offset wraps to zero, and outbound AH
> passes a negative header length to memcpy() in ah6_output(). KASAN
> reports an out-of-bounds read.
> 
> Return -EMSGSIZE before assigning an unrepresentable transport offset.
> Apply the same check in xfrm6_ro_output(), which makes the same
> assignment.
> 
> [...]

Here is the summary with links:
  - xfrm6: reject transport header offset overflow
    https://git.kernel.org/klassert/ipsec/c/13768ddb3e3e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


