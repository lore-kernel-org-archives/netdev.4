Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830157;
	b=pvBHXaJXcc0m0hxBSorgm82Fq8diOtm2HIezALWhlHkX8SkH2oRmMxHmnawJ7nBa1tB5
	 TSDNFkMDNDRMrMd9ceSj2sHd8KSL9UNHahHVBptKUPllEZo06PGsMMkhA4lkw8OZddkAf
	 ptPBDJCBpa/eburZ2JCHke93m+UBiPIIFdSzSxEwDa0eBZCox14nOxonJAtxnFkd9pCrS
	 RRIMZ6JeO5L+JaKnVQ5kxBnPgH4thrn6EDdGnTEnuUJTD5s9Zn4J2gKKLGkWytXwXKGSz
	 FGwwa0BF46iX7Pz9bSDYx3K4d+oYxwc6nw73GcRr17SV/dJ1zrfDUUHr8FOvyEvOBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=EciGnP5FpLdWzZlv+MmkHYhXLruwryg+CrsUMalhC6cjN1xy9eJGJ69RB8i0bNMfqXro
	 B1LiHj7G9CUPGCw/dqcDUnOtV/Bo7YZxQKaM3uxOgEkFO9SwNC9lWdEGIAjtXmlsOBY3h
	 K5BSlcMKGxfKHg9poYyUmsVXEaLd3WrWEkperhw2TpLjA62iDba3CMFA6abXKu93k/OKy
	 OV8s1V+jcIAbIF6AgW5KcLs3h9NB3eey397jSATx/r/kCBbAo0PKlJqGpDBuJOEi0eru6
	 K5HnPctlnMqU4KDz/1/brtFoNpWAMwBX5znEgDjw2E9ws6oYAxMTj+z2ehPFFNH71Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMQ69qcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2528F606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMQ69qcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8821F000D9;
	Mon, 21 Dec 2026 05:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797830156;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EMQ69qcHRjXg6abQSYOTBHbHifv0XJOCkMyWesz7Mz3ppyMieFQd9co+x2fIOtrKY
	 j3zQ1YyINDJcJacrFaKxg6XsN/umEV73SnJcVGFZDQlBVKPxsRWkisw0Yf2E2LkStH
	 bPVwODOxUn7JjPOrbdB+L1yFRBqLp7xzaO0rtT2UUeUhXmUqEUgNxwERh77cbgmoUd
	 yF1E0HmW/R+aO80H961EwFXR7wm62xBUri+THUMYY45igBe7f8jaKT88xRT7IYsetK
	 q2wQKihZFhYOVdGeWUd3K75DVwcLUsXpMxYuJ4yQEpELWcq6bD+AY6Xebv0JayhSLK
	 9HujMXsRru3Sg==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Russell King <linux@armlinux.org.uk>,
 Marcin Wojtas <marcin.s.wojtas@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH] net: mvpp2: read back MVPP22_TAI_TCFCR0 before
 ptp_read_system_postts()
Date: Mon, 21 Dec 2026 05:15:55 +0000
Message-ID: <179783015598.382735.14316004264080513727@kernel.org>
In-Reply-To: <179782992659.3852368.2484438268951692411@otcaix.iscas.ac.cn>
References: <179782992659.3852368.2484438268951692411@otcaix.iscas.ac.cn>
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
