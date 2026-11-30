Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010314;
	b=FbEGnYPE+gHqPwoLTUctF3T7qmgUNlhvk/+ZMjZBFnk6lvJxxQ9+B/AqtLqR9v5Xdsp7
	 gdIcdH9oLUhXTj7VutMgWznyBGGN71npPf/YX99A7qAxfPGPz00RRvAGN18ofLryS6vhA
	 2+2/xyUwlwzj2BeBYBGXdaxZ33dKCoBF7drYp48dfx2XLNgYGVhK7z+5OPBTaFTh515ZR
	 89IErm+cSpK5A+GdWlnmekgVk6isKVISMSeAQbJHnlfu6qp6nrxkEy4MOsAR90+EfWKdX
	 TAfbZzSQNQZPwBRM7Z7RAdJNtvShKO862epLgeCVW8SGlrA2osVMlYQJxwYjFK6PA3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=RaddIBdkhnD8qE/yK/DNgkABxLQ+cdB0yE7QVCsmpCmh6tCb6XUMizbSLpnZhAIZjRq5
	 fVanisHFJvgq2MpZE73of8tNrpPwNgDikpLlWduofmnWNFUuwx7aZin0pvilqhfl9OwAN
	 KFqV6fHtpDzIjZGit5SLF0CjzbJxRjchL7pJAYiKoeP9XWbWden13iNC2iretmFT2ZdYR
	 CERwXubCq/pVmTG1mQJ68XEwqm412GX8Q75PQPpRiNramIzVeuXxPcDCdftO4hrEP2Y8t
	 G0X+dr6OedmfGi+eWDe1njwDYNiNnZF5RVLqdwTn0546fsF9Mi9o1cAQGaI+A3qxa7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pogkkobn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081A4606A32D
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pogkkobn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44EBC1F00896;
	Mon, 30 Nov 2026 03:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010313;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PogkkobnHydn2gf7QiA9XC5y3yVoIHBejSnxE194A8ooZ5nm8yHQM4BPRjZOgtXxN
	 67QyWZBuVBayPzWr4tPGo6nW4L8OBV/fmAmlhz35mizF5ydY85Wj5oZfytkeWfWy+0
	 jMLp5c6fXwSc2cg77dzJ1nJ2ysf8Ob4TrLxW+Uc3Y4LwM58YeRHxYvuU+b+eaqh6tO
	 HvkDhhVZtrpeYLjLl2XwFWgnLIC8rCiEIekc+gCVKlp2YCzlr0eb1F8L8O0zkuISrd
	 g7+sZ7Qaq0sW58KWioEpeoy+8aASvG3b2KHVcvlWYeUIjWk6aprCM0WzrJ6B9rAFnp
	 Pe4lgJF0riFRw==
From: netdev-bot+sinfo@kernel.org
To: Faliang Wang <faliang.wang@airoha.com>
Cc: netdev@vger.kernel.org, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: 
 Re: [PATCH net 0/2] net: airoha: fix NPU mailbox and WLAN initialization
Date: Mon, 30 Nov 2026 03:45:12 +0000
Message-ID: <179601031281.3305.7808189251402197179@kernel.org>
In-Reply-To: <20261130034106.869059-1-faliang.wang@airoha.com>
References: <20261130034106.869059-1-faliang.wang@airoha.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
