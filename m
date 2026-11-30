Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062806;
	b=AeFIUsh9lpcuqFggKl0VAbgCZdV52+tPj04S0nn2EaeWP60flNqSosSrppLz0Vih8guo
	 VVVMkWs7AWzb4N180qaGV98+VHVbdU1PzvHhpYimofbqwHVJlMQolQWOw/BX88haJWxCp
	 k6Ry948GuDAm50eYe740lbBJ+6UJY+bzzFNa20apBfyimg9TMt7EXKeroxK5Z1bq8Eekp
	 4fsIabE504v80VXh12txjUP3j28m70Um9dBiyLS6shunKXLNV5ju2taCOtW+GI8nvTR7P
	 h+fJpzZr3DOfFe53ALkg5oBznAXrF1QiSvrGu2KFY2ERY8VNjPXclCU2Qzq30JfOCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eFzu8va6PzEGNDXsN0ziIMCOdlokLHsdS+Ir0z3MiiI=;
	b=B6I8RdMJAbEaqQIb+fZ6lTqkpE+AkS8MEa0oj0do1BZKAGRQ/ng0dhm9CSIaXYYo6u/F
	 QCAfkozhPuF9V44cqo5dEErMxpjboE50kpGduR54rQvZpjB08hOSmItCrkWBcfYIUQt5R
	 PIExJSrw29TFtJTSCG4w6tOxJdOYhqtrPxQXFqG46queoncQITJzDubUK14bPwOyt5K8z
	 GxVWj9yuRaA3cdYwL7R8AhxLZyId/M1chptRnMZAfF/KBCEv7V3QyEiuVFdpISFL+FhYz
	 pOERNPHk4BqIKnG3tA7vOyTadAveqVRr5HnmRcq+AVXGXRjMdioNG6ktUykxenvX0Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wbo+3XIJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2879606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wbo+3XIJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D72F1F000C1;
	Mon, 30 Nov 2026 18:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796062806;
	bh=eFzu8va6PzEGNDXsN0ziIMCOdlokLHsdS+Ir0z3MiiI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Wbo+3XIJc9yWhC2sAg+FT3Md9j9yA1Fys77pUnrpTDeKBVMTUoD6Pypnc0VV+ylHk
	 u5uWjbEgo+9ytLQadJSL3uTrqM4+3FXtYNT+Bik8P3oasTsmPgEx26eI58TYchL/Ql
	 bkxoo2wYsJwAQMez/6NGq447mgckNkDYP9a9wsNTiMDTWJXRsxadNURqDhxTxTiS6k
	 AwXcFWVMg0KLrRxbZx27ugDi5o1eYBX3LeiBabDy47vGbqCiHyc/1l0MbYZ+YU7HV2
	 rNbfOJw8ba4ZfhTtG66BkATL8gT3C9SRdvFg/XuGnRe/+Z3Lo9Afsuh5kLETXcceEr
	 IoJc475m32Alg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3478F39E8A66;
	Mon, 30 Nov 2026 18:20:06 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] remove unnecessary cast of RTA_DATA()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179606280500.3477659.16511278635261714255.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 18:20:05 +0000
References: <20261128182719.1476909-1-stephen@networkplumber.org>
In-Reply-To: <20261128182719.1476909-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Sat, 28 Nov 2026 10:27:19 -0800 you wrote:
> The macro RTA_DATA results in a void * pointer so the cast
> is unnecessary. No change in resulting code.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  include/libnetlink.h | 2 +-
>  ip/xfrm_policy.c     | 2 +-
>  ip/xfrm_state.c      | 2 +-
>  tc/m_ematch.c        | 2 +-
>  4 files changed, 4 insertions(+), 4 deletions(-)

Here is the summary with links:
  - [iproute2] remove unnecessary cast of RTA_DATA()
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=65af26828fc5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


