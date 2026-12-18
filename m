Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637812;
	b=NVV8ACq6x1phasvj6G443JtbkltECx68qT8/ghMzvbX/UEalD04nWZu5dHDQJs0KJLO/
	 egZPJmrp+FDcQSzmVBuyOoQsey75Bo4y78mnBzZCaK2CtaWC3ZIhYgL48Y633fKO0Z1x+
	 dkY79XsbegA0k8H9QIISJK1APeH0cX01kXFQ+wFBUGa7KMJdwo5oZv5EgsHKLc9EiiAZo
	 8wKGPUVSRgpx2fqIwgy+t/Rz9tOXABUoe9EUTNooCDx42j+JZ5m+iqFnuGttaNqT5352Q
	 NnM8OIdBu7Li71hMSvRVjXRNImuksHbkclbQi8CqWpu89+QR3pP9Qaro5JnkRffDzZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XIZIREpaNqxWFSGxEyX5J1fn2jY6Geo4p0l6sWh4M24=;
	b=e9JKBX/Y2ipqhP23LrO/MHyn5drUyMX0eA0owQwrzXeBbi1zr8dgvHmgnAVHDmqC/Jox
	 rnPyIDrXdmRxr5NHYEl61cco0YeHb7xtadSQeA0PS3QE4FgdM5MSm233GQ0DU2T2rDdPY
	 Jkesgn9+3SpXKg/jQyoXHMd7OQcEMbRR14dS60C+rYrFdxRduUM6P9ahjjPqym7Pu0OW7
	 +4yPGDfpvoXGOicYkBH/IpvrNHUQxSTalPG2fQLvmQU8nONa/puWGlKzypg+mzeQ15FR3
	 j/RsHXjlnaxXrDphA4rMBULR/wVihQkBECYGWrxKnyDAmsgLiBjJLseE47SmYvdEt/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzQ4HYYE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A91606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzQ4HYYE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B94E1F000DC;
	Fri, 18 Dec 2026 23:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637812;
	bh=XIZIREpaNqxWFSGxEyX5J1fn2jY6Geo4p0l6sWh4M24=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZzQ4HYYEE4u28qR3pQ0pC2j0SjmUQvEqAlp0K6mClI8oQfpM+LRN/jW8HX0Hu88JU
	 cWL9h6rcJRvZ5YAzXCGO/n8a53O5yakzyDt/JKRSzzFcvUAfLC+Y9OGn21LXMUWK+c
	 g1rzXFMNlnyRMgWkhVVe7nYjfom/xJpJY7yd91rCA0FsBWJOs0PR79ETveGiF51bQk
	 ReUxXQNN3+lqwraIKVuBtf1Axv6XdS4QM+Hyw4DWdX1YP4C+2UjIDRYYCtMvvtKB5G
	 6wNvEPtgs/TfXahL15HR08LpQmFeLyEw2ofEn1t0VLPtEg7i8yL7vjObcRfTCMpjLc
	 HhbzgOycG5CzA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC0839301A8;
	Fri, 18 Dec 2026 23:50:12 +0000 (UTC)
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
Subject: Re: [PATCH net] net: pktgen: fix overflow of pps and IMIX bps in
 show_results()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763781099.2040960.9235829470623197437.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:50:10 +0000
References: <20261212-kbug-l1941-v1-1-95ef3442ce5e@gmail.com>
In-Reply-To: <20261212-kbug-l1941-v1-1-95ef3442ce5e@gmail.com>
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 stephen@networkplumber.org, richardsonnick@google.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 11:18:58 +0700 you wrote:
> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
> 
> show_results() multiplies by NSEC_PER_SEC in 64 bits before dividing by
> the elapsed time. The IMIX bps product wraps after about 2.3 GB, so
> nearly every IMIX run prints a wrong Mb/sec and bps. The pps product
> wraps after about 1.8e10 packets.
> 
> [...]

Here is the summary with links:
  - [net] net: pktgen: fix overflow of pps and IMIX bps in show_results()
    https://git.kernel.org/netdev/net-next/c/c5a2634b149b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


