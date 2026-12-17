Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516006;
	b=BZlghMu9QbLIBgLaN1jnpWhPBs1JIPWRFQkrxh1QcPi5hYW/cn83PJ2ikulXiHh7oCeU
	 bHw3O72QLVBr3rF0ZbJcYWFA54pZzJJiaIWW6DCUOPcelu+WNiUzdsglnu+4Y4YvEIwP4
	 /gvQrcRLUJYT0I+/BCxXlehUugqZgrOuhO5m9H752n5f7glvQHc9i/LrIFug6oesdUD/a
	 NllRGJ9cY5Dwh9Aru8cmmQ2VQE7h5XRGb2Wyj7DC9ZpDHJLfdVsIruCyWphcMv3BRICqy
	 yqW0OlVI1lzTWvzsVIYzoNjb3ntIouy9QTEgb77+Xv4IxOWom65jXPMsIIEPMkEEW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=iqtt2HWM8qQWyz8629+AEKWmaOkKLMpabbAXC4i5HVQ=;
	b=fRRge92fCg9Vcir3opzt0cjuQOlGRGVmfK0VqRGuzgcSOnmLBCeQ+H/06pLuFfl56Gsb
	 q/o74ixgYc/pny7onSxCzW+71yehqFPAkC7iXIhMR2MdfeZ0aJtbuMoMC9H5bgEANYjd4
	 YGGhhn3uK3wnuh7UCIbr7AFw54Q0LYaZuUFq7ifoJip3xpiHXsB+bA4mkulv25wisN33X
	 aEu1HBpe2+kx5M+zCC5EYOmyOFaOjLtWvZUxcOxtKkN5OEoMNoKgt94TCoFLX+ywR5MJs
	 4+Tu6U8/oGcphAVN/63Zqwwm+kLg4J8x07REV8qBmk69EG49ceRXjuiaLLSCfwKvjLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJiX3r37;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2434C606A338
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJiX3r37
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05051F0156C;
	Thu, 17 Dec 2026 14:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516005;
	bh=iqtt2HWM8qQWyz8629+AEKWmaOkKLMpabbAXC4i5HVQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eJiX3r37+xy2Uv+wHdpsZOHRs0KWKe8c9llVi7Hp62xhjCzaHV7YT6B45fH8Lu2VD
	 3HO48ZBM6sG3vDUDR5Q/Q0ulZuJwBHiavomN1MD+LHIhzs2DNKTHnkHbpRZq+dozoH
	 e3WnK8M/DSORLj2rp8qtGQMec9fEjHmm6AtuMbA1o/BeQKtNRENw8uZ5dcFpROIP1K
	 7OQOkJSNmlyIGLviYnorI34G3YyDonGr4WZJECF3jrVZ9zW9VEk5VoEEiPBhtkYDrI
	 DGtDDg4vV0CnSBU5FxY5Z61r6i4RwpzxGQcWn4j+xxmdposVm+x5i7oLFYH2Lwzei/
	 8ycqXmxFj7/kQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B56793811940;
	Thu, 17 Dec 2026 14:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: fix divide by zero in tcp_rcvbuf_grow()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179751600440.2424521.9798948718198954585.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 14:00:04 +0000
References: <20261216123615.208371-1-edumazet@kernel.org>
In-Reply-To: <20261216123615.208371-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com,
 horms@kernel.org, netdev@vger.kernel.org, manas@hacktron.ai

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 16 Dec 2026 13:36:15 +0100 you wrote:
> Manas reported a divide error in tcp_rcvbuf_grow():
> 
>   Oops: divide error: 0000 [#1] SMP DEBUG_PAGEALLOC KASAN NOPTI
>   RIP: 0010:tcp_rcv_space_adjust+0x352/0x9e0
>   tcp_recvmsg_locked+0x1c72/0x2e70
>   tcp_recvmsg+0x28f/0x780
> 
> [...]

Here is the summary with links:
  - [net] tcp: fix divide by zero in tcp_rcvbuf_grow()
    https://git.kernel.org/netdev/net/c/484e57d2728c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


