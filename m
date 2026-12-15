Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292966;
	b=r3st1WVt+2ceRaMyGQka2ZMsDlSkKbWD9TkV/eFLobj8UCeiiVetm95UyiotU0yGPzfZ
	 Kmqnq4PyEo54ZZbaRf01HgWpPIlUn32lqGkDZT5kD82usWus2C+XsuA7PQxhRRVKADdFx
	 AJA2fxjcXwgVnfLPBlmUBnliiRdRo064Oeqzsv8xus4VMAmfgTkfyK+W0ab4zrzOWNbbC
	 NW3Kv3Vws7Wwp6drdcFxu7Efa7uLUJzzAUMG3JXoyVxFKZOPlMZIgO8jpvmbtkOxYOTnQ
	 GpJ9YZZPHzraM3D6/3Jyn7Zd6YJHexiHiyt+8YbntbMJmWC0kI38n1OgMoDVDHCeLjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=It7B2c+QLqiDHLFBw1vlk47nQnNwPqR60vEMYQ78SuNqLBbYXnPcmzdDXoX0D6XCJui+
	 zcx2rpzU7DJmx/lufyBQzJVshKTN1DMRAS1XXhhUKNIvuiJMPC92lpBNp7erRDuHZ+7eU
	 rfsA9SvWmkqLUd59L6v6d438y8ffaXgJrYog4r41OhMVwbreKYRiNdFvmURMuz6bRbqil
	 LlgMWSJIxfaI/xTvmdSIyrIGAqZ3Om3uY3lq7gikT/xX+YPQ2D1CXIu59kEtx0yRw7KDt
	 zvlBmAw9rvLPnGNeJVz9JmztkXse9YZ3+o5tS44STfHvZxhJk4nuUG8znJHoxKS7KNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjm08Ko3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F20606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjm08Ko3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E425B1F00936;
	Tue, 15 Dec 2026 00:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292965;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jjm08Ko3puSfby2qXtOBZdu03Ckg8QzBPaHJynhjDnt7r4s4utgr4iIh20c//texZ
	 ICSzpBcE0eS+XeB88bJvF1NfTDOHjMmdxTt5yHctuLwjAQqvTnCRq9pCrhsvAcaU3Z
	 lqVcZWXfDruGQNlt16Gh1Bf6R8l5+4OG3jBhaEuvI4C9bPSZzXFshRZaqWXg4vuV0j
	 cwTWyBcHj/vl6RZVMbY5C0vCYJVi2gsv4l9zIOwqgnihFwP3FBEDGYwEjQB7zGjv7G
	 326AY5CCDvHKHtZ2HR8+TlbAGxXFP5sktbd1pWibAt/46JZMqmW2mR81CS3ebPWT/F
	 s6KnOPIV8QJ/A==
From: netdev-bot+sinfo@kernel.org
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>,
 Michael Walle <michael@walle.cc>, Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: Re: [PATCH net-next v4 0/7] net: phy: broadcom: Add cable test
 support for BCM54210E
Date: Tue, 15 Dec 2026 00:02:44 +0000
Message-ID: <179729296442.3294.5986723435392156237@kernel.org>
In-Reply-To: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
References: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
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
