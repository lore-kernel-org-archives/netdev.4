Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714206;
	b=gO/GnEPoVIWJG/bSCqA477az8NVX8o5uhrq2YLeudtuXppmuwsqgsuu8CAF4ifQn6IKD
	 EwwbV0nYa9K0rzNyA1dlIJZhDyWmkV6zyXFbseWD9BtX3Dt5yMxcJyNbex7zeinND9bQe
	 NB7JJp73q2KGnt/bFOL6GSWmPFrsuLrWvIL9nnDR2f4zkN7M3qtPS4YMJpnzef22+iFes
	 e72uhntQTuF+L6LjWbHoUjK0RXD5rgX/edBGb6Lgka94Gbx0NMRtHw4JQtduUq3syRfoQ
	 6mW1Y1xUsIeActQHe6qT1BHixk6wtncv6wI9bRvnjFP4Oon9y3yDu6rN7tsDlW9F5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714206;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EbaH2r7LTl+hZQZWeR2M4W0DpGLWyNe+1F6HYv+ddc4=;
	b=xyFpSMaPatAny3PHNVNjs1a6pjh4/mm39DC3TDDyceZLp6DS6jPrfHwfgUZVvzudFTkP
	 rzdeJgKU5mDV40XKFPpIVl7r4XF8D348NwE5ON1wV28ohTIcQ/tJWruY2B478hmX+0iHp
	 HJs5x/mCjd4QY5XKSEwHksf9mQJ2jRbCVp/5DnJwluSuKgVY7KGy/idY0OdmqwnLCpFze
	 3ZVO5V/6xtPymQopQJ8XYNoR2Vy7NncZGU0BaAYtG3EnLYRBcUZVHj8/lLt5niyvyuZyN
	 FT0CSSuHSdBhEjBIKiKymESfMAwOTKQ1tPsaHnATTpnWe80amzJ1otNPuj04frIpCCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzlaVGet;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5BB606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 21:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzlaVGet
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69001F000D9;
	Sat, 19 Dec 2026 21:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797714206;
	bh=EbaH2r7LTl+hZQZWeR2M4W0DpGLWyNe+1F6HYv+ddc4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bzlaVGetqMVpiedDI+3z4uBpVzGlHJkH6m/FFEGnkiwkFoZYBBWnkl5jcQr5rozm7
	 WKpvrisYkHL4q2ddcDAuCXWM2ZwruLP7InuU3tistne/piU+UB2LIyu/PNwnOIMO4l
	 tPcx5RjF10H3vZ3VQ/IqD/AeT/py/tacoQYqfKM3PRvJahV8PKLttPjAPTapJvOZ9v
	 mj+4LIIYjZHpdd1UwM4kPlQPtxB1naApMQkg6wM818b9KPBsKEObu66Qoroy8wXVdT
	 7twZ8j7xPYQffNJoacvkAXIprv29jA49LFB0qW+d5ISMIqaI3G/juOEvYMg3nwcUek
	 rA0ssIWgiRlfg==
Date: Sat, 19 Dec 2026 13:03:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: andrew+netdev@lunn.ch, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, yuanfuxie@stu.pku.edu.cn,
 netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH net v2] net: ns83820: drain RX tasklet and refill work
 on stop
Message-ID: <20261219130325.618c61e4@kernel.org>
In-Reply-To: <tencent_FF1AD88B8EA2A839361ACF43DCF40F23A406@qq.com>
References: <tencent_FF1AD88B8EA2A839361ACF43DCF40F23A406@qq.com>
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

On Tue, 15 Dec 2026 02:57:20 +0000 Lingfei Cheng wrote:
>  drivers/net/ethernet/natsemi/ns83820.c | 4 ++++
>  1 file changed, 4 insertions(+)

please don't send fixes to ancient drivers nobody cares about
