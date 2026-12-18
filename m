Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559235;
	b=BtncN0D6pDnGHrRV3G1f93/L8YicpOYXYW3zkOcoqph7Y9AFrRmnnGAtyNiLSEp50T7j
	 ebz92G91wK7Qpu87FwQMKryTwtcOMPyPnWCGP7yct57lU7GxNlCkkPi2JveAgU7VWs06k
	 v4ZsbgxSx7tjuSQuYVusz4kyoFIO9S91yATXYPDqoDd8rOiFWJqNOVwSFGFaWYvwWl1GU
	 g00uYG3rTMwEWafIXydON6TylGWaoYYeNK2/fOmvcI0TmRTN+l6IQl+x7TXRzgzTe5joK
	 j7BF+kRdnD+cycqEz7dZYpvXSVTvUmTC2PdBr1FfnaNYn8eyZdGwg58GATSa7UmI/AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559235;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fCHjbX3fm6dab3EDt2N4JIHNXg17jU0V8T45NCaAvm0=;
	b=nW6eFCxXadyEFnYaqNj2yOioivH9TM5Zd4+Agp/FJ4/2S128vCNRI3KKDa6zKz+zsrL9
	 7Jx/6vXSMhKeALMP/a8NnaL1MPMIAOxS91+gXoJoWGv6phj/1l+jA4UORvfy0xgGuxZkF
	 DqR/7axHtE3qWrPOSvMM0PMCoVT3nNE9F2oBn927oTDajvnvF1yGUGfmycqPCER7ifOQg
	 afbw9j2j772kXntuEZENn5Mi2uG45MjIVzN6k1mzGR1uhEs6UbFEcfc1wnGGTi0JCBt7Y
	 XM6vGWTGHrxnr8Dwa1hh8h7l8LJky/YlB0uxNHcJ2zsK2ekQ3Bcs1kGb298LzBmzxeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYIa1q7K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8471F606A6B1
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYIa1q7K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6421F000D9;
	Fri, 18 Dec 2026 02:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797559235;
	bh=fCHjbX3fm6dab3EDt2N4JIHNXg17jU0V8T45NCaAvm0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AYIa1q7KizGUhvlAqFnaIDXJwtIRRW/4pDWEXcnearOL/LBsTrHVJSXftkJy54kjk
	 IMXc1XVuiKWe508ICcVsBYnAUARFlkHXZ+ipMv3MW2dVJmfIkOwCa2X5YdUrYcutYA
	 hzk8xxF5eusIExyDKK/1yP4AnBVbEAMLTVcyRKjq4nTSaOiFai5SphHGVGPU7T6uai
	 Y5CDh6dbK0Nn6TLyXevh2uz1zdKhRSK2HaR3tddbIo6yv8hZxAplSuAXHsGq1/nZeg
	 4qbar5HB8a8voP914rx2kJBDuhrm78hKJDUO7f1LxvOsUi5ev/AwM8QZVunZzDaIFv
	 rOIQTIsHBA6Fg==
Date: Thu, 17 Dec 2026 18:00:33 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, =?UTF-8?B?QXNiasO4cm4=?= Sloth
 =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>, "David S. Miller"
 <davem@davemloft.net>, Chuck Lever <cel@kernel.org>, Willem de Bruijn
 <willemb@google.com>, netdev@vger.kernel.org, Donald Hunter
 <donald.hunter@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH net-next v3] tools: ynl-gen: avoid shadow local variable
 declarations
Message-ID: <20261217180033.374fd929@kernel.org>
In-Reply-To: <be1b28f2-b151-498a-85e0-ff6f82489ed6@redhat.com>
References: <20261201-ynl-scope-v3-1-7a5588f05e8b@kernel.org>
	<be1b28f2-b151-498a-85e0-ff6f82489ed6@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 9 Dec 2026 10:02:17 +0100 Paolo Abeni wrote:
> The CI says this causes 32bit build failures (without any further info),
> could you please TAL?

Looks like a CI blip, I don't think this code is used for kernel
codegen and 32b build only builds the kernel.

Applied, thanks!
