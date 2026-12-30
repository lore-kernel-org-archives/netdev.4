Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589406;
	b=Ba/SkveYFUCS/E3y0s+RDAdbUb3Oju+ohplVPlcVGEVhM2l636PpWTlvw63RphVyLDo7
	 Q8xCV/GY+wVM2q1FO9jd1PN3UOkwu0bFoCi9tcTEzRcb+VHnLs+VZcrVyo4gJ+BU3/zlR
	 a0ZpvFd6bPlSRfzVEIZBydRvpGX/J4puZaKIMFwVakMEZquU5jHGJ2CONgLiNI7ko8EUV
	 5ihANpO5599EJ6phTBpk5gzpwVMwr033f8c2dCq1a9FeVa5EKOvcAsv6Vb/9DDGPdUI9t
	 JLzIOPQuV5avIsLgWt+09WVlFBksqBqrXWXPKo6lCAu+VRXpkRhSd07WIJOwyU9FL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KYIV8OWlPeQ8BAPgB4lDhP1hJ0nzS/wjzGrizXNu608=;
	b=er/MdipH78JqQS/IFg177E6Y5qVk1uODqNYqQT1Rpkra7a991khOIsIyVirMU99c2H4w
	 0xPXlhyaJuiryoeqXxdWcyPMd8wyO9QadPQ2Df6CudoQssiHip4TIqu4Wt4ND+gzBLHLb
	 zYnxH3gjp/YYqkS3wfUBB86KC61D176589aZqtt+VXKnj20kojZXPuHRCBY/JsmK3Zk/j
	 YrITD82IJwqjuzUY6CwlasdfeFFCo4R5XvdNT8xfnFrBXxHHTUh6NYiBGJghMovVMSHzD
	 2v5slY66jzTPqqBuukC7D7PEKoUeys+75E37x9xFtRCtCO3anojiNi/0e+P6xIC13oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQxuplQz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B05606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQxuplQz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45F01F000D9;
	Wed, 30 Dec 2026 00:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589405;
	bh=KYIV8OWlPeQ8BAPgB4lDhP1hJ0nzS/wjzGrizXNu608=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DQxuplQzGrOYMX6BKXsL6OR+hDp2M6LAHHjIqeqnAiGfn+MfsQHK/fv6KJyvXr9vr
	 /odBg5j0ydHvLP6u0jObF3qGpwFpEXykB/PHJXZqgwEkbtLCTZzMz9n/98bsy8/f1q
	 HAjKxaxgiJaTPtQodz1THLIkLVfk6gEQp3d+F0H4JsCwuyEAeCkcZxrKBIia9x9fIZ
	 jxYslXeaPPjyxaMERj2553P/Q/zl/ylaLJuV1/7M+N2W3Y94wHnxrZ60WB4O17JxJc
	 PV19zAaBdiOokVCvmCn+0MN7C3YPHwdcEyuUh4d2+OCwIIZSiptpKCJF6knY/tdOci
	 llVERshHC8zIw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D9E380820F;
	Wed, 30 Dec 2026 00:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net] vmxnet3: wake TX queues on link-up to reschedule the
 qdisc
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858940455.3122432.6870898450894013867.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 00:10:04 +0000
References: <20261221033740.61793-1-sankararaman.jayaraman@broadcom.com>
In-Reply-To: <20261221033740.61793-1-sankararaman.jayaraman@broadcom.com>
To: Sankararaman Jayaraman <sankararaman.jayaraman@broadcom.com>
Cc: netdev@vger.kernel.org, ronak.doshi@broadcom.com,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sbhatewara@vmware.com, ronghua@vmware.com, bhavesh@vmware.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 09:07:40 +0530 you wrote:
> An skb requeued by the qdisc while the TX queues are stopped
> can stay in the qdisc after the queues are restarted, until
> another packet is enqueued on the same TX queue. A TCP flow
> then stalls as TCP does not retransmit an skb that is still
> in the host queue. This is reproduced by changing the MTU
> during an iperf3 run.
> 
> [...]

Here is the summary with links:
  - [net] vmxnet3: wake TX queues on link-up to reschedule the qdisc
    https://git.kernel.org/netdev/net/c/b1cf50935751

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


