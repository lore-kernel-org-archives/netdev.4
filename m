Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610914;
	b=CskYdiacsOJpVBV7HOsCvK7uWS3ej8vcCyvu+oJpDqxlmCTqVLQ6BTMDftNYq1nhkxTb
	 vxOqsDIv2K0U9/gYeJnUwAdejrUhx5NHoHOIrqXVRxXw3p0GrOEdftPP3zZvzicpkv5yI
	 6QmNBA3jqcfzZ1aPyNsfXqN4oaF873RId7lplaYtJhZEBvCK1oSSSl/8cWokT6IRVvqUt
	 OAXRBkYzkgXkR7zVMHU1DyFfm6D67VzGiJ0qXtfxkxgY16AbsjHn2jsXHAdcrHnEkFger
	 c0q1CDu2hkjwohAMzmRmVQlju3pp+UYyuhKMFO27ZvYRnB5pO8JI1Oix7pvd8AmGoLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610914;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=jnLM4xVaDyM9jXxArbEdGdb818n1vnumsPEPi0UMblb+EZ6DN95qeEZfMmZ7oHBz28Rf
	 Ac+zJ7oGD+jOv1GAnzJZfqFKgYcdQchmAI9jWvRw1ikkQnhDx1VAw2hYldAOxPRljaSPP
	 BTRpTow0N0csEZQ3Iwbk8fN0oodRAstMT2nOtSx/AtHzpkmgj3WAj507dfVMh/wX7VbVV
	 1TdGyFKPte6HErDwV4GVGkK9O06vGFmnh8CQYtLPnPkMQgTmbu7vTb8TL9/2KZUEkW35z
	 XKZLveuQrch3PWRgzxU+Fm+kJOjlRFD2GAw+YSOKU7jzDj8exUivRV7uFHE6H12IwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSSQqYtN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE971606A33C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSSQqYtN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D14B1F000DB;
	Fri, 18 Dec 2026 16:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610914;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eSSQqYtNyMl2wTdUjBxLRpPY7xJL5LN17ttSbcHGAUfXTUnpE6T8xVTAIzP1ilUjj
	 5xNT2Ei+zzsnYi9DnYus+c4ZrqB5wCbDYVwYhfThZ34HlPA5qPLfvOxEmbDIeUglYo
	 fRt0hKjSGsLsmKQFVA0+f5A6ViVMijHacqCCCOxQWl+5aMPAhyFDUlZpm+85pvcO3O
	 kzIn+XQQVFKtoVbRfg6MHLpBFjrwAgDKlVaxVhnBmdRuchhB/SV4ixIsfxTxYT7sqW
	 knaJu/2CvluOLuOpSLM2WeEi6q2ihFL7B+5j1kqZ43FF1yamkvNHZkLUWZ0HijiniJ
	 q0PEd3NT2rL4w==
From: netdev-bot+sinfo@kernel.org
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] dpaa_eth: unmap the last mapped buffer on
 skb_to_sg_fd() error
Date: Fri, 18 Dec 2026 16:21:53 +0000
Message-ID: <179761091358.382735.3629581070616433898@kernel.org>
In-Reply-To: <20261218100524.67822-1-fourier.thomas@gmail.com>
References: <20261218100524.67822-1-fourier.thomas@gmail.com>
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
