Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095805;
	b=uq1WoMDK09Gh/Xp1VSJZmnYMz8KgYxzneNDyY2aytd8UEzRiZcS/Mmzd0qEPivvvsx4Y
	 fLOABh488JtGaqZ/+JBQXR89KpXiXDmB2+MfmroRf23rDZrrKHfk3AZ9unqC9zgz6v1iu
	 yHtHqyGX0eSND3cn/1a5c9XZMKDNB7hg03npYWecAbfLqdVO3o119UB+xCrFLQmfsbl0r
	 44RFlgiBoLuxqyXPTds91Ue0hIAlDPIWNMVqYSEIELjiWr4e447iZKgD+HdWavs5T1YOw
	 M53t3yCsy+vpPlyQp5Px+kDjVMCuFhwsS9NrLpsmwaCrp4FfmEGvQrGwNGjfwHW4O+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095805;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/S2nxGQmyqDYjjpKWNt+fEYn3PFiksDH2IopC9aPJt8=;
	b=PuvPudid/2AoV+ym+8XfUhhlnf39a3tbwTSHVBTLan59zNwVzOvKwjY7fJ9RLqgvA7cd
	 +wXoaVGfoEjW4xVqV/BX23D2yxuq394JPip3lNNtuvwO9UsMw6Uy/BhnIS0nrcfE94sF4
	 sLSSV1vqP5Xqjxgds03YmSaPMZteuGdOQgG7GfuHs6JBmGjO2c47kY2qVgx9nhn9WkkuT
	 ior4ZlNVXMryjNRUPoEkLl6olUS/J8bxKGww2iA872jPzfvmmxhz1+0nHBl66Uo6ZBci9
	 uz6t5qhACR7PSuxbfTHykvB6RaJ1NocfFORfjYUSykHx+Q4WlHSZxaG1xItVAMw9O6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC7VCtqL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7CD606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 03:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC7VCtqL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6B501F00893;
	Tue,  1 Dec 2026 03:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796095805;
	bh=/S2nxGQmyqDYjjpKWNt+fEYn3PFiksDH2IopC9aPJt8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FC7VCtqLtaRTNxiF6A7+91KQVhcbxLbIG/9JXFYJoyl0bcbakhlrPv4VqHzb0r4yr
	 w1l6s1HozYiMX2ayLccyUs2jwDEZn4ePYBMDbW027B125FH+hhcAYEt08+moiPXHeV
	 JX7r1c6cwySLKGSXu+apSQZ3Zh629vCwxsTtYI6Jb/E6VlwXHnMI4B0isWrSGrQBk/
	 Z4n8FJlaLuE/FESNfFf7WB1o/eeT3ix0YX4Tq2RWnuxDDC5YG9JiF80g347NrL0/IG
	 kfOoT+IX7g9H57utDUSVq2/fMizrX+//QlDgZ6Eyoo5S5UMMpiRFQ6HP8hTJTDT0xR
	 UVbIo4Wzcqcig==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE7A938068C0;
	Tue,  1 Dec 2026 03:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net] MAINTAINERS: update ibmveth maintainers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609580453.4168356.10017259737300255530.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:30:04 +0000
References: <20261124184241.40470-1-mmc@linux.ibm.com>
In-Reply-To: <20261124184241.40470-1-mmc@linux.ibm.com>
To: mingming cao <mmc@linux.ibm.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 maddy@linux.ibm.com, mpe@ellerman.id.au, linuxppc-dev@lists.ozlabs.org,
 davemarq@linux.ibm.com, bjking1@linux.ibm.com, nnc123@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 10:42:41 -0800 you wrote:
> Nick Child has left IBM. Take over maintenance of the ibmveth driver,
> and add Dave Marquardt, who reviews ibmveth patches, as a reviewer.
> 
> Acked-by: Dave Marquardt <davemarq@linux.ibm.com>
> Acked-by: Nick Child <nnc123@gmail.com>
> Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
> 
> [...]

Here is the summary with links:
  - [net] MAINTAINERS: update ibmveth maintainers
    https://git.kernel.org/netdev/net/c/5b5339693f00

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


