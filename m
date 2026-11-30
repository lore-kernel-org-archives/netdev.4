Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079625;
	b=J2JlhU5u5CdGk9MdXu+adDgKaK9Z0I6J2pNYtrzU1M6am+KBzwNSJGzm4+fqcf5XMery
	 /1kCvoTDIXfCQXkSs3O47e6xa3jDlPEMpXYMa+7a3Sra/qSBq8Ub7PMCpVBmo0H8SzOsf
	 x9KMqMA40WLv2iaELFVd/MGJxfEscGGEBpl6YPP9WOfBXXcgYFhFoYMbAbcZBMDxqffPB
	 vk3NgcsmxXksOkCdRkpaR3YEkk3r02PiyCN8nf1h2nZKaITuvWCIJzYGXWw+o+vEQ6GDc
	 XMgEFUDeQs592re5yO6qpbURPvOjQrNIj1ayVW9Q3gw89Qvk7OdM3d8MWmY6yhHIhbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=fArRHerRCuoNkuyiQgvjxRYWFtgSE4+HuUiSfHpuBZ++tzY9HcUIu5SmaSMSi5OS7e8k
	 hB9Ii0qTmDnBwSCFZz5/p56XtBbptZfJVQ7FxqemerkJE1RTX67ts+kBQcqcJTdGouSmd
	 AEK1kKTNgAK8H/T7UyBd08CBTMTSGN2wuQNKKTdVEZGqASAUuoj0P5bnCZFjSWo3QOo2M
	 3QGF7yA3+YePOqwfhwJgUaHr2Rl6Dmcf3PES0s1yM8gHerU8VU5bLNUSaiHyRjEI24VJP
	 MudODvdFAsRf8laEMV0EIlmfku1CYWSJnIH4F85FdZh39C2vUikRSrQBBGVe1ZBXo1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3GPtzaf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF05606A31A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3GPtzaf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F92D1F000C1;
	Mon, 30 Nov 2026 23:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079625;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o3GPtzafvmkfQU2vteitTgLAq3G2lQ2LbRZr+SPbDqcbxA8qd0sXAiTO6llBS//lt
	 Bqcg2tdSM22xqLLz/QCA042EgYOtn3zf6lkZCBj2U3jtZOskrp6iKx2npArtoOF5xX
	 H7CnbR4JDTOOuQlC8FenOeVecd+0ENg/elEvqJlTnc7MH/qLFiq8qaLi+NnVzC4x9g
	 3/hjNKxIbNNSbpYSLyWfcM0SvZLBdMCRR+krUhvzVwXdcYKdmW02TexLAVW76P1pA6
	 y8vKp5dA3jwgNbzDG+r4BYKQjL/muOofDxWm+/yH7OZ38Rwv1umgkMbktdGz27SIhw
	 9xuRobGKkKbMw==
From: netdev-bot+sinfo@kernel.org
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Hartley Sweeten <hsweeten@visionengravers.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Guenter Roeck <linux@roeck-us.net>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, Jeff Garzik <jeff@garzik.org>,
 Lennert Buytenhek <buytenh@wantstofly.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Vinod Koul <vkoul@kernel.org>, Nikita Shubin <nikita.shubin@maquefel.me>,
 Arnd Bergmann <arnd@arndb.de>, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: cirrus: ep93xx: fix the probe error path
Date: Mon, 30 Nov 2026 23:00:23 +0000
Message-ID: <179607962393.3305.12357014413037826943@kernel.org>
In-Reply-To: <20261201-s2p-v04-v1-1-23946f9466c9@mbzuai.ac.ae>
References: <20261201-s2p-v04-v1-1-23946f9466c9@mbzuai.ac.ae>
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
