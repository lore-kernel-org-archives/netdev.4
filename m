Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868014;
	b=sgAPTsW6fRFa+Un5QEoGvKPStE+HbsUgZXdKuFQMljkc59yEkQVbO1ZtZzatWHFYX56U
	 CAWf6tA8303WdDRp3NSsaW+qpL2IeXLJo1r+zuQSt0xmsZAVnUcWvOZGxeIS2fydnO2uC
	 oqwWAriSrqG00nQRYwyI2LrixNEJwJfEqEtm+WZW95gn6eL1shqqInPiMrEZC2PxiUScJ
	 5zN6ldfvFy2v0lFVWP1+Puc0kOvRe1RgMPLMUMUnLYjSGuN0arH22JL0HNzfn/hCUHMXY
	 W4sN5Tvh1QjhId6Lz4ZcSA0tltLYN4yCqyRb2K6Psewqf79lNQ9uO8xo9V5CvJPlF4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868014;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/STDntxc8otdrEBNwkxglfZCoFiAd/F5DX1WLxPqqMk=;
	b=dyT32WBnifHTL05Tq3BxrZlGSUU/KOGYAD09FL13mJQoGd6J3LFICd59SxJ1J/Wg9WBs
	 BdWDRpF8o56oz9znKJaKFTlryyxZ2j//dPPS2F/Z4L6pHb+0TYoFT6PqntbeDxOJwkECn
	 CHnW0SHa1HWtJItEhpdrgd2UIHDs75919LQ6HRKssYZIfITfyofnMe5X8euK4BtnlHGAn
	 7+Ygp171Z5FAaO8ho4gn3BHEQ/iPMmEvZv1lqhwkJAo5oPCvAbCODV5R1PVQP4LCkgXe2
	 6xh+WcooxX7XDOWUlMlkAz/LikbagjtrCqOiOhO0Wyd3/a98mIQGXgcIGt9QSidzl1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goHl+Di0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47146606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goHl+Di0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0EF51F00A04;
	Thu, 10 Dec 2026 02:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868013;
	bh=/STDntxc8otdrEBNwkxglfZCoFiAd/F5DX1WLxPqqMk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=goHl+Di0f8tp1uCj8hfqb5sZFblW9pmhkAfaUW6FRkMjB/zWBj+V8pdZDEw0k2QMc
	 q/Oz+tF5t83NqVxl2zPgnM5DiN9WcigO+e5UxA5c6Gl2C89xAMdYWRZKDzsvk9zuVF
	 WZsK1iapor5DAeb97EJTExpefdSJxNeJWLMEI/ibtzxJuKPXVkQZTJFxFp8d4v88ed
	 c8tbiiMBdGkDy79g+V/aI5CNeWDoQW3423xIDhLfLrGQsd9Pq2ZOqx6jfc80gWcSvr
	 Bw6FRPW3msih+OEkyGIWUeESEqF1SZZuMCd0aRKphC96v7LHQ2gu8Iu6VmVn9DR7ye
	 dHhgoyW6OdB4w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C55380AA52;
	Thu, 10 Dec 2026 02:00:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2] tipc: check the monitor record length before
 reading
 it
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686801240.2759726.11944599064707913362.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:00:12 +0000
References: <179636224074.1014632.10566081812466493344@gmail.com>
In-Reply-To: <179636224074.1014632.10566081812466493344@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, ying.xue@windriver.com, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 14:32:08 +0900 you wrote:
> tipc_mon_rcv() reads member_cnt, gen, ack_gen and len from the domain
> record before it checks that dlen covers the record header. A node
> whose monitor is not active sends its STATE messages without a record
> (tipc_mon_prep() leaves dlen at 0), which is the normal case in a
> cluster below the monitoring threshold, so the receiver reads these
> fields past the end of every such message:
> 
> [...]

Here is the summary with links:
  - [net,v2] tipc: check the monitor record length before reading it
    https://git.kernel.org/netdev/net/c/8fe5b963ebd5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


