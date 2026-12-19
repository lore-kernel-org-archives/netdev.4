Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697826;
	b=ubZL4GM4/xy7QYktf4nP/o7p1cS3sQ3imhBS1JZWZUvcJiQ85Gwd1QBKuHdvDNOcUhov
	 ZuS05+qguw1SEGDT4f5k/hDd7B/809pFpWt0V1EYdeZCQqILgM4OhIipEaYqhD79ReQ1P
	 WmCwi9GUS+CEzBFRg35XUN3S0Jk4CypzJj8uY3SZl85WpupvhN/VQIkWrJ3W8mjl8eDob
	 cZ0WLJzeP9DdVhnpnCS3bvz9rooBovL2zyAolQdWCv0RW71k8RiXq/+Tv+YdwADS0OXTS
	 4FkJyWHO6QrAaiCbfqYUg25meenI6smtDAa9VWYkZcow93WqVlhXxmUb5MXot4udmgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697826;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0IyXiPegJnvb+0dQaM9iZpbbx7+up8W7RevZwFTDDHI=;
	b=InsNyLMRYv296jS7H4MZ3Q/R8scCtbF6V8ngWqBCs3XDzDVM0gin+9ONuK6aNlwPg217
	 TPKl2/9tTrSXlq20bENypxiZ47UtqQ8ADpbCyox+c5NztRRKV/PEsYxz7neIxDiP7hixS
	 +y5ZkYr681L0pUv3BYqFUzW7MUPIAbC+86e78BwOIzihJ4BHpc+JdezpdYF5kjdg1xaMB
	 xKIP9w/xXWQGGfOwF6omUqJeQ0EYxQ+PbRNbF8eqCqjLgfnmt1dI2rwYUE3SF9QHzhNqO
	 ozEaQDsm+4KNkdS3mZmGUeo+2U8Uk1abISB30Pgy5NRpHC77foonXSYeLzcTkh0HdLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaOYPTug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D836606A338
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaOYPTug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25741F000D9;
	Sat, 19 Dec 2026 16:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697826;
	bh=0IyXiPegJnvb+0dQaM9iZpbbx7+up8W7RevZwFTDDHI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DaOYPTugzGa81c0eGdxYWiiheETGp0JVqWt/CAAF/No8nqYYi6ZCd1OuKz21RZx11
	 LNKymuknNBu8zmed+wikjZs2m0X+gUf7U/yBA557atlEEEPUVD594YLchoQE+I/EZf
	 BsiB47W6aE5KLe8C8MltJ7G2JdpMv/HTep0niGZcBHx6wl9wGrxlvbYBnMPYt24nAs
	 +mhUX/ASoAMUVicvUY7bkoUujjQMlUMN7/L+GwxVfjq7Jga0h57995taR6vl+Rrko2
	 r+t84CDC4DT/lBc5aeYD3XlfLW0sbkKipxOfYchDjgjbuTPVYkLqAQ2tRMhiWpi/wg
	 9svn/idnhSrbg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D0339D0C2D;
	Sat, 19 Dec 2026 16:30:25 +0000 (UTC)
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
Subject: Re: [PATCH net-next v8 00/15] devlink, mlx5, iavf, ice: XLVF for iavf
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769782448.2387553.5974474216251924048.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:30:24 +0000
References: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
In-Reply-To: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com, mschmidt@redhat.com, edumazet@kernel.org,
 horms@kernel.org, davem@davemloft.net, jiri@resnulli.us, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, andrew+netdev@lunn.ch,
 jacob.e.keller@intel.com, jedrzej.jagielski@intel.com, anzaki@gmail.com,
 brett.creeley@amd.com, poros@redhat.com, donald.hunter@gmail.com,
 cratiu@nvidia.com

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 11 Dec 2026 22:46:08 +0100 you wrote:
> Also available here:
> https://github.com/pkitszel/linux/tree/xlvf-v8
> (no mlx changes, just kept series name)
> 
> The purpose of this series is to allow iavf to use more than 16 queue
> pairs, in two modes: up to 64 and up to 256 queue pairs.
> 
> [...]

Here is the summary with links:
  - [net-next,v8,01/15] iavf: keep RSS config across resets
    https://git.kernel.org/netdev/net-next/c/51518d51430a
  - [net-next,v8,02/15] ice: prepare RSS LUT config for runtime LUT changes
    https://git.kernel.org/netdev/net-next/c/23357b000e28
  - [net-next,v8,03/15] ice: add VF queue ena/dis helper functions
    (no matching commit)
  - [net-next,v8,04/15] ice: add Global RSS LUT alloc and free, set LUT type in VSI ctx
    (no matching commit)
  - [net-next,v8,05/15] ice: rename ICE_MAX_RSS_QS_PER_VF to ICE_MAX_QS_PER_VF_VCV1
    (no matching commit)
  - [net-next,v8,06/15] ice: bump to 256qs for VF
    (no matching commit)
  - [net-next,v8,07/15] iavf: extend iavf_configure_queues() to support more queues
    (no matching commit)
  - [net-next,v8,08/15] iavf: temporary rename of IAVF_MAX_REQ_QUEUES to IAVF_MAX_REQ_QUEUES_VCV1
    (no matching commit)
  - [net-next,v8,09/15] iavf: increase max number of queues to 256
    (no matching commit)
  - [net-next,v8,10/15] iavf: use new opcodes to request more than 16 queues
    (no matching commit)
  - [net-next,v8,11/15] ice: introduce handling of virtchnl LARGE VF opcodes
    (no matching commit)
  - [net-next,v8,12/15] devlink: add cmode to resources
    (no matching commit)
  - [net-next,v8,13/15] ice: represent RSS LUTs as devlink resources
    (no matching commit)
  - [net-next,v8,14/15] devlink: add devlink_alloc_drv()
    (no matching commit)
  - [net-next,v8,15/15] ice: support up to 256 VF queues
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


