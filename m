Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625810;
	b=1tvMLVBdnXg1rnZfNe9sF6Dl1SKHJpBBdmJUrdhuKsplWNpXJFQFvKRiR6B2+yaOQ7R+
	 G1MVRwLVmZOM2bE36JDKHmwDAg5rzt2WF2S8rqO4DjuFUL9DrH3eIewGpdmf0yZiW8abY
	 N5j+41GvfltAOETuiATfvnvziBxOraHuyg47DKRbaY14VJF2qlJDdjbmm3evYXzTHihoK
	 VPOKvqzlpME06KzMmhhZJJ/+gtXhg2W+1QmacZxEt9CMLSFNq2t8wu2wgWO5uNq+PS9l0
	 VzpuCPBkVRkE0XH4PzroZah9nPSGk8lF4h799AnC5WruJ5LZQelP/JRTrY6uiX13ORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=gCQh1XT5KjUIJwhkeawRC4txXmhOjCTjIFNlRdBYazs=;
	b=NlWh6pQt6cD/S/8A8GJ/1OGknBAiF73xfnAwl4XTxZIp9U5IAURx7uIuREe2WwZpEMXO
	 Uzvjw6/xzVL44rBoRAts5H6/0IW0HrXIe/6vXvECiHkyUFR28JpGQZIEFG4oF2MfI0Cyu
	 2gue+CymlnwNZl3NdW1Dk2VdAbfO5jA3alf02jszAmCaUhKKcIvjiFx1SVUC/71vph5E8
	 NOSyet1LUxkc0rLwrNGh/jt3KwVds915D+4lPKQWnbhjcKJf3Z0aP1G95Lcz/8+nkfe9G
	 iTsEYn7f0zFh6PjcsqZzeM9C6qsOsZIFZZPtipLQ26Ptd5pUtqYBG78UeXvHIp+D7qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsggPt5i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54430606A6A4;
	Fri, 18 Dec 2026 20:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsggPt5i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 054C11F01821;
	Fri, 18 Dec 2026 20:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625810;
	bh=gCQh1XT5KjUIJwhkeawRC4txXmhOjCTjIFNlRdBYazs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SsggPt5iDUzFdY2GbHZRfFBZyfxQyIQkbaQOxftOfjT8/u2pMwoWMwDA5yCX64gu8
	 k5vxJ48KkJKiUJpWg4+iwXr1E/HNo9NqjDfIKsTPQ3LnATPuB7tlc3Xh9Jxbx6nKLi
	 0D9LYOt2cP+UX7YU+aeXJgNoevl+9Z3T6LYoITdto6JEKXzYf5JSi41gjh03sNEl5i
	 5PflJXCRWzKnmAAuH01U1ZwLL9QSeLacKlXyS/hPMMg6ZBF5Jix4NX28FAJbL3X3fJ
	 zxjITtlOkRXfbrMu3OeGs41HARmPkGruglxNQD8X+rQj/L0dOY2pYuygUHq6PHYf04
	 40ReNMgHmS10A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EFEB8392ED58;
	Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/2] net: stmmac: dwmac-socfpga: route the
 auxiliary snapshot trigger from the FPGA
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179762580874.1942103.5861004652852282468.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 20:30:08 +0000
References: <cover.1797033254.git.jjc@jclark.com>
In-Reply-To: <cover.1797033254.git.jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, richardcochran@gmail.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org,
 muhammad.nazim.amirul.nazle.asmade@altera.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 07:29:02 +0700 you wrote:
> On Agilex 5, an external timestamp trigger driven by the FPGA design
> never reaches the EMAC. The EMAC's trigger input takes its signal from
> an HPS pin unless a bit in the System Manager selects the FPGA fabric.
> Nothing in the kernel sets that bit.
> 
> Patch 1 adds a boolean device tree property for an EMAC whose trigger
> is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
> from it.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/2] dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
    https://git.kernel.org/netdev/net-next/c/85bce15f95dd
  - [net-next,v3,2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
    https://git.kernel.org/netdev/net-next/c/06d88ff060db

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


