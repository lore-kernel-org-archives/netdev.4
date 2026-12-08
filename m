Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693410;
	b=AvpbyrpZufGdFcPYPGjswEvWk/AWRsmyL19DITa8xkw7RMZ+LiX75LMfJQ/ciyh8eYfK
	 DFQ+boZGLTphMSbs8LKvvxtZOw0zGf3/UOOA2eQTym6IAlwUMsdpqJcDYx+QTnW1yWBNj
	 JDJHbSnlygK5h5gyqFo0yv5IwM4D6E38f7CFNcwNH83ahx33EfWbPWvu0XhrUufJbBNYU
	 Ow6NJXMzru2inr3jKxxAlwMcYUbvYaBloEN2yVWIQyAohHlquVjVpervnnvxuiYXt0Fj1
	 dPjPo/DIcA41i3uq9QKpvQABObjHB3IIWDJMDnP6KWi32LumDlBW4II373pbXFKH5pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=b6Uh0WIeC+8AZAWy1ChlIeVSYWgJ4y2gQWLcnfiIY8k=;
	b=qcq5Gr0rJi/NHG0M9/o8cfzMNfAzFt3K6HEqUNTFl1GLjDTzX4KlI3WX0PPcgMDVLt6I
	 N8k+oMGK6D6zhSQc4+T3xDhV9hE5h43t1apq6xyRJWRJcyN5Bair/NorrNsLXBx/tCDFz
	 Qw4tBv7Cju1rs8Pyz0uhDiDOdVUucr+wAgDda9nHTWDIQxBdELVMUdykdFnNbW5IGxrnF
	 ECA6nNfx4WE6xOEmD0LOnYdKd85OKe4FaUXFpTgcTMNZG2bOBrkTD3q39QGuTPhLjmi38
	 RKaU2iqc3apPsiYwqDTqEWJG5FTONjWSr0hPgvNNkjt26P76wcCCohFUAN++KQH/owA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3dEfLDm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44248606A68C
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3dEfLDm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E26411F00A11;
	Tue,  8 Dec 2026 01:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693409;
	bh=b6Uh0WIeC+8AZAWy1ChlIeVSYWgJ4y2gQWLcnfiIY8k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=A3dEfLDmm1snXYzVBNEu0iL/zOeic7rAIeQDjKblRAEbza4VbEjg9WTJ2225OZl8y
	 3jGHDsI/Sd2KyJfJ7fZ7P0EenSDcVe6CmhFI5sF6mVGZ7okaeZYWVcF/PwizcgCOih
	 F42t/IpNlrM97ucBqAsAFOp+sWsWvf47GWWq5Ov6J2vHLTgI/Z70S4AfE/jY2gGQlp
	 dfukhQXIribKd9STC2V1pK1VLU5K0N2SXyx2Y7au9ySjcu4jhYAulY5iZyvVMIIzH+
	 OER9m8hCFQtpmoKVopixIsXG7cHEYCgKDKnayGCgs3LgN0dWL/h0GmAytdHCiMadrs
	 B/jf8at5hkkKw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C023800466;
	Tue,  8 Dec 2026 01:30:09 +0000 (UTC)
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
Subject: Re: [PATCH v1 net] tcp: Skip active TFO blackhole detection for
 passive
 sockets.
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669340840.393359.9156331603426099218.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 01:30:08 +0000
References: <20261201104011.2286047-1-kuniyu@google.com>
In-Reply-To: <20261201104011.2286047-1-kuniyu@google.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 19:40:10 +0900 you wrote:
> tcp_fastopen_active_detect_blackhole() checks tp->syn_fastopen,
> tp->syn_data, and tp->syn_data_acked to pause active Fast Open
> globally when an outbound TFO connection hits consecutive timeouts.
> 
> However, tcp_fastopen_add_skb() also sets tp->syn_data_acked
> to 1 on passive child sockets when accepting data in SYN.
> 
> [...]

Here is the summary with links:
  - [v1,net] tcp: Skip active TFO blackhole detection for passive sockets.
    https://git.kernel.org/netdev/net/c/a315bda185d4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


