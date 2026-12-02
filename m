Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230206;
	b=zbAkbbB8+7+oKnwI3Z+3UboYMzWaIQoDqc/FNr6G4mwM75+YseQiDGs5GSL3SjosaVoa
	 AWKPgoDBZZD6/CByDAdRmwkwBJKVqFjiKKEwyGoVK6kM0RNTTQDVC/qnm8k2DHyvaQCXa
	 Bq6nmsrWL4tM7ZzZGpJsWNM2kOHjg2VtkEFE/edZHLHlj/mNv+h9YSLV3RXirThT8GfRb
	 XVQHEIp1E4mCXpyZrCegVu15ByeC7vjEetsvOn6ulXR68gKEOjHcKeMKptbra+pS7xUM9
	 /GiBu3JH8EQeWWclmP9vh1lVasvEX40r+ELH4ct//yzALOl9l5TKiwsQ9uJr1VB2F/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3OL+Dd9T78Mo0kylxGWCMFy/PMBw5DTnP3/MdY7d+r0=;
	b=0EBHIwQfW5KDZ6sAHuG4rJgV/qWdeEyR5Pao3iyU4RbKbmAQjRn/shuzkojS+tCrXrQ5
	 gP8QF9UdYTuS4XtHTDRExHpT6a8leuRJPXzjQQIw7GcjDY1fwXe3l5ash9mmQfCjhgiBR
	 DigDE1Vk+FoI5LDzUoO1xS4FONqtFbVOUI3vBF7rvZVr02X0F26sQeiVcAhJfYOLo96ey
	 DgChYUoJ6Uef1FPLFKwv+I0cDRDyHpEnitaGRbvB6bO1gtNvsZZijLgzlU2ORFe0aV507
	 iXH35y1duP2HQCSz79zrMwJ9vM9LLvF17qXDCUwMEXaZXNh4Jk3G41qvTKxS7NGg1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4LidG4l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C4A606A696
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4LidG4l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79FEF1F00A1F;
	Wed,  2 Dec 2026 16:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230206;
	bh=3OL+Dd9T78Mo0kylxGWCMFy/PMBw5DTnP3/MdY7d+r0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=G4LidG4lWyir9CvLzFUs6J6T2D21R8Uys0FBq1RinFVQNFWbeoFoGV0qCq6U3CTnD
	 4EeUFTn0lthqG/Z1U1HnwDJ5IpFCKhfqbNW2Fv8/phD4avtC3YdprpwPwwGmv8c1hE
	 FEeKdGirAxG/tgedjSETRa3W3NSneHy+EwUYZxLRQrdJroovt4LOpc+2/h+MtKte5D
	 icU/95YhJS3HWlUFddrHBOb0DOEqYy7O9T/WznOOvm2CLD40dD3w4+hOpKpxrI/PTs
	 DPIXAM3PBgC/vydThPNHuIZsTuH5wwEJ+JZPUKs6eduHjNth6ePZ4fFWmjrj43+rqH
	 Abw/PdbIhQw6A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 717173808236;
	Wed,  2 Dec 2026 16:50:06 +0000 (UTC)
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
Subject: Re: [PATCH iproute2-next v2] ss: show the process column for -T, -Z,
 and -z
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179623020500.2057211.12191793501064290043.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 16:50:05 +0000
References: <20261130192107.609216-1-stephen@networkplumber.org>
In-Reply-To: <20261130192107.609216-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, frank@dressler.pro

Hello:

This patch was applied to iproute2/iproute2-next.git (main)
by David Ahern <dsahern@kernel.org>:

On Mon, 30 Nov 2026 11:20:49 -0800 you wrote:
> From: Frank Dressler <frank@dressler.pro>
> 
> The process column was disabled unless -p was passed. However,
> ss with -T, -Z, and -z still collects the information, and the
> man page requires them to show it without -p.
> 
> Fixes: 84c45b8acb30 ("Reapply "ss: prevent "Process" column from being printed unless requested"")
> 
> [...]

Here is the summary with links:
  - [iproute2-next,v2] ss: show the process column for -T, -Z, and -z
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=06b62d179bbb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


