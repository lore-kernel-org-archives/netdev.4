Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304990;
	b=vyk5P2jjxjjVRKPrU42xjB4yqU36z9J4hCkZJMkGJFEpErVHp4TEuQ+dJmMI5++z8bgb
	 zWoifHhhqNdWRPdMSQXXRS07gOq4zOB3B4D16a7clkARhjiUkjbY4XY1nu6shRaBAhven
	 VVnnxfU11kp8qZkUDCO/PIH2iOs44ID7zpVuO+28dd1mwnhKUT3ttuQgMhoaEXdZF/TNg
	 YzE3ETKM+S78Lyj8qWvIQvwzLYbPcFk8/ceb3e9VI4AgTiRi1LTIBFnU5wNMWGcUXfCxj
	 TNN8D7/dpe7Nd/GWuKGx7OGUmRhMiQ3rNowyKRf1TvY6v7+clYCuN5dpVltudNSkIDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=kUu3UXAlyDjVRS/S6mOzvC1VoZbWQuwBjnQD4mXLop0QAvV3JGfMtdZyqozsKNPqtW8Y
	 wkPLRpxzKdEAH/bDXGPu7jk+wjBuhpUyQlP/fGhumIXbrd/CO/qNjm86gw0SgFEJBot8/
	 KNmvx4nMl8hQW6T9JsgSrgJ6erscS5i/p4vT0XqAwa4+4lMlfH9p4SXc9CJ3Jk+vnwdyN
	 PgNf6wIvHkclR0KphB+hyoSZu2O+vw3urbDOtFehKBvL4nYlslN5wRvV0FRnIRZbGqRBs
	 ArWlevWfch1kUrvOcDtwET+jdLL5lV0WjeHGEX8ZO+CLCSqPZT+mtG08Fl/tTWFHvHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIrR2SIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0AE606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 17:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIrR2SIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E3A1F000D9;
	Sat, 26 Dec 2026 17:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798304990;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hIrR2SISsp6+a2HzjrV9C5FTOnPoxd+3S7GyEh+a9HvP8A920ZkSgx674cHw4BfbL
	 e0fIznCXmZV8WDS3NOhVGRhiTrm86xhDzGnQAk8b2IVLEsJuuulHnxjfO5DUZ5drsf
	 NHVC+YOR9EVicgNxxTE/nybZ3b60ZXHrvCDYLapqeLKPPxV4qGEe4nkgbgK5VLTvqV
	 hrKnbl9UthC7QrQBGv9/s1hETfJNVwxH63WiynufmB9z/0ETp4a+Pk8O4zJRf259Vx
	 R7dRzDNH702sBPjvcw53Lh8XsAYDsLR0hEoFcDfZMLj33xghOX9wibexGaG9YbUN19
	 D08tHe7B0xWbA==
From: netdev-bot+sinfo@kernel.org
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: netdev@vger.kernel.org, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: 
 Re: [PATCH net] net: wwan: iosm: Fix busy loop in devlink read on a signal
Date: Sat, 26 Dec 2026 17:09:49 +0000
Message-ID: <179830498943.3287.3124437424720612465@kernel.org>
In-Reply-To: <20261226170510.3240-1-sinha.aryan03@gmail.com>
References: <20261226170510.3240-1-sinha.aryan03@gmail.com>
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
