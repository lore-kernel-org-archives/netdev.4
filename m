Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672644;
	b=IaHbDCqwX6dFwqxkm+jmVam3x4M5VLfppc9fRN5hMIQQLwUJurOfC7ZFsKj4ZdfownMX
	 o4Yjt1h7BJZ0VD8qJ4MCGMDuOhc1KzXoSp1y7fMgE1jiY0EDrWQyIlOxXYMyBbtP1RAUo
	 CW9sGSzfRnSeh/ry/015f6SY90tk8OojetuWTznkggHiSFgmTemP8yqfZouBIRLR5vjQ0
	 XTrFokJk+3/XQDfJ8BJIfMTsfUhhdKpCtEylgBTdtwSK/Bk9pk9LqCjIT8+QTNTqHPLF5
	 J9zideXblz7PAugLR9MqYe1P81LOT7S2HwS63oayC6gQJMkwF19/BBjBIctKv4w6o/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672644;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WAt3loisQYHxKwbze8+NtCzOPNfh3ODaCWvD7ebgaR0=;
	b=0tYFv8lhrc/IohTbhuz6AUZTtt8IKP6DsVnWLoeSesOP6HnViaU6sFLItw4N1OTBj/OF
	 GynP8YRxYUQH/HxbueFk7VbbW679v8YjH9mU5tSsLNL1eUyXlHN/a85RLNJXxfRoM8yq2
	 D+OQArzM4eMx//PgsEvfyXcQ4/1pLELiIUd8wEWLQnDcB85y5iCEUrJCIAcCAWwbyUKsb
	 UPi7W9yPTJRXcFrm/FR8G0qjgl7kgV6M6526FO2kLLQbJpt4RcWh2sEwsglhZdebO3rMM
	 ogT+9vRFCiwGq2o0URZK/0ZBr/eq3VWTgXh8EdR8+bIimCvu0+ixJ/3hOjgGEE43ghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a51cMg/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215BB606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a51cMg/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A041F000D9;
	Sat, 19 Dec 2026 09:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797672643;
	bh=WAt3loisQYHxKwbze8+NtCzOPNfh3ODaCWvD7ebgaR0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=a51cMg/guPwseyB3MGC+dkK/wgh0Mqo70/MFBxjvm0QxY8tFUJCQcLwrZYofH55vk
	 vp+USVr64LmiMxSJzBWh+LBpmsXz2mj8Uxq0top946oQztLT/EP8kmL68EHt8xboLa
	 lFAKMjzg4eMeT6BYq9hLO8df0Uhxo0tHyj+0HqHtl1XP4wM1BCHRMDZ5k0Fn/JwsCk
	 sysoHKW/u5trdENHP2b5AxyXMaaHfDp7ugHbc7GMHBJ5GKftr1rGb9wOZj2icvJ9j9
	 yjRho7k2qn3DM9j5iaIABqIL4+8IlvwYlrH3z/R8GR2Hm9QoFs7CpHkJIL49nwD8F0
	 GqYDiaUq7SXPA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBB03930220;
	Sat, 19 Dec 2026 09:30:43 +0000 (UTC)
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
Subject: Re: [PATCH net] ice: Reject short IEEE App TLV before the length
 subtraction
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179767264237.2234004.7797922967487465849.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 09:30:42 +0000
References: <20261212042640.1706-1-lirongqing@baidu.com>
In-Reply-To: <20261212042640.1706-1-lirongqing@baidu.com>
To: lirongqing <lirongqing@baidu.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, anirudh.venkataramanan@intel.com,
 bruce.w.allan@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat, 12 Dec 2026 12:26:40 +0800 you wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> ice_parse_ieee_app_tlv() subtracts the OUI subtype and reserved byte
> from the u16 TLV length without checking it first. A malformed APP TLV
> shorter than 5 bytes underflows len to almost 65535, and the parse loop
> then reads buf[offset + 2] far beyond the LLDP MIB buffer.
> 
> [...]

Here is the summary with links:
  - [net] ice: Reject short IEEE App TLV before the length subtraction
    https://git.kernel.org/netdev/net/c/babf236cec5a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


