Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493773;
	b=QYVOUsvIBtImjYqG1krvZ5HAe6Ey+fr6FgZJmNgUHBD8hHgXyvogKW1UySDuBG9hGxcP
	 jbZndk2Zl+tYCpKLxdKobYIKQTz/Erubk3oH/UKc8+bRKRSbLkOLW5joLj0K/8xXoKuOq
	 cIn7iqkphhnyHJLCwH58R03aER+C9CBjBKCOHqLRbM2kIiRn2KHYvaGbUuAHzf8v88PPR
	 qNd1FWuNFISp7iQh5A9D5nGa4mDhum1SkeA37Mla+xehry4cgvCSYpPxyuzBohTr4t945
	 UXaKEmVGfBM3iz+cjloJm21bsOYzKplC+rZ32SZcPQPCfZ5fLugRe/XXSg7zpBG9+9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=D9yxxOCk85IexgjHhgD1AquAe+/+jW1QufJNOmTJyyM1aYg+z51Jr0xVAarGSRvao5l7
	 ciWs0R4ccC3H3pkTb4WQ5AnqhZ3BIJIU7H2ydxLDJez5e2bgwKwI/FkBiKug9YNOQdkFi
	 BOQtvp9wRwKy9beOf660z8nC3lkYjfZbpIWw3+BgbS1cU0gZUNOGFKPXRa5V0ea8XgeIt
	 CqGVnZXJ7jnDWUlrxoVQQmkw/KGDbAaUqI2k8Kpk5sM3epwm7qrzai0vkvPYEzebuje+K
	 wHZifbXzprIR5XtRkDNeWTI9gWyjGxYeXbglbFR0MgYewGv0lw+8novYLl3kswVkwRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frInJqs9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BEC606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 18:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frInJqs9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28561F0092B;
	Sat,  5 Dec 2026 18:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796493773;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=frInJqs9oDht2GkZ1ctZzv56SGGrzoYF2d6GNOYykm+hTTcWey6oRyNefro43jAeF
	 E4Znp7xAcqaDnZUZH6UoyN3aOMM/C/wQjkJMixtqjVTdER82EPHCWKpvigGnZhXbDi
	 Lwcdp8kCSD0BEOAKqHi51cg74JDpmEN/arcQU1eCmIttnQ9R53WGuKCNfPBMwQo+bb
	 NyvUEkUXHrSwcUHDMK5/w4+7kkiqSGU5MM6BCDemaeHcJfZ6zFMYGb5A7SyJIsNXc+
	 bBVaOqPQS4K4qAwu6mrJgJbUhbkQ4MZu9m5s0PGV0QgORCiJWdcmw0dBeQm+03LH/x
	 Q5gvF7C2yyIDg==
From: netdev-bot+sinfo@kernel.org
To: Muhammed Sariyildiz <asiyee994@gmail.com>
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, nic_swsd@realtek.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Subject: 
 Re: [PATCH net] r8169: handle PHY read errors in RTL8168H/RTL8117 setup
Date: Sat, 05 Dec 2026 18:02:52 +0000
Message-ID: <179649377243.3305.8942932924127629387@kernel.org>
In-Reply-To: <20261205175625.24461-1-asiyee994@gmail.com>
References: <20261205175625.24461-1-asiyee994@gmail.com>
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
