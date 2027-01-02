Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911151;
	b=fxFD2bBQDEvmllgjA2DJDyTrbRvDUW+Kc6oAv3S/qBiV7qmMQAfUmxG22Ebr4/6+CzYO
	 oJJDhkcg+a2gAZrTGM4D4n+TmwyVrfN6CaDCfhQy6/Tmrfa9Gl8f+bXYhCXrCo//A3Tr3
	 Fl9CQ7yC4qpkQ/V/bZBeaPTZBu5EHVkYAkx0rJEBrQqQI2tjHjo9z1xdhXi06pelGbgRM
	 3badB1OSHWjfoQ0TPNT7BRBrUC+oEeNWA7qvfV4BXE/oj9hkW86Rrz7uaO+PX8rU3BMlh
	 TyEg9yUqwkvTW1lmBm0KZzlrZYBJxtRRDNxJVBSKwB815ECF8WYyfEeAzZ/4BxTp44A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911151;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2gSWra1wtGuXMXHt4t6/Vegdci01MbXG3S+9yJkcNFY=;
	b=dycnqDyc8D3wkyX0DVJtILVP9F9uhvMnhMjRhRDrfAU5/XoAhuND85ilEsVyVFv3SIny
	 r9Khkewqjq/rsai98WUw7kp8EgrJNz2QklAL/kUGGlf5Sd0rncZ9XJRT/o/vs4VwS2x5D
	 nFjr0gWZPSnpCpIcZrkHA2naNJeSLWdyJ8IdbJ2H08lytpcUk+KMQojSq2OAOid0S+wQz
	 Mih+xHol7H65ZjyXitsiGNxurjqCbVHnx1FyE2fAIePMi0261ydmXhpGH/3kXWE/vd2v7
	 evUpXM8FEXduIAD9R22P9zt13+6MlUk4RjJFWTVy0FLg9pwP72WFykGEcag41P4Z7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hj23YKRe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8CA606A68B
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 17:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hj23YKRe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC5ED1F000CA;
	Sat,  2 Jan 2027 17:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798911151;
	bh=2gSWra1wtGuXMXHt4t6/Vegdci01MbXG3S+9yJkcNFY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hj23YKRe11vXSn3l3AFpfavyV2s7Ok0bSgb+2ZQ/6X6o7K2rPhYwJ+/JSmsvFObL+
	 DN6Bf5H1zowFoshg0S6NmZ21jXvmHlFPXX8A/G0Ww/2peuROD9seaCta2umStxK4pk
	 1tP5iQdsQEign89j4rNSDmcYQIaoeevYaQkMzv2i1HXypWVJEsrH39sH34pw21V6eJ
	 XyovcEboXJxWtzSYifIrjVY0nHVzmBv72J142PgAsyadzdqV7EHSEL+0LPw2wWK9Yi
	 kPczSKgV83oDKxu1Emzr1UUo4XCqS9hs9CCJ3s186V/PgJwEwBrebCk/V2DUf+v5Yv
	 dMAg4k+eM0Wcg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6CF5391AFC3;
	Sat,  2 Jan 2027 17:32:31 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] devlink: return error from sb port pool show
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179891115028.821009.17608083380738856490.git-patchwork-notify@kernel.org>
Date: Sat, 02 Jan 2027 17:32:30 +0000
References: <1798439242-3649670-1-git-send-email-moshe@nvidia.com>
In-Reply-To: <1798439242-3649670-1-git-send-email-moshe@nvidia.com>
To: Moshe Shemesh <moshe@nvidia.com>
Cc: netdev@vger.kernel.org, stephen@networkplumber.org, dsahern@gmail.com,
 jiri@nvidia.com, markzhang@nvidia.com

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Mon, 28 Dec 2026 08:27:22 +0200 you wrote:
> From: Mark Zhang <markzhang@nvidia.com>
> 
> cmd_sb_port_pool_show() saves the result of mnlu_gen_socket_sndrcv()
> in err but then returns 0, so a failing kernel request is reported
> on stderr but the command still exits with status 0:
> 
>   $ devlink sb port pool show pci/0000:06:00.0/0 sb 0 pool 0
>   kernel answers: No such device
>   $ echo $?
>   0
> 
> [...]

Here is the summary with links:
  - [iproute2] devlink: return error from sb port pool show
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=1b1fab6f45d4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


