Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486857;
	b=47cwqTfxbf/sGutHWi8vbQyhA4Rrl0ZULKb2s/JXEAIPYy3nhbIguxMyx+96RdoC8DvM
	 DCyeb0EcjrhUtm3qwmJCC1N+XtRsypmr65QTgJ7vMssSHggP1qcnRvguBuOcmE1LqWBAQ
	 DGlgS2Pqp0Q3sjVfdbyLNwpZTyivYT8dzUtrqr9rcMGzBo3T45NfIzRmvOJ+wRIiAFFrn
	 t/FKiFOKgcODEgVBpE2sV5I/KVU7O8mtXEGxB4KfpUwsLiwm1xIg3+MC1b0AZzf2BKOG1
	 JMnmaeubpChPko44LxTkprEN9AeKUn9gOi7uEyVgdACd9x932jfZrwRSWi21K2P1kMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=OxSEjTvhcE5nLHEqPkuUSBa9TJe2vCB+ELzbe+4AkzU5Ji2OjNdY51gULEWJzzFQ/ZJ0
	 usyA1FM5v64Zzg2B0K5HUb03QwNTbQ8ZP/clGtPkCV+n2sHalw3Poccvm1TTYPor99ZyO
	 hA7kJuoP71UJqqEQrVGy7brd4O3Byq/mLJZj/FenHyxN2YJk+azUfy+Ppu89oWy3Ed+yS
	 DhdaEAVnrYh1uN1WGKTXZklvV2O5U5eESVYaQW3H7ElqpMtCzah4ZSFhZq+1y6Y47PRC7
	 YeyZw1QoAZVOTAQqZS06hgYzhUDyuZEsphtZ9vIsVVuto3xzNjtl5rMuBKpURE3436w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk6if756;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF901606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk6if756
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3662A1F000D9;
	Mon, 28 Dec 2026 19:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486857;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bk6if756u/xnM7C2EqPoUjW99BCFk+hidgA/u1fPAEA8hdkCBU65b/MP6Z42xihVC
	 1y4oO7SQwq6VkXGCAdt6eocrF95u3pNBrCApqBM1cGM5ryRPAqgOjbq3j6/20Gw0MG
	 j524jgkL5UGaMoweK+rA38qkSQTrkskdckEeb4gc5xZsA4SXKGUI0Yy4vVdbCIZ7Pv
	 ziHPyZpi8cF6+5U8PkJp/ZAKvI++rO+++uGU8urTrRryMgUDjn0xYYzDzzRJ3A9wOJ
	 DLNN0ILD5SMHEg2LnmRhBh2zOljIvsZnPEJoL+E+m8xFZffaPmCRY9mAGSMQ4djfNO
	 CVPHs8wsLxXJA==
From: netdev-bot+sinfo@kernel.org
To: =?utf-8?q?=C3=96mer?= Mete Kaya <omermetekaya0@gmail.com>
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] rxrpc: Wake the I/O thread when the client conn reap
 timer expires
Date: Mon, 28 Dec 2026 19:40:56 +0000
Message-ID: <179848685676.3287.5324296941546805592@kernel.org>
In-Reply-To: <20261228193844.382074-1-omermetekaya0@gmail.com>
References: <20261228193844.382074-1-omermetekaya0@gmail.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
