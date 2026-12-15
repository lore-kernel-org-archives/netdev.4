Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354011;
	b=dcjkw3ZbDSVUsXShJfS/K6+Za/JmSinBL9fqQ1UHqPDeIh/Wgr1pOmzOvZ2s1MH2ep9H
	 c4rc83opM6dGFRaWEsXVjKzCjSQfAJK4+YJa8AQQRNhsOcrb3VZNOqmB2vQXfCGEDZ3b+
	 IqFGDAnscoghSkprQISieGXlZWND4ThmbHw7pr5gRJN80IaFvzqtjivU7zGPi81CdbsXx
	 mbJ5ECxaPIDTPAsV02BE4CI22qC75QPK73xPax5vZoxmGrt9EnV9Aif7ctqX5hsjx4iKD
	 EjpkdJsdLNDIJtgUm1g5rrhGLUcRzckQ7Q1LYQNsOURGGLVC85gtjKPmsh6F7YZvH0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=87YS8ux8xvBXMPFoRqY4CWHkvEd1pjw63SWGG6432Lo=;
	b=oNlD9zQpvd5DcNDEw5WML/r5REMsu7vVDNcpbh/PxTBKINV3mkIAQ9BwdgJrPz4PIPK5
	 6e5H3YU8jFn61OrtKss1JkzylT2/r4qZkPVkju15AV1f9jaYLqwpwpWnhe5VOaKaOYtfY
	 yXAiC3PKA9g8HdDe9ubjEB+OtJRDoiXyLQKDVy4JG+DmjxzualF0VzJ8ZlWuTbc8LmpO2
	 yfCgGY2O5EukW1Y5Ul2SG2qmynWqrqKyw9os8WX3JTwPa3YeBo9w2uc9U6q9/FW3yyk1v
	 J4pNJPPncIracB2Fn8D5SVbrRsqSmJ73sWN/RKENvgXhmwghLJSp3QmjkUJvtNgCEtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtzTTJTZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499F9606A32D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtzTTJTZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252331F00936;
	Tue, 15 Dec 2026 17:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354011;
	bh=87YS8ux8xvBXMPFoRqY4CWHkvEd1pjw63SWGG6432Lo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BtzTTJTZmZf14FiAGpwjT+Jg6GAdoshkrboR/j4Ja+rNyZMtnh4r7Jv8e8g1J2cuX
	 Zs9KjoaLO2XKbOy2Pzgl4Tu0iHKPVjxM/J2Qxf+EiW+5MElyWgS0ZIuSs6uNv8WTSc
	 YPilo/G6lvlz2Y8FiMfV74fPfnvtOVZIQPOf/2wNhYdpqEi9678wCIH2izoUNXozk8
	 j8O8L+cyQx8ULFTpRGhLD7OUPVkyMcD1mU/g6drH3tV2HBO9HXXorquyFG92tqBlDU
	 oRspd8zW3VbUwSDiBCLvSJtYbj3XWxr8ktrqfYNU4QIBo4RAxRGH2Zj+MtUctxNh8V
	 cP4X241r5aoCQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9D9392ED01;
	Tue, 15 Dec 2026 17:00:11 +0000 (UTC)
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
Subject: Re: [PATCH iproute2-next 00/15] ip: small fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179735400964.545658.1887144287968989973.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:09 +0000
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, stephen@networkplumber.org

Hello:

This series was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Sun, 13 Dec 2026 15:05:14 -0800 you wrote:
> G'day Stephen and David,
> 
> Thanks for reviewing the recent small iproute2 improvements. I've got
> quite a backlog of small fixes, so I thought that it might be better
> for all of us to do some larger batches for the smaller improvements.
> Please let me know if this works ok for you. Here's an example of a
> batch.
> 
> [...]

Here is the summary with links:
  - [iproute2-next,01/15] ip: seg6: reject an invalid hmac key id
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=13e5c15b3bb6
  - [iproute2-next,02/15] ip: vti: keep the tunnel's device on change
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=50915d9e3207
  - [iproute2-next,03/15] ip: link: return the afstats error
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=7032bea78b0a
  - [iproute2-next,04/15] ip: sr: refuse an hmac secret longer than 64 bytes
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=b36567018d4f
  - [iproute2-next,05/15] ip: sr: show all of a 64 byte hmac secret
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=642bf31b2189
  - [iproute2-next,06/15] ip: ila: do not send the request after a parse error
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=282a6080b97a
  - [iproute2-next,07/15] ip: fou: do not send the request after a parse error
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=d5ca8968c7c4
  - [iproute2-next,08/15] ip: xfrm: match the whole GRE key in policy list and deleteall
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=da20f2ae2872
  - [iproute2-next,09/15] ip: xfrm: send an output-mark of 0 when it has a mask
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=d17ffb3721f8
  - [iproute2-next,10/15] ip: l2tp: do not show the previous session's cookie
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=616d151f8cc1
  - [iproute2-next,11/15] ip: l2tp: stop when the tunnel cannot be added
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=105da51f5967
  - [iproute2-next,12/15] ip: macsec: show the replay window as unsigned
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=ba90f53ad4eb
  - [iproute2-next,13/15] ip: macsec: accept a replay window of 4294967295
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=6a02486783ff
  - [iproute2-next,14/15] ip: l2tp: refuse a session_id with del tunnel
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=f88fec52abff
  - [iproute2-next,15/15] ip: macsec: refuse an address with no port
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=d62a4da42249

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


