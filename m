Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155310;
	b=1e3lZoB2eXRXekWCahETy53NTC/UelTi2LtkBH0GJZoOO7u330oj9F7XzQF8Ivk1x640
	 q1en+oDEyePQA1/7/fpUZYLbYYUDtanAq6wTN0beAYhUOeLJP9aMTLd1tvJIVyuHNDbSJ
	 LM4uQeVXCFkcglJ6AIs6NLL1FesKwkzGluzAoOj9z2aM5/LMMTcEFeAE95P8mpLJ3d7YI
	 XGgcMwwuUvc8JUH1IDx2ZlAE4KhfKcXGwAB3/vKeu0l5p4T6CZyQ4c1Vc9vDaKUePn+UB
	 MzWZvd46rrygJLRczuFvOpUPmStfQZDV05Ck90ITGpMjnU9WeBZozNWDk1FTzj2Yo1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=opjCNjYHTwC6SE4pOm9yKBTX1gzMNGH7gARSwdvcH92CwAVEaa6eX5AOKFRPsmJEaML4
	 HN3Sil6Mi2pQ2jJ7CIPgLpwTiGuD/4tWsttJ0pMD+6prp2Qu3FD+hCIamPAIRSI/1qtc5
	 ITTaZwffkvgENnpemjFu/C6eBZt3Dk9+7q7w0x4pAat+XOyogUBNKR9KwRuz5GgqR2IWS
	 v5V0rakW/3JmvQdV1GOfdxKrkBXphcUWeKYIIx4Jn+YKxaVpalixqUJQxaqJWvM901ULx
	 tlKJhqZnoE5EUhNZJcPLmWSxuDf0K5gdvnWGWEKJrFOygcsrtWWWeRjvjf8T4ekqc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHY41afE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11F8606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHY41afE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE02C1F01563;
	Sun, 13 Dec 2026 09:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155310;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DHY41afELoAQpGD8JLouvCXpQbuxjWWB8qtanJOh2RFBtOdpX71F34RGV7YD0UIpu
	 F3xQxVVOR6r5xjt4wx5akLXQFPccpnpTBMRKz0TP8+KtgfusqyX/fPXXC+hKgbburn
	 G8Y/KDGaip/n5Hd3meWJU9qjmz5cioKO51v6riSTlWLsZxdN+9ke+WCI/b3SpoSVRn
	 b9Ocu8cMV99DdqXCmJN8R7tOp/tCePwfmYS5jkkbYIcKLzIv6rUxZxcFtvr34Y+WcV
	 i4bya6OxP85z1U/CKTRiDEGtQroAprGYpaM4/lQxWUTkaaX/fCMk8/x5Nvt77lyjLa
	 654Fsr126WVGg==
From: netdev-bot+sinfo@kernel.org
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v8 0/6] net: dsa: motorcomm: Reject isolated
 redirect targets
Date: Sun, 13 Dec 2026 09:48:29 +0000
Message-ID: <179715530946.3294.3717138263965331606@kernel.org>
In-Reply-To: <20261213094446.1963274-1-mmyangfl@gmail.com>
References: <20261213094446.1963274-1-mmyangfl@gmail.com>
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
