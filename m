Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973806;
	b=v58o+Lc/wafgLP1z3LRPHgRTzLfiIBYgNMlSp0f1HYOJgVntJxC4EKqmaItNZ+rGFoh6
	 LuV9+VGWIj4IkasdGQ8TpWl29FPwCtZv2GOsnfPlFjEt5pGHHRIeTK/VW8NQgC6J8Hdcu
	 IaY2BlWyZdX8JoHhW0xa8W1XAGDQ3fPyClLikL6mYsF9mem8HUquhR+EnYyAY14KAaAZ6
	 g9otnHcsctmpMrKipX+OY8A3aT/PakUrAPHGI5BoWgdzDHF/vlGMGMr6RhOJtVNODf6gx
	 3HbaOLi5dNUvOs7BfoCQHchVCvJcZeXYRt9Z9EjlbD3r7rJgE71NOu5QGD6lfTgxV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=bZ67d+Q4yeDW/wXnEtAnQDZilHEfA1FqoL3Hn/lFlu4=;
	b=vp9Of+p2XRJEbfihNxo06ikOmwKaNHr/k0PEvy3riGuDXtxqNn6KBhHw6/MeBj2zjIHG
	 Z83qpANANTBEOZFhVGIcMZG9LXuJUf5qLzA+2FS5iJGUYwejE1bhNn7/9Y5mvzT8yd0Yf
	 DDCWEwSfiNPUUkow6iNeLWJAPO5aJYQTVhXkDkAjhvj3mSknqYCMeSxPmAMvaTt67Lwhx
	 r3BDI+aJSfJteDpogIoyOAgBmG17yCStzCA2BJEuLz02NdyOjIObkKOT2MZltzqY7MDKJ
	 tQs85LbLi4a5coQQ/+qrmS+OgYgBrZOy2BXwgbDLtzohQvNSPXN+oOm7essixyERWeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqVOFjww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E63606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqVOFjww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57181F000DA;
	Tue, 22 Dec 2026 21:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973806;
	bh=bZ67d+Q4yeDW/wXnEtAnQDZilHEfA1FqoL3Hn/lFlu4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HqVOFjwwSrsC4QBBavQiQuS0OHd1ufA7598dgdEmPfHltQSPMqiuAJHAxf2wIGQVe
	 7LsUAxiyO/PasWz70gfO1PFhDqBPLojwT0TFobdUqOjJ4eFJWuxZlLkDkzRrd7vOWE
	 +RZWexZc1FLmepbY6y6fODUleA8u0/4D+hb3ogKD3gz1H3o7atsqCbrqzEgzhmAE+R
	 isfr4/u8p7Hvrn9+QJMub7uBdtK4BYXLWAuzNwGe0+gkAe/AQ94slbOM4VRB85eqGe
	 xN9Y7xoVe9WKoNN0c3ETDD8dXCd2MUoHOq0n0LLC4elnP0uIETP7AB2o3kj7f0s3Fo
	 0en5w1g/gc20g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AC6B6380823D;
	Tue, 22 Dec 2026 21:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net: mctp: propagate local route creation errors
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797380527.1280426.13132166913679091341.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:10:05 +0000
References: <20261211140139.10887-1-rlaguswns901@gmail.com>
In-Reply-To: <20261211140139.10887-1-rlaguswns901@gmail.com>
To: =?utf-8?b?6rmA7ZiE7KSAIDxybGFndXN3bnM5MDFAZ21haWwuY29tPg==?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 11 Dec 2026 14:01:39 +0000 you wrote:
> RTM_NEWADDR can return success and leave an EID without a local route
> if route allocation fails. Prepare the route before installing the
> address and publish it afterward.
> 
> Found during a Codex-assisted code review and reproduced in QEMU using
> a test-only hook to inject -ENOMEM during local route allocation.
> Codex also assisted with implementation and validation.
> 
> [...]

Here is the summary with links:
  - [net,v3] net: mctp: propagate local route creation errors
    https://git.kernel.org/netdev/net/c/7d36df5086ed

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


