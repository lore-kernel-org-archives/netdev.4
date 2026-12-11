Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007806;
	b=sQsAh+SqIGblaHZjqCu07a2GR+N+p3UEJMfF+ieIW8frAxi4asB5329LuyZjTlhWTNUb
	 bn87hDst9Ea7xineAm6/DxY/LWN2aXzM9zrI9QP/qQWrrAdTnsyjWvl7q7l/2qFFoe5xV
	 6AWNclqA2DQlVWp/SPF2V+tE2hVWGUt9N0ksq90xKwkhlCns4vlNRXqvnPep9pewXNZ4l
	 mYqtzDd4Ws+zLms/KSJA/ouEuWDB3/FG0Rz/V/aicI6olIuZD5NwmQZlP8Fjea9r9O0j6
	 LacR7klNZ4ez/2xeXsYsHSeC4N1aGgTR7gFGe+PA2c9Yf/Mqu7/9JTji6WD2bJGlWyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cn6jnCaItA1GhYi3KwPKlqx4MMIHmfSfT6Z7bxXNbGw=;
	b=gDO+LJYShMvUfn/Dtn2SeoAPUFILzn8b8dZUFSS5/Tf84y1Fi4ejNX6AIeiKaZSIrK08
	 MXhbLs4ALQvs2BRTbIqXfV8vG2qEUZemsmGb5T5fQIKuJGNCtYrcl3Yjhosn70EEzirVT
	 7CUUeqgZwiaW95CvohlTZpbCSurW31CfCL7Cuc+SB7ODc5wuZUYaQMDkYM5uYrfzKw7Ec
	 riGp1ZNtVnnR5lIZ4EaAIMrSTHrxOw7K3noMiAd0kPopPiJKxGdXyzYNnMz2llmQ3Fl+j
	 AUAOKYbqkWAohvH6S+52+AN75GwNKaG6d5yIt35x2IOkCAQwwXni3+xZUn84CNwE0FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dx+FRIgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FAB606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dx+FRIgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E55121F01562;
	Fri, 11 Dec 2026 16:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007806;
	bh=cn6jnCaItA1GhYi3KwPKlqx4MMIHmfSfT6Z7bxXNbGw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Dx+FRIgm4KYM2kr3CMW+p8R7WYSzFww6F8v8dkC+1VdjLxMVRhdS9uDddIh+KNHZf
	 FXzqxnpJPZ9QBWuAH+TpkrLlnHDl0CHXZCDF1dsyzXvL555XvPyrMVhtBywJTxhAOO
	 o8JlfEkAKUfAtlYZkR27slrR3tzm+jHUPiIPp5F8+EmYCbJx0CJeS7r3xGE4DHeA7C
	 toh9MiyoWHJ4cn9HcJcNaac/v4jsRYVRrlnqLgW0VGiXNKpBH0HWQ1jpguRxKI6zvr
	 e1I3xO0XSFIOfRjjRztIgKOy/zGJyRnER7j4Jaf/omCgx+qlxYGV0exy9JwQ4JEhZ8
	 kwzY9H1/XKImw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C98391B056;
	Fri, 11 Dec 2026 16:50:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next] tools: ynl-gen: share the policy of ops that
 take
 the same attributes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700780441.806382.9526611772707777334.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:50:04 +0000
References: <20261206230505.628389-1-julius@bairaktaris.de>
In-Reply-To: <20261206230505.628389-1-julius@bairaktaris.de>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 donald.hunter@gmail.com, jiri@resnulli.us, daniel.zahka@gmail.com,
 riana.tauro@intel.com, rodrigo.vivi@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, willemb@google.com,
 dri-devel@lists.freedesktop.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon,  7 Dec 2026 00:05:05 +0100 you wrote:
> With split policies every op gets a policy array of its own, sized up to
> the highest attribute the op takes. Every devlink op accepts
> DEVLINK_ATTR_INDEX, the third to last attribute of the set, so each of
> the 71 devlink op policies is an array of at least 185 entries, and
> net/devlink/netlink_gen.o carries 220 kB of read-only data, most of it
> zeros.
> 
> [...]

Here is the summary with links:
  - [net-next] tools: ynl-gen: share the policy of ops that take the same attributes
    https://git.kernel.org/netdev/net/c/936040a7930a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


