Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326791;
	b=FMTzc5FrjEKf2rdZLUdg609jh15TUeT1sjo2M7DeiMM3DZCYuy+4oTKpYrB8WqVfXTcd
	 dy+eMGmNofBXJaAbKFb5/METioasenVmeoFoFSbMmA6qsTPu1QheWjrmSBb1gCePoPcQU
	 XDzNBrTJKfBbRjZ4jq59JVMm0/+774cfmLpGnwdrcHlFS3wE08ZywN0OJ8UU04m6OtIfs
	 jsvjZLO3UWxnlaoVS6W5gwgTQnITlCci6YZA8Z8ryPkXVEHUYCUzqoJV93/yAegkrW1Z2
	 NcrctzeiK4cl272uaz/G7v2ZJiaLHegvsfIhUPPB+GIZwJP2tBlBlwvyJ1juzqsUt3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326791;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oGG3gCq9+LvNIBr6mzNt83ncHDoHC/y0l03XX5t8ZQk=;
	b=kITjnmoJwc2o5BmWMpDwoLpzaFQ3aDmNm9i8W+4iCBSqmUz78gKCAJmfkpcT14YOwBeB
	 DsyRA/+9vgR5PoxcwQF9+RXRivkS4hEcrSBLhmxXHoNEfVMKdgoDbGKI3LQHvjh3NIght
	 oDK947nqvz15xZu9Hsm1q8jZitgsIa8z0QruZ/JYOmrikoCU+T2I5P3tuKxndkuCfbB/x
	 j8OYU6YbU8sjClPy45LLSrJx0hpB3cqJDpY41GMco+h//XjH1dh+3y75r1dfXtUQSELWV
	 q4ygzGry29PnrbaHU6GqthDl1lIfaVTzge0MN/Ni4NbyqK2uP970E/7OWrMkgnw17vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqkCpK5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05726606A337
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqkCpK5F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 472581F000DA;
	Sat, 26 Dec 2026 23:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798326790;
	bh=oGG3gCq9+LvNIBr6mzNt83ncHDoHC/y0l03XX5t8ZQk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PqkCpK5FJQNivmpbU9tke+ZDWdZJzTr43dyet/YLgVRLN5K+x33S168B+0BCwaakc
	 Gbdp4DBifojmZaKHwduguAfgTEqqkQD8/RUxJTuxHhTWs6NYtG87pcpmoP2VqRe2mK
	 yDGeaRPFcAZ8+G3+4xIkx+qze4nWa/XDk1TKRfnCp0KOtRMQZ75F4xSTc+rUXm8EdW
	 4D37U/pJ0NNTIp13iI+1pahd2mER9T8ojh4dNGXkW8+DHQO/fen9pW7p0g3+sG7XoU
	 gHLQya0/g5oy5MbTBPxPUS2cBn+QAOHug53aqkytBBDLQUTmdQDPTjwNsk2sf9lDqR
	 45uqS5JmJyZIA==
Date: Sat, 26 Dec 2026 15:13:09 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
Cc: netdev@vger.kernel.org, hauke@hauke-m.de, andrew@lunn.ch,
 olteanv@gmail.com, daniel@makrotopia.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net v2] net: dsa: lantiq_gswip: use the PVID of the
 port, not of the bridge
Message-ID: <20261226151309.4a1fa3d4@kernel.org>
In-Reply-To: <20261218032542.398121-1-quan.nn24022000@gmail.com>
References: <20261218032542.398121-1-quan.nn24022000@gmail.com>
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

On Fri, 18 Dec 2026 10:25:42 +0700 Alexander Nguyen Nhat Quan wrote:
> The bug was found by an LLM during a review of the driver, and the fix
> was written with its help. It was not seen on a real device, and this
> change has not been tested on hardware. It was compile tested with W=1,
> and the VLAN functions of the driver were run in user space with stubbed
> register accesses, including the case where the bridge rolls back a new
> PVID VLAN.

Why are you asking your LLM to review drivers for HW to which you don't
have access? Sending patches based on LLM guesses is not very helpful.
Please don't repost this unless someone can actually test it.
It never worked so I'd rather avoid potential regressions that try to
"guess fix" it.
-- 
pw-bot: reject
pv-bot: slop
