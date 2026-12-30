Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653357;
	b=hFVIZYBDIqx+q4oi8OcdrmTttDQuNCDWGhikAmaxhji3dYh7qedN9nOZzhW+e7Rb97Q5
	 EJgzpos21e6A2cUL83sTNS8r32ahn3VSu0N4IjXOPzDb3E7Q1rYZrryXJGs4v/2Fb/WxY
	 7v9fyXyXf3f3CYH9NBPlXhj8vaQSjgRq/YFXX8W55o/KM96zHHq0ZTgQp1YfRiw2AEe3T
	 ExZBzTBPX2DbE7pmrFLrGf69ZkIzrq+6pyNv2kbMwaOhg0FZrk1DNaSY5Efe88O2Qpn9a
	 tkbqr3HX1tSfBcvURJ+F2hWFmexamY6HpZwDMVfsluc6rp5L3mGu37Ejttrt9owAmmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653357;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y0z5u/95mKjHhtmBMO7ME4BQMbul98hGW626QSs3mDc=;
	b=CJyP5SVi6rOOo/EMMmXX8FUZe4rXs1EULGhX4g8s5WsB+0QFXmMr00rqf7Xk7Lj2yFPo
	 a8IEUqwnO5f2Z6G1h5N5nXwXS7WTVOW1F37ua/OmnzGHHccbX78KrWhUtl7NvF7eSCZT7
	 cc2W+eh+y6SnRmMuaAK72Fck26t7SpWfnFvktMHwkJjiYgDlN9PSNAHByQn0zpv+T9LZ6
	 K2XkMMHhKm2Kg7yNny32uRiwxVFeEC6UVxs/PsNJqmTIyXlvsirU9iSUO6J3y/OBVMqbH
	 89I7hGkSkmwRozayGMR6Ppj4zfoKtEwm/B5NPJ7aHy6X5cGE2eupZNqZGwjCqbAdcBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkYc6i6g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3834606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkYc6i6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2F921F000C2;
	Wed, 30 Dec 2026 17:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653357;
	bh=Y0z5u/95mKjHhtmBMO7ME4BQMbul98hGW626QSs3mDc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JkYc6i6gf/neUq9u9onaBXjZfuMRHXUc2z8qEhOmTStb6VMUQyjeeUKuZMB2gcy7n
	 fAW+aLlFE3SIADJ9g8sgQGz3pdpc/Da0CSYzscjFY+SkgXmqF/pWaUGaomhihwOug/
	 OdmVpVMSolt5FrehxtV6wZUZw1cK+qzA7YLYywYFcU5D5zikdwzBW43d6ADYUD0aUh
	 TtOrrvww4Jmbyr0XM+Bcf0VeAalFipxNm5g7uoo/QOaErkrcunJR+wDyfCZYaEhQQy
	 +NP624Qrqtptm4bsYCRL+ylSX9/hux2BecHcy7AwPKzuQtSxhwrgGCEhLMZCuMBZ14
	 5QExkCH/AFEnw==
Date: Wed, 30 Dec 2026 09:55:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Shahed Shaikh <shshaikh@marvell.com>, Manish Chopra
 <manishc@marvell.com>, GR-Linux-NIC-Dev@marvell.com, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v2 0/2] qlcnic: fix RTNL use when IP addresses are
 restored
Message-ID: <20261230095556.292218af@kernel.org>
In-Reply-To: <20261230163542.2951267-1-sashal@kernel.org>
References: <20261224125259.3896312-1-sashal@kernel.org>
	<20261230075820.7633ac62@kernel.org>
	<20261230163542.2951267-1-sashal@kernel.org>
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

On Wed, 30 Dec 2026 11:35:42 -0500 Sasha Levin wrote:
> On Wed, Dec 30, 2026 at 07:58:20AM -0800, Jakub Kicinski wrote:
> >I think we should be deleting it instead of fixing?  
> 
> Works for me. Only the 82xx slot reset deadlocks, but I can't test the
> 83xx recovery either, so I'd drop both.
> 
> Do you want a patch to mark it BROKEN, or are we just deleting it?

Delete what deadlocks, I haven't looked closely but if you say 82xx
recovery deadlocks and nothing else - delete just PCIe error handling
for 82xx. IOW please put into the prompts that for driver code and
features which deterministically crash or deadlock - we should delete
the relevant subset of code instead of trying to fix it, since
deterministic crash proves it has no active users.

This is a server NIC and servers never suspend so I was hoping all 
of suspend / resume could go, but if that doesn't deadlock today
then whatever, we presumably need to keep patch 2?
