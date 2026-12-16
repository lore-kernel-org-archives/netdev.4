Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393625;
	b=M7HMG3UrTmMv7SjEUGRzUh+df9o9V0WiTdsNUTsigiT7MqLx3/0Bs1dRGKKcoktg13kv
	 4dSDzne1kbYYnLsyxzewne/6nI1a5kpgy3z7JDPj3ah8luV8bD8a+2m3lZqQBlQ9CQIKr
	 tzC+V45+DdnMEgHnN74eybHcOEwjOIaSKEpacIi7ueKb7ICqbK3f0W5DsJQsTJIY0etmG
	 W+HZ+/23jfUnU+62kerPtY+h6YfIDcnADyN+dGJm138S3PEpXsTYOXaPuXiEmIBN3D6Dr
	 QbuxrMwMmenJKuGQLq05xd17XWHv8XA5YEHyLdkjewHdzMlbBauN8ISWuA3RUia3aMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393625;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+FU5rGfsQTyXRzgGVxcffGYtpM8JS41mZo+MwguGW1Y=;
	b=DsLq67RvI8OwJJqdNqEKP4tEu0ivGDBspOO01rM70PO4tczw8vKm/G8IT6TNlqrNwL5Q
	 gTINHKEc30NfKq3BMQjqC3Iumerg3bj1STQmohM+kdHppGZjrBBmefYapOSQ9fd6SBIT+
	 kBbX9Gdc/6HKfJhqTvxei9WV55bf2XvgxnDINsANbB/K8LaK8KMDiXcdpb3MkJgB6Dzx1
	 OkpmXd1927H5L0BgbLfk3LSZi10WNBgEK9wh/8S+B06/jTe5aJk8i/kiTeXUGl9l6qXx/
	 y9odXS3CItPzoPGhquazU8xEk6nrY9aOk4/9Yv+axfTTGTN5p9njjNkTg+wVlY0J9sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzrV3ZdJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C196E606A68A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzrV3ZdJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61FD31F01568;
	Wed, 16 Dec 2026 04:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393625;
	bh=+FU5rGfsQTyXRzgGVxcffGYtpM8JS41mZo+MwguGW1Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dzrV3ZdJ0ooWTBGBdrgYGPXY71oWXRusBOwUuGAmbySyc254IHWSB9oyqhO7IiCz2
	 cgatmDpAPfp6FXgFGT45estMDhQ1T7gFRwaasVVvyaVjs1fLaZlQUg4UeZlo4roPIV
	 HaZxZWRWIXWeyqnn4faC9hNkkFGdr+4kCgB9JRudpnxL92oijvswJBLboKGnWNExV+
	 PWqUcOZ1XcCXuXCFS0F+Da2fGumEreQytsXClhK4wDoP5ETXbax4Bakpco6qS7ypHD
	 divnXY9v315vudSPRknrnOW6KgwExo27IS4yvZWpdosU4Yq1wWFMu792/chmIt/dYY
	 LAKBIF6WPwIzg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AC8392ED48;
	Wed, 16 Dec 2026 04:00:25 +0000 (UTC)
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
Subject: Re: [PATCH net] net: mctp: handle TAG2 ioctls in compat mode
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739362389.846116.11491180620579586971.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 04:00:23 +0000
References: <20261209072519.75748-1-hyunjun@mangoboost.io>
In-Reply-To: <20261209072519.75748-1-hyunjun@mangoboost.io>
To: Hyunjun Kim <hyunjun@mangoboost.io>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au,
 netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 07:25:16 +0000 you wrote:
> The native ioctl handler supports the TAG2 allocation and release
> commands, but the compat handler only forwards the original commands.
> This leaves 32-bit applications unable to use TAG2 ioctls on a 64-bit
> kernel.
> 
> Forward both TAG2 commands through the existing compat pointer
> conversion and ioctl handler.
> 
> [...]

Here is the summary with links:
  - [net] net: mctp: handle TAG2 ioctls in compat mode
    https://git.kernel.org/netdev/net-next/c/17751e92d583

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


