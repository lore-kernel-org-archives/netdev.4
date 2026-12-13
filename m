Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158314;
	b=mbJlQIz1zP3ZCxt2L+bqSMoJH2coll2hSr1nRk0iSC8x+IIfGzNhygGi+iZVUvVW+5f1
	 RCzGkSfieZ2+MEnngqrVTfu90nMs9m5PCMmF3ysDevH39e/wMjV58vdyKgindDnRQnXr/
	 NMtL24bONT0IiNuMyPoLQijebl//1AywMimlec2jjx6PHNFVxTInTy/T58R1tPTZct6+/
	 LMHJvFUu9EX/yoDRgrqpEAfsOyEwDCnEawoeeuIdQzyDK9XEHKoBLKfVGoyNp5Uh82rOW
	 ENRBDpZq0ZwqS0fFeLA2iHxDvcBZPetpmIBrxGHAPuBdX8ybORvCogj/dDIZ4ra28Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=yLYyItNVhB4TLAEZZxn/ynI0iH3R45TebetoRqvGT5MNOYxznLPlRH914iHhoWavmSa5
	 8dhJ9AgvVdQ0cFzXlNWUKEt2Jc3QF1tN9bfCfdJO30oGfKb7+rB7reju/7LwTLe18LynR
	 GJceuNMyH6SyKYaVUwXfAx/hdrio7ZIVVKYFTGBGsiLnd8t5OvbwSQVtv+R//5RKsEyNO
	 xaoAdlTDWM3ToUnPPOGgO+FY2PZr/g8ce26uB4e1FNFclKFnRu4rDWpN9kk8Jo+LXFv90
	 bd9FmBWtDbS6hdZyuHv+MRN6ybDG0vI8yMA8VgUo939rW87RLyX35foz3d5fyelSMzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpDJRwW0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16078606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpDJRwW0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224021F00936;
	Sun, 13 Dec 2026 10:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158313;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cpDJRwW0cWTpIhqop7/n9IEAquabdfk71POFvHgyKI77CgyL2OkWHpGABAvfDElf7
	 cLft7HQtfkgtK7otR3KKRt4glKJTlbY+qhOj1o/H8Vf+gcItgPplUJ2nlybtuS4Z0K
	 cAMSb/BnKM6HDCbficjgm7ESkD5yVBReh0OV/YDzCKuMhCCxdRBcjvkbpdfdhVDvfx
	 bdwCtL1BUQ1Cmwbgb3OKuCAx37wS34EposCTbfd+fMrT9nB7AgoSc+GBcLtpZB1c9P
	 JoGYwsgCeMiRmvUMHx3602Cx3aKV10IMkIgrUA6uGT/SJ8fTzaaEzEgz2KGLrwp1K/
	 k/vj5Pg7BkCRQ==
From: netdev-bot+sinfo@kernel.org
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shannon Nelson <sln@onemain.com>, Allen Hubbe <allenbh@pensando.io>,
 netdev@vger.kernel.org
Subject: Re: [PATCH] ionic: clean up NAPI for hardware timestamp queues
Date: Sun, 13 Dec 2026 10:38:32 +0000
Message-ID: <179715831264.3294.175764732116433388@kernel.org>
In-Reply-To: <20261213103217.2087141-1-202635561@mail.sdu.edu.cn>
References: <20261213103217.2087141-1-202635561@mail.sdu.edu.cn>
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
