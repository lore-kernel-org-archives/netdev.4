Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656597;
	b=IB+UTn1Haef/zpd9oJqkVqiqYxvtwZrwMcO9wu46iiZ8ghswdeCGTcBWD3k1IxUjL2l8
	 k+gIx7Qt/jQ7bI6pCSl8LY0Q1YIZ7zuH73sg/X7ayO1S2f5Aqf6D4VkHGiVIneLDJ68wx
	 A5kjXgr13Bobyxvu7tib5dcG9IFdCbUvFAUMYATlrih9z+j6d0C0FZadjUhl3P9yDcry+
	 wk+0CQ642a35bTep9zJ/hVWsoux6JfdAgQ5ehxlkA0XWa/FFVZu+jKOmruoSM4KZyRwoY
	 xeCxyIO0ny+x5XePbYWwDPJyCZdGgpXR16h5Xvv3XJHiOfiRLFsoDHTiLwEeOFMwKZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656597;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cxA1G2i237qmUd0z9hA2i1Mmj4Di61zsK19lWaZ6Qa0=;
	b=CqR1AZWwugwIBPVr6XbtnLjZfCKYmngTXD37dffcqfymZ4EuroqSGD3QO/J5ZUZzUsqr
	 vrlzX4cZHAEmIbYWRmy3wrfBLRbtOLJ2xJ9lXGWXZPxCZSXq1prYEaeGkLORonBVt0ov/
	 6C+UdvOha4ou/HV5p05xbT4pOS5E0cewbjG1EpogBnC7YC/fOJ1kPyiLVEg/ibZrcpOvh
	 3caldOjyG+DurR2GKihtn6e0H5Bkq1JBjavfAEreg/BEFR4HM4x4U+r5dkBlCiiZ07Lqe
	 vN5+xptaVxwSd58a7QZDEhOnrqfUh5b1eL3HPhw+yce9xN2lOYOJY1DljYJ0R+Icp6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zl/F0koi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B90606A685
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zl/F0koi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A671F000DE;
	Wed, 30 Dec 2026 18:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656596;
	bh=cxA1G2i237qmUd0z9hA2i1Mmj4Di61zsK19lWaZ6Qa0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Zl/F0koitMIDNGtHI6czVY76jAoHa/1K9Sag4Hdi0A0X90WXasogM61mQLfKrrnb6
	 wAHLsJCJ3Srm3SdKhXH1HnZD1J3mhcYVg48JuBz5zq7xBi1ejaM+ckE1aa5dfSBPaR
	 MNKvmK6tUTqhj17abxUMaHC+xQhZiPvqqtB3KztuYWTQP17+wsbTU3s5aW3mOT0RwK
	 Jv00K/B9zpu55A5hf+IVzdLj9jF9OIAk8XkZyFDsJ/i6bwWwI1aKR56J0NS1EdwjMy
	 +f1AHvTQl5XkWywewvZlLcVd5zy3AVnsFZmmhxGa8mvCqoomAb51PWyeT+HE/FIqhW
	 Y2oYDkYm2UJ8w==
Date: Wed, 30 Dec 2026 10:49:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: mdshahid03@gmail.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, netdev@vger.kernel.org, stable+noautosel@kernel.org
Subject: Re: [PATCH net-next v2] net: cxgb: fix uninitialized read and MDIO
 error handling
Message-ID: <20261230104956.3c880451@kernel.org>
In-Reply-To: <20261225093934.37993-1-mdshahid03@gmail.com>
References: <20261225093934.37993-1-mdshahid03@gmail.com>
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

On Fri, 25 Dec 2026 15:09:34 +0530 mdshahid03@gmail.com wrote:
> The MI1 MDIO accessors ignore errors from __t1_tpi_read() and
> mi1_wait_until_ready(), which can result in reading an
> uninitialized value.

This is an ancient driver and the AI reviewer keeps complaining that
your fix is far from complete. Can we instead use some constant like
~0 or 0 for val when read fail to avoid the uninit value problem
and that's it? The HW is dead if read failed, we just need not
to crash basically.

> Cc: stable+noautosel@kernel.org # untested fix to unlikely driver error path

Please don't add such tags, just more work for maintainers to correct
noob / LLM guesses :/
-- 
pw-bot: cr
