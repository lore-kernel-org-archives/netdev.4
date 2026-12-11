Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962816;
	b=4MD64z+ctnoXWgFyXH4VKPJB8iXeF2p6778NY8lTWrt3v9Xtkla1zgphhArpq3XCG6ub
	 R7NBk6TEplUzxyyU7OWaXV5BUUCVTidAJrzcLCw06cxCJCnsL1o0A5q4ZeOZCqMj8P1Z8
	 CAtc71R6aSkIsjbyoY3ZlBuhZhQ1SBA9aLJqi9Ck5RTQL/lD+/6y8gj7nifGo/Z1Bmxl1
	 Cb22uA5ZSexwmvcDnwBSGCm1mXVpt60jWqt5xKv5/OcDy77uvpQSMu9LdBNJ6LeVxu9Q4
	 vifTHY+qh0w4RWLc3nFBYUn7CaLeWPQWoiaGqImKGRPWS/rrR9LVSGB0iVjeIO7TbcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962816;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=UWv3BJQB7xgKW2qT2ft0KdfrH/veexd+xyZ1mFd9XSM=;
	b=H7KpfzuJMK0lKuOycpONdqhORqBXmuuhP6AKq5wOOjX++5LIchjyea2rb1m2Sdekj8pt
	 V6iA7iBSeq2XEduDfVBxmIuXnhNVnixG6hG2fzg8vgsq+V27SvJ73Xa3BYRDfzqu4csa3
	 SA+c8uicp20efNhvcSaDgHheNBfygPgMTTG8l6coN/EGG74qINbAvyakKRt9VbWFeo2fQ
	 E9an+3NzQlyZheu1pbDNWWguDOL9GCC+8frrNe4Mm8SESlK1A1voXf7atBJ2ndctd3Nss
	 AvOgQxG8b297v0mi7/FzEh796wveal1EUkar7dkPNCpMm3n8MZWijAoAGUg3D6ipsgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxTt+XPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60B1606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxTt+XPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13BB1F0092B;
	Fri, 11 Dec 2026 04:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962816;
	bh=UWv3BJQB7xgKW2qT2ft0KdfrH/veexd+xyZ1mFd9XSM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZxTt+XPMGxIyKwtgZgUdSWln5Oj9wtbIvZvjLG10alKe3n9BDfSD7DIPRNlXMWMBq
	 PY6gB9K15pjOfBfQkTn1QrOjHyQyVGB795ghysl09fnH8ENeErgGII4pFXI0PywnLf
	 S2iXxXvCgbg2TxeYzi7x2U7hvKpkUg1dJuMY4vLgAAHnLjQ/MXcnI5R7Db03r98IA7
	 SHbSoTjb4rf46puCAEaagdIlFPCDn/d7pALWr+PyoD9fBs60UJ5rS7nQI8WXSf1XTh
	 xW6wXzKyQiwur0cvhN1elQTqSiVCHXwx+BwtNwOuyVe2STbpmzJD/Qf5fBwEpN1GKx
	 KRClkUVY3jW7A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B8A3803221;
	Fri, 11 Dec 2026 04:20:16 +0000 (UTC)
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
Subject: Re: [PATCH net v2] dpll: do not overwrite extack messages set by
 drivers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696281515.4064330.17958404209573818798.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:15 +0000
References: <20261206194639.911237-1-ivecera@redhat.com>
In-Reply-To: <20261206194639.911237-1-ivecera@redhat.com>
To: Ivan Vecera <ivecera@redhat.com>
Cc: netdev@vger.kernel.org, sashiko-bot@kernel.org, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, aleksandr.loktionov@intel.com, milena.olech@intel.com,
 przemyslaw.kitszel@intel.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 20:46:39 +0100 you wrote:
> When a pin callback fails in the frequency, embedded sync, reference
> sync or phase adjust set path, the DPLL core sets its own generic
> message: "unable to get ..." after the get callback and e.g.
> "frequency set failed for dpll_id:N" after the set callback. Both
> NL_SET_ERR_MSG() and NL_SET_ERR_MSG_FMT() replace any message set by
> the driver, so userspace never sees why the driver rejected the
> request, e.g. the zl3073x reasons for an invalid output frequency or
> reference sync pair, the ice admin queue status or "PF reset in
> progress" from the ice get callbacks.
> 
> [...]

Here is the summary with links:
  - [net,v2] dpll: do not overwrite extack messages set by drivers
    https://git.kernel.org/netdev/net-next/c/0f31ce307f7b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


