Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818406;
	b=RZqqGrMG5IA9G78HKEAApjjcdwr69UAHlJoZCkK4R6sk8eyvTGuzhTeSdn1Kh2JXUAgx
	 Qx+W+gWt6qg0bp5DS8M0MAKk0KRQL/q3qhZaN7PKQ1+ck6zf+QjJkkPRniuxEv/jErFIk
	 0+YoBa1vHeMtks02uy8+X28SpCle/YTtpuPAOAzwv61OfKCp2JWI7ijU2uaAr/HNlln5Y
	 yCJ+15Z8uKyP8LhZd1bqYEfc2YX/CqhyngvDXomXe24UVL6mNExHDbAlhDWxO8hgWfiLr
	 KHHAf1IHt0j72C/Crzee+yI9vhUHAnvgBR30jNT47jW/R6r92nRIPkWeNq/5CibZwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=oV8sAhmb2XwBft3w0E0oyxsT6xdK6ovr+k0hDJyg4sSs8G0BA9pr8CatN5Dq4E1xOeKn
	 ClnqsQS5aJMOA50AbK/N33zTCAmLYaVoVkrBJqs0ZPe2/8ge1N7u8f/HE1GcP3AQp+Epj
	 slEyhaCiNRMUjv2ogel86IApq7sargUxpNuXC5+TQEyBeS05D57NIPendbZJPQtoAL5fB
	 sHgbaJzhgz1iMMhf6NQ1JzJLO5llQsXjOYGZvLCHD1JjdMgwPRQHIyMshpeAdhifsnl53
	 jNZXwP7xf+eINTuDiRJ31uUijO3jaPGdvGmXGUGLq2ZD+q+IHYgxIt8xHZq5UE4kyXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLBXxlBF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E345A606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLBXxlBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A891F0092B;
	Wed,  9 Dec 2026 12:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818405;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QLBXxlBFolfv7zPk7ANtHepHIfM/EQq8D3IwWS0P+m8zxwW7Lj4EniupR44sOB5BU
	 w4rFjF2pCANFVAd9mlTd68pEzH3Fjuxfeu0PwtYnhXxijQeMY8jHJKCWo5T4lXuvF6
	 lLQczpvMQoAC8Fuv4tArBwnspho3bgcQ8k6T30VgmZ4rQ7Ioso4dLwRiPA99AERrk5
	 TB2J+Eom+WZV6isf/9modo/CTSr8bO4ZfjvNxJ6QxCGi450VkE0SZeH3yr0De6XMOG
	 pxaxU7lohe4HXc5Dlq+vfIu1GRfrx7dil+scltj6i8RavaaBh+E4yVXX9/4AjXiISl
	 eMSsssPOa/MOw==
From: netdev-bot+sinfo@kernel.org
To: James Clark <jjc@jclark.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Zxyan Zhu <zxyan0222@gmail.com>, Rohan G Thomas <rohan.g.thomas@altera.com>,
 Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: complete
 cross-timestamp on ATSNS
Date: Wed, 09 Dec 2026 12:13:24 +0000
Message-ID: <179681840417.3307.17961277355622656919@kernel.org>
In-Reply-To: <20261209121054.695949-1-jjc@jclark.com>
References: <20261209121054.695949-1-jjc@jclark.com>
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
