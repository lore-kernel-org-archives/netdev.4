Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442805;
	b=RfXP2oKfpgPJql57regbZy5seZhGkzOXbXDJBaz6eGpWOD30+DjBmujcvCdQ+MdfsGp3
	 hM/fhQh4N0EixvTR7b8U7j8nNxkCnJwtsN1wpgUwyNw40GTkKUMVe8sUQqVx0u40kep4V
	 i5MRleIwS1p5t4WmRNa6KulAxxpSqwzA+w1VFfS4cni+J2wH+RLGpqwxMZ0UNPUTH8Y5K
	 FjkrRaqv1nRwKHvVlbVL3Xrup/pVf00c8PCVzRFBcIIY0CLvCfHnVbYA6M8TuiQMRNcd5
	 NmEsgiT2VJpZ5fL6Lcc45pzXoIkh68+NPiNOITGbf8O+RVfa2CTWgKWPVIPTfPaMJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442805;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1lKjGuOGkIG/j2INB3GWViC7Sjpi0egvh+j691lYr44=;
	b=h5W8RsddnTwFcJ8A1EWU/6RPAPvDy2/O4vCf//jWx5umPfAU6xL2wOxtlxfuoj1UOtNu
	 3zzS93/smEZ8JzHuAsW3JcLxZsd4cG/J7wskp1cqXyhebRx8WMkXYGPTxB6t4hRPCwrBK
	 dtu6vC+rKVJ0u3JfPBrfKea7JEiWKXssBuHL1euvTl/zRAnEAWEegV2+0oq/l4e4CEC2n
	 ypFl2rcdYEDmQAMLujTxjoMooIUg+FEB1B1x1/mEsrKTuzsyE+97R5Ot3dCvlovSA78Go
	 j3J9tElzMFD/lhFy4IumhvEK9wd2AR/6NIisemRotvlPscltPzGAVnCf5y5OmoW0Zqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmohJdey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F7A606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmohJdey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FCA51F00936;
	Wed, 16 Dec 2026 17:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442805;
	bh=1lKjGuOGkIG/j2INB3GWViC7Sjpi0egvh+j691lYr44=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GmohJdeyO4sL2CVsUE0jj7LMZz6rzJWEkcckHhPkppgg4uoLtck0CmusklKy30Q2s
	 ce/wkywbDt6f0PafBX0kFQwmixCpFAHEKexQW6FwAtcg9U5sPAEqDtGgmp5bNWs/bi
	 JA5Toy3UhRFwCIbml92vyTNv3fvlAfTbuKD+eOc+Xxd6WagaI6x6DkDN4T/C22sCS8
	 qZCAAiwmRzdxe2C/zokoqzXuoccLcC+aFd/1a9EOhfmM8OMqUAUskX15Py69UrD1Fr
	 1n1vPictLFsrlZY2pdyApaAHYRm8n9gpLXIbXKMd+XkdWZDl/KpySp1w5C0puULt3J
	 oeBPIw8nKdfyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A503808236;
	Wed, 16 Dec 2026 17:40:05 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] ip xfrm: do not send uninitialized stack in
 deleteall
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179744280436.1815019.76106528781543011.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 17:40:04 +0000
References: <20261213174448.577546-1-stephen@networkplumber.org>
In-Reply-To: <20261213174448.577546-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Sun, 13 Dec 2026 09:44:29 -0800 you wrote:
> Both deleteall callbacks build each delete request in an uninitialized
> stack buffer and assign the fields one at a time. nlmsg_pid and the
> tail padding of xfrm_usersa_id and xfrm_userpolicy_id are never
> written, so those bytes go on the wire. The kernel ignores them, but
> an nlmon device in the namespace sees them.
> 
> Zero the header and id before filling them in. The padding zeroing in
> addattr_l() does not cover this: both attributes here are already
> RTA aligned, so it has nothing to clear.
> 
> [...]

Here is the summary with links:
  - [iproute2] ip xfrm: do not send uninitialized stack in deleteall
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=fee3e27e6a9c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


