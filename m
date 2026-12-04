Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374984;
	b=sHTWlVZ4liuiaPle+679aCHKH4Eu8p1neQYpSH4pCR2mDH9ueL7NXk+E12ZFrnqDLASr
	 AW7G54f/JFa8nWG84xa2GiLdBSsGyZkKPIV7sh5NfKph0tk1kHlyPBFi6zXDtlT946xpz
	 HLSBhlv1H/ljgnb1Bag0ZSJOMgGVLW6Lfh7eaTTSC+oPeEUbArNB5soqagLyr9iJQyT6v
	 4UqifxLU/FDcK/vejAmPsRA7AeTY+Yc9NbnACRyTr3SPqfTlwD0FLmBRz1Xe27LQus9U1
	 233tnrSv7Ovbq6fbrtt3DQSrJi6wuETFjkJR1z35vsKWAWzlNfBGYtbmBhL2xfMe7yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=i37BLhTyNtcriaQZ5PX7tza3Rx+tTQXcGtKTtMJ9/55vUJg4guWMSI5U8qiFDpLQFYIi
	 DNii2SoCb0JU/LEOVi0KVOliVjnKVbG7GA5QJCaN4bIrggT+lZMmSFmBDCU/1e713YIL1
	 WggFV2D8qxEZ89poKzc263fDffry+R9hgYPfi9Qes47WgX6UKYPF6P3pDZlz+qrGqn4ju
	 xCT45uc7Flk6fI8VRpeOcfyQa3q8IB5BUzaXXzvFUWufMAw2nga9lxZ8PvU2u7+tOd+qn
	 I7B5Cn+zvIi4yrXEgRzljQ1aUuZbXv5STt8UIB0w3WcNDJbphwIEb/y2maqrUPkkPRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xx+Q/2Yn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847EB606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 09:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xx+Q/2Yn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C5C61F000C2;
	Fri,  4 Dec 2026 09:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796374984;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xx+Q/2Yn1CD4rGlTGovZ84+15qBB4AVzD/l1oc4+LUFx5dDRoO09q/awCuNPuKe/6
	 YBMvFVkHv515IV2FTOAdGptWVkUEMzOlCePEpuwrAbg1y4K/lhMDBQ1N915X+2c8d8
	 VwXGEld4+HWNonBflWsYF/iQwyp7QzANXFWpuPZeIQYS4U43vuM+hKnqi1GyXFJNeh
	 Y9eGaOnRDICKrit8/y70QIUtSLWss7Bbv9vEjjciTvwsyryPFvxT4+Rx+ZVMx3M+7Y
	 IUX3++HMnznU8McwehTfcswJkFq342UBpQptvpk9XuiJiekWytI3D/PIeNISMbV0YO
	 PdAjs7Ln7OXkw==
From: netdev-bot+sinfo@kernel.org
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>,
 Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH v1 net-next 00/10] tcp: Introduce Generic PLB.
Date: Fri, 04 Dec 2026 09:03:02 +0000
Message-ID: <179637498290.3305.10993390163216673188@kernel.org>
In-Reply-To: <20261204085551.1518105-1-kuniyu@google.com>
References: <20261204085551.1518105-1-kuniyu@google.com>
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
