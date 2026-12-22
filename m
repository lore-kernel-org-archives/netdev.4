Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916791;
	b=WjYmsOt2kg4kGBiLXP9gF3oPhqF9qNC5d/jOZE2qx+DGHdSV3Mua4VqYoJesP2N7oPC1
	 Cpbo0FSWfW3voRGGn8Sn/YUcEtaSXFGR/Vr81aUgZDU9OcI0HwRuXC+kjj97/2Md5wq2w
	 DCYtR1g3sbXDnck+H6m1XHnI+NIkI2mRxCclEY9GWi+SqNzrSFZWimxvfc95R7wVXgjUh
	 kmn6wcIPP3AV+e0PdGP6zRbyWyDFnCCtoxEh58mrMWBn3ZjXUnvTO9qT8kv41VZy2e7AJ
	 SPP4ZjbyshC7kjjbw7MnPBgIYLIYPQ11R1n8HNSMhORtzK92khSFHgU4vHfuBU0Qatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=WLY6pvi6wPu/DLgGDF0IeMFKASa/ROJW6KFpgDwygDre2bBu8rXiSs7bF0PNju1HKvVT
	 7INAaoweHbYVs3SgeFaUKR3+J/dUCO3md+bU9I4LLWyR7y2dapuBsL3D8UQXiYEtbt2+B
	 ADtEosMjl/Xj84cGEjWAvROKW3lSl8G6C3BuVJpyB10W3zTHcE1kjAhcvvIEjVPRtC7z0
	 7aPvpSEIlOPRk5cjqXETVt131oNfzLxUt7FfGvDOXQ2RTfBKnB1AdMapIyN0Lt866cP9y
	 QVtwjmQnNnHe+R2fYJMucotkUnFfaTYjF3X6eWhQuAFLGcaJfhjQ47fnLbOdjcUQ71w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVPip9CO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3129C606A336;
	Tue, 22 Dec 2026 05:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVPip9CO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5992C1F000D9;
	Tue, 22 Dec 2026 05:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916791;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jVPip9COfeJrYAuBLy7XdoZbm+0rrVhNYn2zbYR7K7mbjjCVzdelb7NTyt/K90UyS
	 Jmfc3wSZ04KCHFdVCIfbP0oU1G+QdStpf/nIVuVLiHR6mebjZ9PPNZVNQ8frXGH8EJ
	 2FHPf/fOpZcmxWI1/3UCmVlHdCkonCcBtykxscZ6hLiA/o10ZplZEjVYyZyr3ncCqA
	 Up6JK/WWs6dEgmlOUAChlfE57l6+091puk6PdcycoMO92aiINg6oevTvQtUXF5oBz0
	 v+SyxKcd/PZpKGIQOUWBpMIP/rqk39fD7iOtO/pQROtl0z8q5UEtudBjCmKD0fGJIn
	 gaNOHBQgSYboA==
From: netdev-bot+sinfo@kernel.org
To: evangao.dev@foxmail.com
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Christian Hopps <chopps@labn.net>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>
Subject: Re: [PATCH ipsec 0/3] xfrm: iptfs: fix skb ownership and packet
 reordering bugs
Date: Tue, 22 Dec 2026 05:19:49 +0000
Message-ID: <179791678989.3287.9788164993534613001@kernel.org>
In-Reply-To: <20261222-b4-wave1b-iptfs-v1-0-f0ccb2f9f18c@foxmail.com>
References: <20261222-b4-wave1b-iptfs-v1-0-f0ccb2f9f18c@foxmail.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
