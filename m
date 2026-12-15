Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354010;
	b=V6U52KnAXufy8fl5ByOoYc4z8xE/AqThIylwOLmPaBtldcHRlnQPWqRdq5cst7Vc1sMa
	 X07qixKy7QtgUu0JTZp8KuxUbNME802fardkhBeHGQQCjmeYxgIP7yrsOxOT1OT8ajPP5
	 eZ4KV4/aEyNu31T15dUGh9XCQwGmxHUTkDEcsTz4ugcNivVbqEHahJ0YPhjfGDUkNx4nA
	 AGD+t7f5GfOo4WogGlVFEsWGof5zegKHkHlh5zEJEuhtwQstUFgsLD2h38MjT+1fTVFhY
	 YakBzsG5Wm1NE4nHhuo9YV/NCdqdIwMk8scMewEqQsOzaU22SkOnh1IVQeOCqT/670w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AjOO/alRmxkmMaJ9Zslm12VYPe5imL4lv1n7lhnk+pY=;
	b=d0K6OiSnTulbjZVSkImu2xEASpWzmIqUo0U05Xf87+owWn/4vN28jH/td3uYl6qgqvvP
	 DbLwrYTQnkxO4tgn+2hwpRoF3UrN7XCMZcCIahj/iQjBxn1647BdgqWbOXgRhrC1Cl/bM
	 OZZhtSJEUvGmX+/+QLa7HWGF1E0droelnzrRaOHHs+Ya+533mQKzO5hD/EzniZqw/G7Tj
	 h4nKABlEh2Bkv8qzzFQMDeHKB44tKQt4oFJHYrSY4RdxzoChNQ5QGBQjiMi63wW9aJBCp
	 7h1OXRGzMYoqPjdtSTu81ofq89DXAs1XEn7htZZ9R4XY9i4gTUPSBJoww379GZI3RRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aP5OM9it;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188FF606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aP5OM9it
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A41BF1F01564;
	Tue, 15 Dec 2026 17:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354009;
	bh=AjOO/alRmxkmMaJ9Zslm12VYPe5imL4lv1n7lhnk+pY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aP5OM9it9rxHbyvHck0akT/d2C8N33gUkyaU2v3qkx9lkBKF3GrKyrNCHEJ/BVV7Z
	 SbMSVlzmQ5wl3FjDCKVgsCc6jm8Lg0J89JQfTYhSdrd4j+IReVc18Zapm2vz1nkcu6
	 YnSyW6mNc84ADyTajG6MtCg7JnwnxMPagJ4Q5BUsy/YGFHz6aoCMG27WfJxNiby6Mp
	 Ajkf1NZ/qFKFVZtIDVm7+I5s1H+qABncOehgoV9+3VbZR+QU7aGdIEHbyqcp4nadBW
	 G3z4fWTKn+iQngvYXGReemuUlvO7pbnNVtovGGc+Bx2o9nBKZ1y0NnnHyOWdzpcNl/
	 TYQ+QORi76O7A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BD8392ED01;
	Tue, 15 Dec 2026 17:00:09 +0000 (UTC)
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
Subject: Re: [PATCH iproute2 1/3] devlink: fix double free in dev flash status
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179735400824.545658.17107159896937238856.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:08 +0000
References: <20261213184017.1027303-1-stephen@networkplumber.org>
In-Reply-To: <20261213184017.1027303-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, jiri@resnulli.us,
 parav@nvidia.com

Hello:

This series was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Sun, 13 Dec 2026 10:40:15 -0800 you wrote:
> The FLASH_UPDATE_END handler frees last_msg and last_component but
> leaves both pointers set. received_end only ends the outer loop, it
> does not gate the callback, so a FLASH_UPDATE_STATUS arriving after
> END reads the freed strings in nullstrcmp() and frees them again.
> 
> Clear the pointers after freeing.
> 
> [...]

Here is the summary with links:
  - [iproute2,1/3] devlink: fix double free in dev flash status
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=4647d2e664a9
  - [iproute2,2/3] devlink: bound the traffic class index from a rate reply
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=2c018888c79d
  - [iproute2,3/3] devlink: vdpa: do not report a failed socket open as success
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=374ca5c58c69

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


