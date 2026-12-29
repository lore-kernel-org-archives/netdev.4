Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506084;
	b=Jk1ANplWFb/F8EwN2cBuP8vaAHmC0P/342svfbJansTGfybo5jMiDqxTvHTuBVncKVGn
	 MPQJtpQaJy9xiGpRm1WTvjilYCjV7g2msEjlTT+tUTXkViNVY6Qv5J2EfLKj2or6e44se
	 wam8QbNvvY6Q0ed91H87TKfb/YT3I4jRBHd2rfpFZVQx6Rb8W1T90gayggCa4wnhvftCR
	 NHxqf9LXrf78cSDp4h76KGUwaIvh80xW+8tX0NTJljfXqWfphD82FgKfwE1iogpOaa0Y6
	 W6JWejPVUDBpIhRwJ+VpueMQbElamlo7pOgtM7585+l3Q6tCQPsRzzK5jOrp1EF0vTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506084;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v4kSb6Wa/7DSPZE7Q9Gxy+510oWGnDeTJdccsnV9DqE=;
	b=LldnIEOXiXkU6vCmN10aS3v/NmQeGoJPkKwsvOqq4X7/lZgpaC+33GxElEpakalSwUbC
	 nglamidxO9rMo+DK/3RkIH1U/nnb3YC3+rCkdgwYelc06Udww8rfgHCAio9uChbQk0rWc
	 KMZ81HJyqv1Ns1l9Wc1Hr5vwapFWp4SjzLV8Y5b9iF1IfON43d+kDdisVYwndOT7ufizY
	 RBaFSctk0ezI+8j9G2I4+JMkpBBqOsq8Zo3zXrtJmHQhf553q0voIKAwonhCF9dbBRC5v
	 VDNk+Su6rXimOQGTN+T5IWrzIuCG1hTqgRsiCi5NlMRn2U61+suD1w1leZs27FaHc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLMT6UlQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9838606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLMT6UlQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23C3C1F000D9;
	Tue, 29 Dec 2026 01:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798506084;
	bh=v4kSb6Wa/7DSPZE7Q9Gxy+510oWGnDeTJdccsnV9DqE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gLMT6UlQqgQoKWhFD65vKIYVoCDVkVGzeEZ9QHL+ezMrEmEzbI+8kBjrlPhzNOmYp
	 NkprYD3TML3QaN+4RQvL4m8/jyWUvpWWkF/EjIBwOojrZrJeS2KXOabsrzlKtphPaf
	 lfugMNL3k36f8ojYCS4vxrE4+YD8009LGtJdAc5TsKr+GC5QdNDC6OXEl6wQ0omu7L
	 xkAskko4jOuPhUTI8eK7Zd0V68TQHMEuNp1hCm22pckka+kQsXQ2DAJelSXmrswqDe
	 UqS0OXPwUwbeCKwdzRXFtcju842oG7O6G5MczoamaM9yGgVcv3myCh39MlCPQxwqjH
	 /61Ze4ebBNbzw==
Date: Mon, 28 Dec 2026 17:01:23 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Kery Qi
 <qikeyu2017@gmail.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, Jianhao Xu <jianhao.xu@seu.edu.cn>, Ziwen Wang
 <ziwenwang@seu.edu.cn>
Subject: Re: [PATCH net 0/2] rocker: Fix OF-DPA FDB timer and port lifecycle
 issues
Message-ID: <20261228170123.3c67ab36@kernel.org>
In-Reply-To: <cover.1797520957.git.runyu.xiao@seu.edu.cn>
References: <cover.1797520957.git.runyu.xiao@seu.edu.cn>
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

On Fri, 18 Dec 2026 00:26:44 +0900 Runyu Xiao wrote:
> KASAN reported a use-after-free in ofdpa_fdb_cleanup() during PCI
> removal on a QEMU Rocker device. Patch 1 drains FDB users before freeing
> a port. Patch 2 initializes ageing_time before arming the FDB cleanup
> timer.

Sounds like Sashiko thinks that the fix in patch 1 is not complete as
is. Please try to address the race it pointed out (possibly as a
separate patch). rocker is a test harness so this is not urgent.
And the maintainer (Jiri) is likely on a holiday break.
So please do not repost until January 11th.
-- 
pw-bot: cr
