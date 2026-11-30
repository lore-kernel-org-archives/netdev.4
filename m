Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079617;
	b=sIzXIhD45BPZmlvzzQgeN7aARdrYnTSpeCbc8lcj0ExNf+XYluw4pqe1OxefLaDa9NVL
	 0UctrowBKly7rAathclPrX4VoI4Mi9gUb8V7cwpFrj6tyFKqI1jmPnmpEGB+lR1qD+Deu
	 Lc/crMca55RspMj+SaN+b90h6oFoHpXUrNlE5HZDx+iLpoohtoSC/A93eynvJUvf/mCjM
	 Tf5XxKR9eUyrr52Y6zQ21qQK9vPNJFSezqCIDyPNhg2sJwt1svG/ss5aJlSohJ6paQadS
	 +Z4u5nQfkmNYAeri1ZQ/qVXbDiRgf5ear7vf7Z70nnBMauJiAEJqLUJYI3qPXtNvmfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=BgZKGwn82jB9yb9/QaK3rweS2JYBkXOftLaLNlOvPCRXumS2zcyKtLCr1hpejV/BXvAn
	 dzlUQmra0Wtx5H3YvTNprhHz+pBQbtJWKIWfU9j6Mg+z/InPL4E7pidoJjjWL3tcN4MfB
	 oUk669ONVXho/Iyhr0Xo38fhl6fDnGsf2oJiDso4qt1h6mzezkC99eWWmawnoAsqguP6Q
	 jiKCTv/oULI3SgPuvT/gK2kTdomsb/H+6JPR7wI44lLlR2aaAf5p0DaKBGAUoJreF/rgx
	 Q71IhNe//JFtHKvL5OJbRgiq4BPBORAa1q6jnusLqlQptmOeU64fCo7i0E+26cmxffQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmDbVs7m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D02A606A31A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmDbVs7m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 168D81F00896;
	Mon, 30 Nov 2026 23:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079617;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nmDbVs7m61ovfF0Z9xld5ZHRRwtlpj1StBBnPs+4nmydD0vbCOJ2R0fKrjTx8yrwg
	 RrNgrAua0/T+cuBTLeiSi8VThe3fhYs7IU2NWqKyKAp1XHzEN/OtCXb6ERHsrqzruR
	 zb562c4G4fW7xT4Pmlg62rEtX4xGxB2YZIYvcDI9Q4JbNpjuAHUpdCb5Jl2lm2F3GW
	 nh6AkdPTWCFtzfeFj7/BIGOFubI1PubC/w5ONGKeT2AP/mvzWG+foQM3PgkX0m5Ynn
	 zJ1Jz8aPAwzOG4LyY06kmxtLqchul9DnpgJEH5QoRk7xNjj+RkGUjaV3zBjDoGu0NF
	 wtkfloNkGGORw==
From: netdev-bot+sinfo@kernel.org
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
 Liu Haijun <haijun.liu@mediatek.com>,
 Ricardo Martinez <ricardo.martinez@linux.intel.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Philipp Stanner <pstanner@redhat.com>,
 Krzysztof =?utf-8?q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: wwan: t7xx: Do not call pcim_enable_device() on
 every reinit
Date: Mon, 30 Nov 2026 23:00:15 +0000
Message-ID: <179607961557.3305.12217537615982387457@kernel.org>
In-Reply-To: <20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae>
References: <20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae>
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
