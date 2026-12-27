Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329610;
	b=3gWFXbJtkvlOheLXVTN+Sm9TCjen/ZB2N9XyMW9Drgu4ojnBYftKSNfID7IjDsokhbDy
	 DKAE074TyCxavYyNYU+BEwnEQo+uguxoDOr+l5Yz1uBSTN83+BNiCK1nFJ/qcVRRxv58r
	 5PWkOUcCBy1cRYyko4kexIuNmdKHnBUg2gZRwggw8IE6jmUQTzEkbpVAFlJ3fB8QoZW7K
	 viwRNm8stve31qNc9Ud8hvpXShbFUzhv6bjztCX/IkIuQLJZdgP2dDUDmitnsTOPWAW9E
	 9i3F+HVrX3ehj99mFR7dKN8ZKWujulDAwSNHteBeai6OGO262IEYWFU92+ePabmtuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=MxLjX7hve9UbajdTYlvmCmpDflhN2kJjuf0Ni4tDrWU=;
	b=Qdnqft/p4FAm3Clb3IfWETlXyA2JCkXFDy1grOxVvzTwrOYwS/ZkvUSBFzy3qpSr5ceT
	 XY1rn+Y7Ub1AJx23ABnEAv4Hcd/yCOD3AbaZwaJIVttxfbg9ynNWmYJaO7EqtgbHc5g/j
	 v+zsb2rWVgudeWrS6M1BILMvn4sBbYwZXdmFN6odPTx1umK4ZYMe7ZJba+GasiuwA1RYD
	 OZvHdr7DbamnVg0+1YOdPZTcIYe/MBu6NdUkW6UC7TW+pQ+6Uj/NPVqsHEInI5vGrkCyA
	 6Fuv/8TqskxzFijFHNSlB9F7TDUIGm0FGNJ2OBXjBjvMsgc3vyMmV+gSzEYHzuegBkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtA1TkLo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E66E606A320
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtA1TkLo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 891601F000D9;
	Sun, 27 Dec 2026 00:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798329609;
	bh=MxLjX7hve9UbajdTYlvmCmpDflhN2kJjuf0Ni4tDrWU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DtA1TkLoZK/zEBvuUdAT17bRJQowD+HMMCbuFZFlpQkc+Z9qUzLrRhET6LZOn99s9
	 cIorA/QIqxUnL6J6WManqU2zPF/VYrF1/8T6SuHGnSH6pXDK7PZ/N0rGWn8keG38bp
	 0ZXVhZoGuPsr6rZTjPwuomlktJVurf6PALoqB7+/hjG8bl1lnJrDOl09sq/SAk4Lix
	 l2PIlvwHu0dKpf8ZA/Hr2keWHegEcThfG5fdXJCqK3GfNrfXubhTyu6bhs9Sc9o2KM
	 KSzFk0HukPQlYSO9xAG6nPSX/lKVY3MEhNnTK/D9WWc1nkY/N5WCc9LSgFW0nbfK8/
	 JlfMAL/VYOTgg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C30392653D;
	Sun, 27 Dec 2026 00:00:09 +0000 (UTC)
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
Subject: Re: [PATCH net] dpaa_eth: unmap the last mapped buffer on
 skb_to_sg_fd()
 error
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832960804.1083781.1451842990606559059.git-patchwork-notify@kernel.org>
Date: Sun, 27 Dec 2026 00:00:08 +0000
References: <20261218100524.67822-1-fourier.thomas@gmail.com>
In-Reply-To: <20261218100524.67822-1-fourier.thomas@gmail.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: madalin.bucur@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:05:21 +0100 you wrote:
> skb_to_sg_fd() maps the linear part of the skb in sgt[0] and fragment i in
> sgt[i + 1]. When mapping fragment i or the SGT page fails, sgt[0] to sgt[i]
> are mapped, but the error path only unmaps sgt[0] to sgt[i - 1].
> 
> Unmap the last entry too.
> 
> Fixes: 120d75ecf043 ("dpaa_eth: fix SG mapping")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> 
> [...]

Here is the summary with links:
  - [net] dpaa_eth: unmap the last mapped buffer on skb_to_sg_fd() error
    https://git.kernel.org/netdev/net/c/46d9b0c6c425

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


