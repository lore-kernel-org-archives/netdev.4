Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004011;
	b=BC3S1xPjuxDCrEGTpVPlWm4yurjpGPGHQ/nRa8g6y2FEwlJRwFhr4brL9ehMvr7xyc9U
	 LK/jwq68kmFjwIxBvuNVGZzHrcATYhry2eaFf6di7csm7PB1HrGy369AbcwWUSEBkDGJE
	 4omtWAqFx8oUnLbGheEktVb7sxpKES18wiZOliZYK+r6L85HW3zVWv71iLJea3Aj4Cqwa
	 cptZzdLVkeP1NM9M4wUsp6GJPFLCQpuK0nGMHXPJWLy1Yrp75V2KeybG6G041Yr1g8c1j
	 UMe6m/CDOmgVbXdF9KNmXpUooqOU+UDqWxMtQINSw1NQsYJ/2vBp7ohvT7weHWYYinw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004011;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=OndRXrJSiknqvqMmUDynpeYgwWEfMgNTTOtUxIcaBl8n+WqGPYMSYWZdkauRdWulTeHB
	 KlU6Lws7bIZumiXjkWz1m4fKIRuNBv0iGt5YPCgegimnGpnQ19fVW/Pj12yNoTg2DSlQk
	 utXJ0Cg3ED3RrYB5I9t9dOfmfkHaCgg5VmErY3M09U9r0GHgQXcose7pxFrUWoH0DglnF
	 /VJTtW+hkvhFdfGurAXAsBSC7AEt2IPsTSBZXZcnDOmGNzjro4wo+6G95vj6OZ8wr3dDz
	 2PqREN0V+tG5l6uEHMuir+nWEiTXeoJNk0+bXVfQAMfhKBKQl6Pof6BijMwWjBjLDWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR2U4BWN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167DE606A33C
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR2U4BWN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0658B1F01562;
	Fri, 11 Dec 2026 15:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004010;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RR2U4BWNbl0SSvkWIZ+8t3uXcQhyus6B1jvkEPU2aHYUeKRXpbcl2r6qerWwXkric
	 RC/NFbm/09KZMz490dqnHKM7lxddec0wxVHIjloSRE+0C+Z+p0drIu0EUaYoiZR7j5
	 TFRdtKjmQt7m1lCfhq1Vsl3bNRTI7z5k/8UCe5dJ4GnY7rCPASkV8+NCFm98stGvvl
	 QbkAoTet4SUhTLBLIZMFUjAYnJByZVmMPF5xSbEgIeqw25VgfoT+14CqYScRCBcFuc
	 OJlXfhsN+1qAOW8Oyoaj5KQgeKYtne5vAke++rKmHSSeO4Mcxdz6cDIKKaVcc722my
	 SrxIbHN2qLndQ==
From: netdev-bot+sinfo@kernel.org
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
 Vladimir Oltean <vladimir.oltean@nxp.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: phylink: do not request link replay when stopped
Date: Fri, 11 Dec 2026 15:46:49 +0000
Message-ID: <179700400955.3307.3407189501863850071@kernel.org>
In-Reply-To: <20261211154449.32216-1-ansuelsmth@gmail.com>
References: <20261211154449.32216-1-ansuelsmth@gmail.com>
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
