Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387839;
	b=fLF4jqp+ypMYUqpBskSurmELF2qi93esa5S2UYMKbWVKnW+41a6eVTxX0Vs0YRRvkvRD
	 5Lgcb34CAXfRtkaN6O6oZ4aaJ4T6eGRYvftlo3lqhEMG2OJpDxVCGF5v98QTbX+OS2yh4
	 R6kWUZuSdBjD+VpFUxS2+urxUfo/GEVE1ModQSuh8eqDGdgJeAq8vDZuBt9Uz4iyBnba9
	 CbSOwe3iYeTAYzvWRYI3Wqu58i7JYNKigRJyqmXLkEAjiJ5ZKOjRNGX6TOwv89Kb95WVn
	 eAb/58EUifOqlI3AmosS995xRhgZ5yt6YOSARJNhFzZ7vkf8Xvx+4K5/A6bgZUh9XmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=SjelLcnkVKGOl4KMfoRD19CT021bnJl6/qk6NZd3H8uppfY43Pg8PcRU3q3ko1rqArlw
	 e7EKW6mMagpqPncIhFv2kxNInrwvylZOxlmJjrqxdIscQyPLqutrbtXj+SnnevnXUpe/J
	 L6oo7SWtv5PQE2waPnYUcNdTuBachIaf9aAwBgsTPKDqr+WB7OPugzGpQYWHJh4za2Lfj
	 DjTaV4M5kDkEdNJVHyCHGOkQ/JDFJ/oGOF5DtQ5X+V/pX8HJ0mDzM2ATINivnU0ElukCK
	 hATpScSF0aQegjIQaQKAwBEozx6nk/DvMOa6LjGXoRXwo4V2zJiaz8d8J4NnV0VBPww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NucSqN0u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20455606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NucSqN0u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DC951F00931;
	Fri,  4 Dec 2026 12:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387838;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NucSqN0urodGpDD9YkPdfSla3itLxkRAGVJ2tGKUYbeX6U8gfCK4ivpBOgOvb+sLF
	 jdzHGLpTosFwmXyK+/MHm9RCa2M74btMa4m0c4SZGYFBDDVpSB38XhBwMIYcr0iG9V
	 EC9V9DUbrx5rwipfjyg0tjs8qJaGa2gAyPC2+Qs+s4V1joKZNtCtTiK1KyCBaBUL6z
	 s8e9PIByP/Loehm2BxGLEal6qZYfiBpeAqleSPKeDzDbC/Pzzw+ireH6/FxdSPmsbH
	 bbQMqv9dF4pBwKxUDEMz4uvqgIWxgEKELpzaqlszbhv6qxnEkQZpBa1YgIcglaE7if
	 uDd8DcJ1hxeOg==
From: netdev-bot+sinfo@kernel.org
To: Daniel Machon <daniel.machon@microchip.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Steen Hegelund <Steen.Hegelund@microchip.com>, UNGLinuxDriver@microchip.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Kees Cook <kees+treewide@kernel.org>
Subject: Re: [PATCH net-next] net: sparx5/lan969x: hold mact_lock while using
 a MAC table entry
Date: Fri, 04 Dec 2026 12:37:17 +0000
Message-ID: <179638783768.3305.5743915267181279892@kernel.org>
In-Reply-To: <20261204-sparx5-mact-entry-lock-v1-1-2a438292ba56@microchip.com>
References: <20261204-sparx5-mact-entry-lock-v1-1-2a438292ba56@microchip.com>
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
