Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006610;
	b=SAnwXG2atzYQOrSH+vrmJCEaJuW7qr0NTQNWP39N43RyJ/OvRVJ0EN+I9+SKHSGrG0YK
	 FrGYeFTiS/sdVrHS/A46bY5IBLI+if+Rt5uZFzP3ul3elsN9YUcPaRwM36HI7aZEevx0Q
	 FjhhWwQEZYQ8S6JejYxJYv5Ief2OuJK7u0najLEQaQcPs9a91J8lKt4cByxiQBAZcOEX3
	 6hZrqZa6LX2vPAIXwLAOz2Oro3OkF8Dg+I97vejR5Blo5wA1xUmsD6Y5FNM3ao47BD2Ca
	 d0E5FrvJ3RgmuF6WKEXq0bmFpeoacs8KHy366xKoaSlclgpzv7TV1xKlyYPppt7pPBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NHz0sjxgw/ljKhkDLnZvi01TCqS3nn+Ak67h5VOjiR8=;
	b=DNb9BzRNiOG75pALrTLdR2OAvsz1dTN1PNZ1OOQcMVbAkQivaEocJATJsx5vNsfTCRoe
	 CBuW2Cqd174I2j8ht8WQtTiZyKOxeOOe8RG5uU9IIfbDzOyG0Kq8QTHPtPLk318WTVS78
	 UHwjd3Y4d8A29m8aHxD5+k9vDas4AsNUjoOXi69S4VoDU1BjIqXaXYYUph6G0btuo3NEN
	 varkTaPS2ge77FFyGdVZPgnpusMFYztzWTEc/M3WX97jPtmN0rLW1jCNyG1V+qnE1uInH
	 f9In/YxsEshgZbAFxXZa6z1GwI+i8aJieLzZGoPwI3BG/4rLJKk5OtvPnW9hKYGGFAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sy9lLQ5V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6FC606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sy9lLQ5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C711F01563;
	Fri, 11 Dec 2026 16:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006609;
	bh=NHz0sjxgw/ljKhkDLnZvi01TCqS3nn+Ak67h5VOjiR8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Sy9lLQ5VTFRsBjxGAXpT+NrA0pQSrWGmuPDynZCYwkldAg5U5jfHLt26I7eqOZULg
	 MGZ7TURcwbwDVKopHV6ThbyKgQU/tK7/LDPKXvg4O5YswQuQFwXLS/tLB3MI7CY8BI
	 rk2fevGzGRUwgTl3P2GzXuTCNi/Ca2vM1WMozE4SssBUdQ0Q3K778ITA9MHPlV6Rjk
	 EGnV7ftSPOwRddX00BLhaN2OacZqtKAZxFxYJ9FObJJrNFZz+RdpVbcq1sHNOJFnLe
	 FsTZOf4NcYAKRBABPNpo8xhxKOsRaW3X6Tlf3xPPsT8DzUyhNYqgUogiFYUmx0TDrU
	 qZ8mlIbzaHRxQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BCC391B055;
	Fri, 11 Dec 2026 16:30:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v9 00/13] ibmveth: Add multi-queue RX support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700660815.784872.7116764625298730350.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:30:08 +0000
References: <20261201190216.62407-1-mmc@linux.ibm.com>
In-Reply-To: <20261201190216.62407-1-mmc@linux.ibm.com>
To: mingming cao <mmc@linux.ibm.com>
Cc: netdev@vger.kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linuxppc-dev@lists.ozlabs.org, horms@kernel.org, davemarq@linux.ibm.com,
 haren@linux.ibm.com, ricklind@linux.ibm.com, bjking1@linux.ibm.com,
 shaik.abdulla1@ibm.com, willemb@google.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue,  1 Dec 2026 11:02:03 -0800 you wrote:
> ibmveth receives on a single RX queue with one interrupt, so all of a
> virtual ethernet adapter's receive processing runs on one CPU. On
> Power11, PHYP (the PowerVM hypervisor) can give the adapter several RX
> queues, each with its own interrupt and buffers. TX is already
> multi-queue; this series is about RX.
> 
> This is v9 of "ibmveth: Add multi-queue RX support" [3]. v8 patches
> 2-9 became "ibmveth: prepare the RX path for multi-queue" [1], now in
> net-next, which made open/close, buffer pools, interrupts, replenish
> and poll take a queue index, with IBMVETH_MAX_RX_QUEUES still 1. This
> series is the rest of v8, reworked after Jakub's review [4], and turns
> on multi-queue (MQ) RX on top of [1].
> 
> [...]

Here is the summary with links:
  - [net-next,v9,01/13] ibmveth: Keep a buffer pool enabled after its allocation fails
    https://git.kernel.org/netdev/net-next/c/5866e76321e5
  - [net-next,v9,02/13] ibmveth: Keep TX statistics per queue
    https://git.kernel.org/netdev/net-next/c/6b7a6698cd50
  - [net-next,v9,03/13] powerpc/pseries: Add hcall numbers for multi-queue virtual ethernet
    https://git.kernel.org/netdev/net-next/c/377031ad9d7f
  - [net-next,v9,04/13] ibmveth: Add RX queue handles
    https://git.kernel.org/netdev/net-next/c/ea5e7f338628
  - [net-next,v9,05/13] ibmveth: Register subordinate RX queues
    https://git.kernel.org/netdev/net-next/c/f8abef2eb8db
  - [net-next,v9,06/13] ibmveth: Add subordinate RX queue interrupt control
    https://git.kernel.org/netdev/net-next/c/5f4cb9bd4741
  - [net-next,v9,07/13] ibmveth: Add the MQ RX buffer submit hypercall
    https://git.kernel.org/netdev/net-next/c/292dbad86c3d
  - [net-next,v9,08/13] ibmveth: Start every RX queue on open and resume
    https://git.kernel.org/netdev/net-next/c/f3a2d857f34a
  - [net-next,v9,09/13] ibmveth: Keep RX statistics per queue
    https://git.kernel.org/netdev/net-next/c/704db97abc50
  - [net-next,v9,10/13] ibmveth: Keep rx_no_buffer across ifdown/up
    https://git.kernel.org/netdev/net-next/c/a39eb84eeaa7
  - [net-next,v9,11/13] ibmveth: Report per-queue statistics through netdev_stat_ops
    https://git.kernel.org/netdev/net-next/c/be6dc4f77194
  - [net-next,v9,12/13] ibmveth: Enable multi-queue RX
    https://git.kernel.org/netdev/net-next/c/e2a2365dc223
  - [net-next,v9,13/13] ibmveth: Allow changing the RX queue count
    https://git.kernel.org/netdev/net-next/c/85732021e62e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


