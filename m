Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529214;
	b=spvfwrMD8PQpnkInWf2XlvUngRzUhp0LUAGb2jNcTpZXgkCakMXybQMWcbACWkDBnRYU
	 uarOghAHJpGE9xbFNdKlOec7zo3ww+670qURTAztbpi+u6yBz4xTlKt0J/gyLGJFAkRew
	 Vlhc8Qf7RLnlRBDxxmcDIJM33/UIYWR62HHumIgIcEspGH1Yg0eQl2J6FlGKur3LTtRWS
	 dJHkhPdndBjpT6HNtC6Yia1LtvCi3NP6NiVYJPhY2UFH1Tm3q7k7YUzXSj2npMoaXJHMX
	 2DVFb2JGCZHMYZpInCQD9BCxo9wokWsMtdvEUP2ifpotGklN0i2tlEX2Ls23Rx2VMXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=HNHMvx704OB+jaqQ543Ye4U6/cq21a+kzHGk31guNyrC51UKnsromgxjg/G6TX5Eh43e
	 BvM6ck9wm6adUYNyKG9T7AO4f7T51258dQET7OdFXVYy5MdhalyjTfOxw6G1kDyJW8lre
	 qPpFXrb2UEn4XfyadEKYmENIp456Go3lR8ktPHTRe7jHhchrdKL89ZhmDDKikAfghpn7B
	 Rqu5RWpuBmjV+sixPk+jV5XcOeUEVwZpFrbM01bmE9aoi+oqGeFmtW7p3CeTSjavSjjyP
	 /PFCCbe+PZde+XtAkAtmeQO+fQCCA8AeW9wkctzqWT7t4xhvlUvv8FZ9x6R1jfqQ9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xvxok7Qf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B028D606A692
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xvxok7Qf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B687E1F000D9;
	Thu, 17 Dec 2026 17:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529214;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xvxok7QfnFaLamJv1DSMlrm4HqmF+1k9fpzU//YtnBpaHOI1MYpaAmtTgAuVUhqaj
	 pBn99ObHBrc/lawJmpxFZCnkZT9/DitjiJ/RCLGlGSRpAla9ayt2RfCYHUGWY40MTB
	 A5QjV+bA1StX3qMhihM259swf8Mj3O+DWuydjwvF6TvPoCJZNZ4cjU2jGsPNkpAFdh
	 Jr2q3YKgtaYrybd7B3AJWlPJ0eXTc7x7tLz8muSk5Endt42Z+9yWNWMKB3tV3gVuAq
	 oJNxoDF7sOClR1DD+tjzwvPt6jeNJAfQ4fqVcw8rlbG66PG6EQnQ6zmB7dAV623jlF
	 8fm/5Hp8FC6oA==
From: netdev-bot+sinfo@kernel.org
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>,
 Michael Walle <michael@walle.cc>, Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: Re: [PATCH net-next v5 0/7] net: phy: broadcom: Add cable test
 support for BCM54210E
Date: Thu, 17 Dec 2026 17:40:13 +0000
Message-ID: <179752921325.3303.668946694725543668@kernel.org>
In-Reply-To: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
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
