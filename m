Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782947;
	b=QN1HQeTqY7nlpMkVgZPJmwTbiuzPen0nI8eLbecxJUqWEMq2xAvRGRI4wMPXgEADW0PZ
	 MFKWYPA46I4zeFv1CrfmV6ra4szuUn69tdlbHp6igOxfTU45iI515IBunA8Ien94ZY91i
	 1jVLCu7C5pPVUZ3h6gwuXCHNYnXM0eIimqYWQWMBgSPr2+ZyOa+F9mo+58Dk9dB2IIQUZ
	 MU8nBik9Qyndmkf72ldu67WFW1uB3g1ymhN4L+lqXHqGKW+YWI0Sy33kPhiYF6l48MVHM
	 puOaphwtFzi50F1INqIT89S/dB0WfuiZXrP+fwcfVrk32dw4eq86SjxovLjxj8nJUiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782947;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7z6w7vyDmzZBqCVs/JQHzAcwMtXtG8c6/ZYzDHsdgTM=;
	b=orsFQ/5zERAYC8sa1KKcQpum4fsS8/qUSq7mEAy3qgzmt6kuom8bW2mgTUGYQOKBeIFF
	 ZLDN1ZdRLQdk1b/kxyY+O1nbn89w5YSIVXgYVv6iHIK5N7xGtPHUpwNMnuQk5S1rDCJHA
	 J/M1Dk7QVYLHvSKHNMWDL7griF1ZgiPODlJ07hpEU0fvn8J99+ev83gEiBLdkHMUUS0af
	 8ZxsatcK31u4I2efblJGfKh8WNACvJONbYsCOhnRaDL+rNtZYS0ETOxGzBnhLORWkz/Nu
	 Y0WjCMsQCy71IeRZpr9rgFGDkL6OaXbYd47MBKmtKOEdMmaQw7KBV7tb9KL+Ny2iuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BumsG6zE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E470606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BumsG6zE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDDDE1F000DC;
	Sun, 20 Dec 2026 16:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782947;
	bh=7z6w7vyDmzZBqCVs/JQHzAcwMtXtG8c6/ZYzDHsdgTM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BumsG6zE9kUaoI/1tNEAr9sgnQ5ejvrq7LYiDLPZv/0HQ6bErpWFVd5dxJMjl2F7X
	 6HPMXpQa6NYb+vUhpGtkR/Xv0Sq5N0bYUas9CNA+nyhH8U3cgeALzf4d3Z3p+xJ2y/
	 ju2XHcmYej9pOJSaLyv8+5n5sSgaqQmSs6InmmIyYmfSWxO0r+TOjkyBxT98zqlFvL
	 2DCZ+8yVm42om3sjZa9tq6eZ3HR+ojb7MVpg4pyr8rWCXa866YQFJE0/f8WJGYzeQS
	 kvUQbkJIAoj2P4V5uxEhjXSBbxjHo41wa2Msr0rb9oDYfWiiMHFnL+prx1+DGMLU4Z
	 3P4o7WUwawjjQ==
Date: Sun, 20 Dec 2026 08:09:06 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
 <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v11 0/2] net: dsa: motorcomm: Add limited ACL
 flow statistics support
Message-ID: <20261220080906.1edb9110@kernel.org>
In-Reply-To: <20261220015248.537811-1-mmyangfl@gmail.com>
References: <20261220015248.537811-1-mmyangfl@gmail.com>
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

On Sun, 20 Dec 2026 09:52:43 +0800 David Yang wrote:
> This series uses the yt921x hardware flow counters to implement
> .cls_flower_stats(). A counter in packet mode is assigned to skip_sw rules
> that cannot drop frames. skip_sw rules whose stats request cannot be met
> are rejected, and non-skip_sw rules never get a counter.

net-next is closed
-- 
pw-bot: defer
