Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577410;
	b=cdaspbZ9u+gXTKJ4M3PURPGekPmtlA9idIDt0OZnkDu3Pw5XVWjDwilU4iUCIlFYbf0C
	 syH/KEqeYyjtePwR75/6csWpKXZth2dKaqTruLMEoWZNpWtmC/RlfG/eRfyISMLsAzyfJ
	 qjKD1VR2m3sUq4uQxQCCgqrXRYo6BkJdQR09lkm01j7vmLmO+7rFs/O09HIy90dpHuWyD
	 kww9QBoISP9EK0XjhVf9ESyOs4pgWervIo/uM2akRuBc1aXqj4qk1A6Igs5+7wp9XgmxQ
	 eTSDjTZY9xe6YwuksM5lYwHqsAdw60jdcwIx/qVGJtd7bwECGVO2mDKO1/aOb0mzFsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=U1+hERQs/0DJkxiRLT2hT83OnJva07I1Ol2Nr7e2K2w=;
	b=YZtC3UxAIHrqa+h69UbZ4mjZE5AG00qToeuXOB1hic61Fcj/tcyTfVrSLyA5V6kJCESw
	 xwtmSN/46dfuniLvEZEF1j3BCqPJDFz5G2JJtbp7jJwe5tAk6h0W2KRqgv3Ktv7Sgto5Y
	 aNF1is5KbjE0H7UcRdKB4+veY2CAMJG0MPYHKOkU2QfwpCNAgFWmGICKaxfda+aJ5CdsH
	 b/JStP9QtQuR2WRnMyG0l0dgtFOkB/6k9wQVBMKIun0ngZMGLq14hEmCp6LHWUAi5mLib
	 Db65z19SAsrCNeigJgDBcN2Wk95rzFcfzc0xqYmMpSq53n6BocQ5t9SfQ/sTLhbX/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTt46hng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB2A606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 20:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTt46hng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 497BE1F000DA;
	Tue, 29 Dec 2026 20:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577410;
	bh=U1+hERQs/0DJkxiRLT2hT83OnJva07I1Ol2Nr7e2K2w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MTt46hngBajBmBB2MzaK8e+MrhrMav31drI7Cx3yIccAkbbKX1H4CaUomWyKKJXtg
	 utpWKyOTt0djJsdMcobMoqRKkzqIm97iXw050iYQAESDGslZ53diKkMq+yEk72SdDO
	 P6kS7o0nDEAMpSHsdcudbWfzeyoBVGTSIpVWXvUdbpZzhziTOhUaY6/ozQkpq7aZQQ
	 FUbRlKo+eWHzVyf+6nnCp+tqYT2QtnbpKP8k8PE7U9iCyhF6GZ1PSjzwO/4u2RlN/m
	 01fKWPjQP7sFqy1jZgmXomn0kvYZFd/K3pr7cVXicEX8zbL0kj0S+Zn1HcaQU9siGy
	 ZwKW3PaNt2d5A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D5CC380820F;
	Tue, 29 Dec 2026 20:50:10 +0000 (UTC)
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
Subject: Re: [PATCH] gtp: unclone received skbs before building echo responses
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179857740879.3055600.271863657567257889.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 20:50:08 +0000
References: <20261218142944.157934-1-foresthhys@163.com>
In-Reply-To: <20261218142944.157934-1-foresthhys@163.com>
To: Forest Huang <foresthhys@163.com>
Cc: pablo@netfilter.org, laforge@gnumonks.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 osmocom-net-gprs@lists.osmocom.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 18 Dec 2026 22:29:44 +0800 you wrote:
> gtp: unclone received skbs before building echo responses
> 
> GTP0 and GTP1-U echo handlers transform an incoming Echo Request
> into an Echo Response in place.  If an AF_PACKET tap cloned and
> queued the receive skb first, the same data buffer still belongs
> to that capture and its queued packet is changed into the response
> headers.
> 
> [...]

Here is the summary with links:
  - gtp: unclone received skbs before building echo responses
    https://git.kernel.org/netdev/net/c/bb992088f784

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


