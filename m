Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645808;
	b=a5GHFVvtK38SVUVfLvEBYroW6K1N5wZJLda02c7+UiFQPrRFSFEJ52dfP3Jcj/l8n7Oc
	 Ycp//StelzCWnKigiYHoGMA9SzOCATBuVhwe/l5emVRv6SbpSsfe53tlpQvDEJBd9RFIz
	 vipq1gUQT1EEth41cH60hUBC4ZYSkb19rL/sp+WqaXfStGnWeVTnuWQwJuIriCc8gB7zR
	 1NVPxD+mKrEyrqJVozIlc12ADwdeA/J8fEWtikO9zd6j5+rUw/scdZA3Jy74p2FRtDQDP
	 L5Ri/ocalALXvRYGbsOjkyhQL52SBDgf9QcS2Z3MjAUY8plX/Jiddke6mq88xGQgV/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5Eh7SnQoenJAAWRr2upXN/CEPEMHS40Sa0l4ivflz34=;
	b=tiMPfQQbu4FCMJuVaRsOY0IxMd379bBMzaLkozncamtHq2MTNuZpIrG59jaG6QOA8wD/
	 8X8zjK8NIPGtyQEJkg1TDtEwEAqmoHh7KY2tx6Rb7tfUQxGlzQS7f1bhMeWSG6h9otn7d
	 FpuP+o9YaBzTQJNLDIu041wR4BvVt8GlIGyHXrCdFExpAMaMlQDrYUdplNy1gA4jhHM3S
	 k1+CehPqP5Iizt8pEXhwoLLbRAEcq46BhXPjyAiA+iLllq+duM0f8AJ/Jwihyj4G1X8TI
	 wXLIL6gwRahDLW4iLneGAAq38AmR8hzOb5GzNJRuqQOXiLkKDvtdXaT3OzFwOOrnA6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2DZC5ro;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71B2606A31F;
	Wed, 30 Dec 2026 15:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2DZC5ro
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842881F000DB;
	Wed, 30 Dec 2026 15:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645808;
	bh=5Eh7SnQoenJAAWRr2upXN/CEPEMHS40Sa0l4ivflz34=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=o2DZC5roPIUZIyY6n7KSYz+vnV+Y++sluh0CQucafFHshjDsuO8s7hDV91rQ4kQ7r
	 qM5plRqgz9l0GI4FHOSabq42hqfsm07tMtNDk0LDYTbC5td0dLgdloEHwFmNi0DcYg
	 fd5GTJfZqDbKbRw53yKTXem0MGZsmxi4CcY2pg/MNmu12bxU8CGnjZM6hwRij7nbHQ
	 i6fRTjCbEskW/N0nGh6k0Q/mGW+X99cETsQypXRvR4YNspa8aQvMq/xBy5pomZ+Ku3
	 o5fwLDmBUtn8NaOsMEFFcmaZbngL4C2mbC4R8n5O7UfYY8rpFcae3DKHdNBHiJXfec
	 hMsgxMpDx08BA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C48380820F;
	Wed, 30 Dec 2026 15:50:08 +0000 (UTC)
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
Subject: Re: [GIT PULL] wireless-2026-12-30
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179864580703.3559457.3973501437299314629.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 15:50:07 +0000
References: <20261230140638.1000157-3-johannes@sipsolutions.net>
In-Reply-To: <20261230140638.1000157-3-johannes@sipsolutions.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: netdev@vger.kernel.org, linux-wireless@vger.kernel.org

Hello:

This pull request was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 30 Dec 2026 15:06:06 +0100 you wrote:
> Hi,
> 
> Couple of fixes before I go into hiding for a while
> over New Years. Some seem fairly important, but wifi
> is always a local thing, luckily.
> 
> Please pull and let us know if there's any problem.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] wireless-2026-12-30
    https://git.kernel.org/netdev/net/c/82d24687e952

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


