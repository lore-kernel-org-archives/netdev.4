Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652105;
	b=hcRFXcLRIR1Kt/RviuaKrjU7v+uQCkIRaaB2xUIcagmbF8xEwUgHdMR54mYrOp0LW2HZ
	 LXjT0ESMTtFzCXJUSj40KnvCV+hs5HKf9svL0FgjeNjqDKCkHGCMuRLhhY3doWJ6DvPOI
	 qzQN5tSWNYG/E+JOuHWCZCEieMJbqsV4p7/QXk/yc96fd5ijzLMuGUdP9L9KEhZf5H9dK
	 MFNxoOltTkwlI2yO0l6xLoyKqvdBDEhqsSzeHv/yUpGhh1K7a06snxw3FUiGoWUbuVbAq
	 kqFCjm+Gw6KUHTgBqa2Boo+zcH6InrHhyISvIAjylV92tjzAZKSR07uRWSMpmDszS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652105;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RAy0PCNnbVdxrtbWx0DyANigpJY0IJs4oC9jrp4cCc4=;
	b=q0sHADDvBPo1L9qQEGaRXQ7f1O16guul8qP4CyFDMSb2nej5nvD2M7u94cie4tYAg/ZU
	 NqK6AiZXymAUBKCvreoThByJX0Z8G5dd1qoOy0p3sgi8oNkoi/g9PjjuLTP0HNOTf6V4P
	 JCjbAytfW3bW9s4ftSvc6BW0cs2sVzdIrX4QIX+7+Q3ncckmDESMJjFh4GAjcFiK6uWkj
	 fdzEcI/opo2XrVMmAykpT+POGFEYwpABLNl6bF8lTJBA3Ovma4MX6IigYWuComix9zLLn
	 YyXShH52xqFBZXfNkUkSzfdykGrbnxWDYQGI6ZU0blEScvSF1iVJli7snVzOKDBVyDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQw695yw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED33C606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQw695yw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7001F000C2;
	Wed, 30 Dec 2026 17:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652104;
	bh=RAy0PCNnbVdxrtbWx0DyANigpJY0IJs4oC9jrp4cCc4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EQw695yw1XY6FK2ZXG2VjVh/zjNLShU17uBb8vuA8RjFM2zBkLf4MRwTzMcpgbM8t
	 IQJW/oZEFHN2pztECbE6U5lFgLaCynFMJOhXddydiYXVJBhhF0gORMBtuqLDeqsK/H
	 Z/3SMSNS99qpwQMuVAif52TmA672HjS4p9ph7E6Qrq1K8QWCkkY6YoT2QD8oJ6c4is
	 XqXC1JxAXc4CCdAhvrOW27MvQg4oFCYDD7JGJaXffgdHVo/qCuVA3HcSi/EGS+5Twx
	 3+ehhpsA75O2H0xoefE/5XY3gnUycXgqDcDc8y3KKz/IapDLel1euHG0Zf+7v7Alzs
	 Oa7xINeKOCBaA==
Date: Wed, 30 Dec 2026 09:35:03 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: axboe@kernel.dk, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, willemb@google.com,
 kuniyu@google.com
Subject: Re: [PATCH 2/2] netlink: rewind msg_iter when a send fails
Message-ID: <20261230093503.0727d0e3@kernel.org>
In-Reply-To: <179840878640.179043.1327769143674113776@kernel.org>
References: <20261222213917.288217-3-axboe@kernel.dk>
	<179840878640.179043.1327769143674113776@kernel.org>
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

On Sun, 27 Dec 2026 21:59:46 +0000 netdev-bot+sashiko@kernel.org wrote:
> > +out_revert:
> > +	/* Nothing was sent, don't leave the iterator consumed for a retry */
> > +	if (err < 0)
> > +		iov_iter_revert(&msg->msg_iter, len);  
> 
> [Severity: Medium]
> Is the "Nothing was sent" comment accurate when dst_group is set?

Eh, IDK, this broadcast + unicast to user space stuff is practically
unused AFAIK and I have no idea what the correct behavior would be.
Let me apply and drop the comment to avoid triggering AI bots.
