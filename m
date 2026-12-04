Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393407;
	b=ZXm/f1+C1ZfrQ9t5JKTKPl3iTbescELFWZpmHHCT/rt1VQANV1eh7550k4eJYJL8enIk
	 Iv2Ht/K5w+Tg3DCxkh4ut8wjwqyctMz0wtGgslgdlqWbeMrZVV+A3QfkVA5iGkYUr8/6/
	 Mb/2vD3ccq7GkrhUYRCqLqenv9Ah/TzXYZy/s4K3YCC2nPZTkZxwKcRVbGsfGWxdmiz9D
	 aogVvXjN6/xVoyb7vOBLhfk4zXpXr4MH9FH380OlMPToJApagk+B18WHdLKmmDKdCNVxr
	 tubCM9w1Ld6kSR4NOyx7f/NLvQUub0lxKfPoVzU/QG9ZImmOkw5jU6mTcUnmA9iwI+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vEkyzLCNWv3MmMGgzX0viJXC8lbdT2tJNUlrTEUcLto=;
	b=GA4iiKANW6Rz0D2caAJ/V8slQQnyYayQYJVSWZUXQmV3gX3OJJdMBBRYvPruuAT4iNEg
	 RPZgK26E7YzPX90pDFRxQjx4YCn975mSWJdKBVBROMdSmNV5SHsUhj7/Bh0vYPPx5w2Uy
	 /Oh0M1v49lFMT37Rtsh+JPrbyAS4Ow8wk+pPV2G2YwULuZxPVn68EcfM0y448OPiT6R0A
	 HAG5ExvnVvA7GHYwIVXrQVHowt6sT+Lr/2S1H0HTRTJ1F12Ti30PfbfcZjhBG1uOhjsom
	 472imh+KY26Y4oyx4FS8WU0U0IQzSnvvH/moJHlJpqw7Obnldt2b80ohF4k0uljsPzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dvqM3/tk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A74E606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 14:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvqM3/tk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13BF1F000C2;
	Fri,  4 Dec 2026 14:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393406;
	bh=vEkyzLCNWv3MmMGgzX0viJXC8lbdT2tJNUlrTEUcLto=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dvqM3/tkoMTX1v2fcsmc2d4VqryqgNU1R1w2i4oeCIddS41V/NndW/0jk4DsPve76
	 z6TICjdyUWLUNoW54l6QHqYuVFMKg/I1smOWdChRQTsbhHly7WkrBptt+KcwG4WjZD
	 9zv1Cl60BAiwBmX11r8oHaj4EBWN3j8xuROsonAubyAAEFSp22pyml34PLOb+v1Laa
	 ORizYXJGkWRWCrBP3iFQ896ZxoC22ffTYhUaOKE2HXUHdOImeZuEIOV0pPtcpVCXmK
	 NTOpoEqrbdgr+RWTwEzV8LM+S1lTuKxN5ZaiQt5KwYYI79CH0gIbgLSn+Pk/gKLTGk
	 6JxRtOugrCzoQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C0C3808236;
	Fri,  4 Dec 2026 14:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] net: phy: broadcom: fix P2P timestamping
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179639340540.1179749.4153415722177912204.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 14:10:05 +0000
References: <cover.1795772837.git.jjc@jclark.com>
In-Reply-To: <cover.1795772837.git.jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: florian.fainelli@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, linux@armlinux.org.uk,
 bcm-kernel-feedback-list@broadcom.com, jonathan.lemon@gmail.com,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 27 Nov 2026 16:50:10 +0700 you wrote:
> On a Raspberry Pi CM4 and CM5, the BCM54210PE PHY sends an incorrect
> Pdelay_Resp, so a peer using P2P measures a path delay that is tens of
> microseconds too large. This happens with both two-step and one-step
> P2P, for different reasons, and the two patches fix them separately.
> 
> Users of the Raspberry Pi CM4 and CM5 reported the two-step problem:
> 
> [...]

Here is the summary with links:
  - [net,1/2] net: phy: broadcom: fix two-step P2P timestamping
    https://git.kernel.org/netdev/net/c/b784a6d4d4af
  - [net,2/2] net: phy: broadcom: fix one-step P2P timestamping
    https://git.kernel.org/netdev/net/c/7446512defef

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


