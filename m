Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907436;
	b=ni9FwtYshEQTGU2v7e2unbAoOMvAAG7D5js+o++IRc378PydBsCcanjHnHuO44y7CUj2
	 Gvbr/3AMIVqnBsueNmc0Pmgl0tvUEmlYyNCdF7pBuZD6CO6kVUVb5tcKJt91B4nfaKNL9
	 Oj1eyvUcc/6FF1PcDCVisH8TMLQxQ4dL6IEOz7l76ZA+1pZWURyvTfoMubGKse9e59H2i
	 v8T9p+iwln9YcgBOrVFps+j4w04FEIzDAn0nywtFEijeCy5LJ0UzgrnrSh34XuhNomaBy
	 Fl5w/EdY6fWZ2+yQsrxjFyLS+xYl5RYxqqETPMSpa+xtnnxwYQZE0IaoVfLgRCIgDcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=Ak48TqTfmg7Y6va+EEAs6nzR7tZjeHm+BLkY7+tRs9Qk+764QrKK3pjcTRnZouI3+QNh
	 dGJ7gXDW/h1lb8fdOCrOykaFaLkRv/XdB5XOzQzgLAagPE8VZNi7CMef3EVWdU04U0xHu
	 tPyPKRoTjFEl7hTKvR+T5mzmI7gwGi34Vr4Bnm7Fru8vHYn6S76o9qrGmFUhlbO/6UxGs
	 eHov8qhegVgkhJ1dtay05+BTR4yHlr9pE3wHNRMzXTXXWmAA8n85btinZi28nS11b0t/v
	 2/mTW43jv+Hdmxpylh/J9dg1aL2pJywqMEoJ7w++Ex2aO2/DAGFTUdu+oMg66xg4Yug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeIDYzRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09EE606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeIDYzRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7801F00936;
	Thu, 10 Dec 2026 12:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907436;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TeIDYzRbltqhJUh3RcBXBug9MBtEMqEFIDZxdPRq7CTblpwpIUD/N8XjHTQZ/Ct38
	 jZFM71wpCoGiKJLPtnJoeYSKzehz5SSP9OMRKk+XfrEq+iTfN1yqy3ZaQZVaBs98iz
	 UBqvwoQROK4dB95nTRuEqdL2V4Nc/Iwmc/VZFtohrZp8+OSvuuV6HfG7UIeAhIhnGK
	 76km40eNTFLNFpKaIHwBfSJxhziNGRja0zZ++XfAxTqYd8cNQQuHzH1k07LksVzpiD
	 qe3Jfn5gkph9vl+Jr6IO6ky5A7v6NAVxxsUTokyAh4hLkYH28Pwylfak5Snx3HkfnP
	 GPyhA5wL+bXyg==
From: netdev-bot+sinfo@kernel.org
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
 Vladimir Oltean <vladimir.oltean@nxp.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: phylink: prevent PCS polling from restarting
 during stop
Date: Thu, 10 Dec 2026 12:57:15 +0000
Message-ID: <179690743519.3307.16503797873163065197@kernel.org>
In-Reply-To: <20261210125113.1109878-1-ansuelsmth@gmail.com>
References: <20261210125113.1109878-1-ansuelsmth@gmail.com>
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
