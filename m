Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312560;
	b=ofUs3Ke0AK+rxWWQW2ElL70SYxDvW9OmgHtWyLl9Xtebbhs00RslUUhTWciHZKwTSf7t
	 mMThqBoykjQO9ov3Q/H4unubtG6NcvDfhV/Cf31lqhsdGCOio9pUccCG3ebq1oM1TWsmb
	 gwnNhB2wUMKD/a49wTgei0YHNyC2IgAnYYlY58yrMbGaNxY4l8VPHiHaZMjm7CBuaP4Ur
	 +excDsdg6AOB6eqVZcNUCa/XBVUnanAgeFkR0+Utmojxr/Ud3E38z/OQjUVBx3Il7y85S
	 twuYAcCUqdfz6vVVNTKjbqBZT1ZB5oDmWMv4bw9D5RK4xVCYJM6mQmdzaOxGxIB7zVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=VdAu3PhaDfmEMwGM41Vgz6tjBjjNS4gcb+xTuQgr2l6906VPI+X1M93YrR5lAKZnhZeY
	 ZUrOInsIwcpSIKw91TldVXJD6wNyNDAs32fYYWe4QUXNgJj815jP2V7VbUZzMygEWGoc4
	 hxA56FxyOqngDt/lKb6ViX9ROTorRab8Pr62GiXkXLXxZd90LFO/IyJRGLPToFESW2X4a
	 rL8pxqgqQgXU9iYqo2T1UQDCqVABo8MT3VSzQbeGZ6osmQk+t5WnmdBSOBlhFSUEcSlkC
	 Ny3veoajwVFO+T4coB4g88CXy4LaKxNdDUc6GOLjUrekYtt5qKCWz65/HAAweXcjPxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMHm3ahn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993ED606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMHm3ahn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC4BE1F000DA;
	Sat, 26 Dec 2026 19:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798312560;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RMHm3ahn2AZbGBu/dRQJlICRs1gY+XbEbDFF8mI73SF0DOUc4PVnnK0FuPvQ04DNY
	 o8+/bXNscxm6FXdL8xgGML3Os39JzgW70HIInBrl/eDtjsjcRdQ9r+YPjVQxDh+w7G
	 cgpKYfixRxPWf28V5TYm4mYYXTJZAdF7cfTOeV+dMTKPZmIUyIcp4ntG07runUFX6H
	 tDB7i0YVcW9Wvbx3Vnz6GduoVaaLwCpOflJugyox678ldjEpVPFxcOoYXxevO+gCvF
	 avvmrI4f2Mo99QwbFXvmbzPoojmE35XlcQyXH4fHB30F+tyk+nZI2zCTc+kU44Yg7I
	 b9hQJ5W8cb2Hg==
From: netdev-bot+sinfo@kernel.org
To: Albu Victor-Marian <albu.victor.m@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, "Martin K . Petersen" <mkp@kernel.org>
Subject: Re: [PATCH net-next] net: natsemi: handle closing a suspended device
 in netdev_close()
Date: Sat, 26 Dec 2026 19:15:59 +0000
Message-ID: <179831255951.3287.7048956422279699445@kernel.org>
In-Reply-To: <20261226191008.298169-1-albu.victor.m@gmail.com>
References: <20261226191008.298169-1-albu.victor.m@gmail.com>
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
