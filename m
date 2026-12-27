Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357247;
	b=Ujs5MwRRRgdrXW6+FyOo+oYofjxbiyN0sO3kWJ5bKWrVMf7xs8YYR8oBpdl4jxnbQdAB
	 oPc3b6aRp+sf4qBe99/NOA6NCPRgxJUg0Np4ZiHbAeErLQ/Yy7tg0ufGn0bd/5jlKe60r
	 GAiW2v5jJ7klluSEs9vkWz/7fNmHN1D73c2eP7DFkeuC/6cd+eTPCRuIfiPyIRg1JrEZt
	 sm82jQ13wPPOG0FDER7FvfwPBfM+y5CbkbxnulORx9qmft6AT5dap7lz4odoKxbhBw0qn
	 jVaDJcjvaQDF5DUmMXd+IwlyCusrLS7VaSGBSD056RbkU5/ocaNYJhNAMXxEoVAnE3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=QPrNXaTTnrgSYUtpVwOcM6YzZ0gnLZ7tFbsfsfS2VWyunSgPIY30CF79FhuJlVmUzzb1
	 jnZRs457yU/wjyQN3zsR93dr3dvakQWY4MPBjdkyN83UmezJMKhvjC75i5Zwrz3Ug/JI3
	 HrZeUwpWAm0EcXXzTYWxPiXiibcayBS8cqdccWHH/AiZaMEH3xpyh0ueVu6H5ig+CbR0A
	 EpMd4VkO20eDPKTJGJb20PWNi2yDcCUBAIza9zafEELwfdMFk1kSKM3x8c5Pewizz6nFd
	 yKQcrVLmmG1JwXomGNS0Q0C7nPQLRdbnBY8g6CT0ruKPIby272WDjN9kPLRIYczRxIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAoap4Fo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31008606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAoap4Fo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502831F000D9;
	Sun, 27 Dec 2026 07:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798357246;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eAoap4Fo0pWb5Xr/mSPko2ydv7Kyu4ViZRSTVox6e+HRhyOM7kWqxyCE/6NxWdY/m
	 cHvmrMF2QYz4YrbhMxJShSOCbN581bAjTNjV8vpcze7xymm/Pi/ZYpg2hnQwLHJRJ4
	 krZmXMi3fOg9c2iGx2nuLZNuQw6aXpQEaxDO/dRbqO8TxdlCFtV87+kVN3IuCZ4ek9
	 eiytxSarpdB1IGDGSmbcexCxYJ1hIhw6dzCWmgkF5xzG3e2WbP5UwiasfaOgrT2qxa
	 ij0MvDOgQONq7qor2GB14PfZdL+RTQs8LISERRoMXKcSvGN8GrFkdfxU0yf/UtjzYv
	 5Y8g3XNI1vGDw==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: netdev@vger.kernel.org, linux-net-drivers@amd.com,
 Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: 
 Re: [PATCH net] sfc: initialize neighbour binders before publishing them
Date: Sun, 27 Dec 2026 07:40:45 +0000
Message-ID: <179835724585.3287.13339501651024304278@kernel.org>
In-Reply-To: <20261227.bug5.30d2ff37f967a2b3@jaeyeong.cc>
References: <20261227.bug5.30d2ff37f967a2b3@jaeyeong.cc>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
