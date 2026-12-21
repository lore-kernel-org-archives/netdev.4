Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839748;
	b=bpfnXDexIEpW6c/f+KCiomMrPxy9BwfLJxkYb32TAxZPn3zqbT7PL9U9A9+rS/b3hor+
	 Kuj5T53kVNe02mVE5c9nHCjRPHFjfEWBFGsghcDKPpGS9n4jJmvr4k36PCVjlGyp7IZkb
	 26dPhYNhA6ukRE3CvY5jXjjdtEAchPHuIv8Bw4FenDmndDqXy+PqHbueF2n/6mCkyZJJH
	 ekffOLB7MCDTaDzMcsQtDlGEQ2dz+CxhgC0G9d0s+paiQV/w828KOeTXNiSQU9sPnfclc
	 WXo3cUe2kg3p4sZtafhIpF2P550aGxkONUlQhZPO6hOm8xQRfwOmZmq5yxT0VIlt8Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=J8VHIQGzoH+clYT2zi079xYhqH/w7B6tVA8MLIThbsRIT4rT30slYzc5IhCp8ygtJKah
	 3mo4l3olq4mlfcajmREpvkLGMtsfyW7TIa81MLXcxpA7a6e9MElUg1cab7g3IuKkG4FTn
	 q8OMlEEzsDjp5Z6ATRl+cirxlLCIYV5nSWPmiSpB+s1KcprTFvGbiQSHvgi6zDscbcKVJ
	 /f97Yif5lnVlb3FHTxmZwkfzlaWLZm1AxHOKs0Ctg2G5T1kZ9UvYuTjUrHTWA1s5Jt/uD
	 Bvbch9SSSd9LWgiuVxkwXOYrvx+99TrPb5pz7AZo6YA6C7MBgGvIUZBeJ7wi2Dvqu1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LI/wmvrd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE66E606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LI/wmvrd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BCC31F000DA;
	Mon, 21 Dec 2026 07:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839748;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LI/wmvrdT/E3cYjgSj12PcCviBq2jqYSa9xJXm3Yqgl7GJ3F802Gd17yVAjSHxrib
	 o4Jg1JiId8DGdKCOKPg7mjdPEy0sSU4bX2jjHg3Y8PTKzNV2lq2BxhsXa15/FXm0nk
	 mjhpLl4BRBdbAJZw70fSA9C1RFPvCI4kCuZ3nujMBI8pLLRKIQuh/Tx/dTFzTECS2g
	 tdVUhrq4zAFRMtzJhnLVfZN7MKXyUCkvOiiaNF+PYunW0WG6PZLsZk4s8VmS0+fOdV
	 /OeUkaJXAvplZBgjXDZJUibNkph22tHTIwwEiz7TuVm9vjtP5Uf0qx5yWaOreaVKqq
	 9ZxIxR0qHLpMA==
From: netdev-bot+sinfo@kernel.org
To: Jacky Chou <jacky_chou@aspeedtech.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Joel Stanley <joel@jms.id.au>, netdev@vger.kernel.org
Subject: 
 Re: [PATCH] net: ftgmac100: Fix use-after-free of NC-SI device on remove
Date: Mon, 21 Dec 2026 07:55:47 +0000
Message-ID: <179783974771.382735.1928853234756005684@kernel.org>
In-Reply-To: <20261221-b4-fix-ftgmac100-ncsi-remove-uaf-v1-1-a69b2dd513b0@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-ncsi-remove-uaf-v1-1-a69b2dd513b0@aspeedtech.com>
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
