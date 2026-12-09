Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806810;
	b=jfnxQX/CwUMGll3TEXVQgjfd068Cmv759SnR5BV06fRQJ0fJJm98MejXcUwkRog90HAE
	 AdY6b7JIzbTBLIq02J7tsf49lqnTOXVkhdaxunPGhUvzmeDKE+MSYHr+HPMvvZcBxgvbw
	 JxoWq2MO4Hj5ptJx0B7ITaMFG+iIt4YUFar7IB91oBcFeHb/xz6JHrUdeSLLB0aduxdRI
	 UgiUaPJ9hzJkl16zkLBIPx26BuVKQtQiaBkAEGQPv9ah4OkhpnMtOSu8vf/moB8LDYayK
	 TYKFKM7XywH2XSlg5e5OWc0NDRLWlQTqeXe4HU3y21L3TIvxLs4TDFa6fFsCJ2Yw7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XwfXdB/rAVY3jJCTD7B378OEY1nl9w0bx8tNrGCcuc4=;
	b=uJK8vVtPBpf7kp9oJgh4bkqlSc8L0Iyfiy4UvmD6T0N6UGs9775FIu/RNLFhy7riUdol
	 GfOHaMqzpBX9NKoLxeJjNW5aQS6ihTI+i1Dc3grtppAr32Fw4zKUe5X81RHhcICGdz3sG
	 FPQTVCxzzwxdzUGTqgDiPPHO2Xjjyudt4sp6XK6nh/p/sXP5fhrVVlE36XpP+wKMtfsb1
	 Wa3zhi1BUyO332nT7l12HaVfSDRm1JE3lTanLraXJHYy6m7bz/cdRAlEBHVAVGruna7n8
	 u+L5m3qN6tBMuBhZwMeKNTvWqB3SZik6soRiI0cAI4eYHmMtTXPrqGmkSb2HMdcd5Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQPAEZMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCFE606A33A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQPAEZMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2709D1F00A18;
	Wed,  9 Dec 2026 09:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806810;
	bh=XwfXdB/rAVY3jJCTD7B378OEY1nl9w0bx8tNrGCcuc4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QQPAEZMIpo5ebS3cwIPxxs4DE5sFn/QDVllNZTdRMgtEE1henE51squ0cWXqYKVhp
	 7o9tAvouCZqDOrAWe3K8NX87HfERtR/8zi7VuZt1kVM1xjEnHlbjf/z7zIATw2eKlP
	 5lYkS+VFCZxwa0K6XvMcaP33oJkt7Yn7KqP/IjVyLvIIHhJUiGzwy2FUd3Kq0M355/
	 0xTIMOejzj8xo6E1EKnPvCzvJuCcqd3kTRMGPTBJ/6M1znpFLajFbUF2ZAATdTbydE
	 DBZpGhPUDcSTafH49nbVaaRT4raNZYuSVb2L7hDvrLJj5GtFuJrCCul+8vyTx8yppO
	 JXw/iy1jjpDeg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C8D83808236;
	Wed,  9 Dec 2026 09:00:10 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179680680864.1730333.9117882736445152358.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 09:00:08 +0000
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 donald.hunter@gmail.com, jiri@resnulli.us, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, horms@kernel.org, andrew+netdev@lunn.ch, poros@redhat.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 13:48:00 +0100 you wrote:
> These are fixes for problems that are already there upstream, found
> while working on the XLVF series for ice and iavf (more than 16 queue
> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
> for net first.
> 
> Patch 1 fixes the queue count passed to the FW when ice moves VF queues
> between ports of a bond: only the queues with a valid TEID are filled
> in, but the command got the number of all of them. Reported by Sashiko
> on XLVF v7.
> 
> [...]

Here is the summary with links:
  - [net,1/3] ice: move only the valid VF queues on LAG reclaim and reset rebuild
    https://git.kernel.org/netdev/net-next/c/af03803be2c2
  - [net,2/3] ice: lock VF config while changing its MSI-X vector count
    (no matching commit)
  - [net,3/3] devlink: make room for many nested instances in a dev message
    https://git.kernel.org/netdev/net-next/c/ea4eddff6490

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


