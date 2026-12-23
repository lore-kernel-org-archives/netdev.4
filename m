Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037375;
	b=NEGTykfnX/ztH1j2nOFnttVNiaGnNPRinCG//zz47fjgplWIlSpIqQQU0iRoYf9rX0CH
	 BnIVpMuoVvzvLfXdIOLgif7/TprXXHUkJFkD/y8BTNeSb4HF2NcNHbRmCdZuFT5/U4YkE
	 v12dKtGs1d6rTqI517d3xaiD/7qF7kC3DXTEKyM82wZL7u4YPs8N9lrc0wFr8QYJFprFY
	 oun0aqGFqfbhf2I+HFOp2aZcg8t21U54bhHc1HvtNoX/4CNWJ561BLzvEpgtDQkEP43Go
	 QFoe3AXPWd9GeWNuM4SavDP4niLx6hvm/W7QcnIyn4FbhHUvunUvNwLWmJrE6oPrVAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=JyhwoPkaoZL1MHvFqS1q/W4+cSjJPe2S7LUOjSxezB2eHTnzulKz2MZ2UgP7RHdhnGqV
	 sMfhQmsWxQQEQguSKZj3+SjhlNvdHZsM46IH3V4SCHIqETQChTWgFvyMPYRAiax7QYAtA
	 VTTHLBvg9wBPpwwgnVfFas22jxR8A0reWt6fcL52wSDx+m5ZeJRZKTNr7XfsWW68f2D9k
	 9TfkIge8xdm9CsrxOga+Onswhls9avKO1oUTRXYXr9SSrI/4vcAZm2Wp5S3kA4qDx+Txw
	 DIqoHp9rUVxjlhel+CndeLPvTpf9z3TRQptKb9BxrbxL+prCr0B7Jrf9K/WIodONXjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mzk1MR3A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29753606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 14:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mzk1MR3A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A297D1F000D9;
	Wed, 23 Dec 2026 14:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037375;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mzk1MR3Ag2qppdl/udGswVphL33KTUvjQ/9xg0HjsUzx49+IdesbfBxqGhpPtz1Xk
	 prYupDbSSrRGC3vBlJrh8sN9s4W+SkcDOJtI7Byoj5HPOh4vT6V6z7p5wy5qfRmGxd
	 Q1he+HdNroTkz8dvFUHQY0StNZjqy4MDTgZRZENDcAlPBaIkEyJrG1vVm3cZmhjfBX
	 ak2LOlxlQGgBVxaGyxvdVRgK4VB/uRIzFaFhhdEzI4kLlIc+7tfCn69RNnzA2hXDP3
	 R+7gZ9OAawOfKkcrF8RNNTrXOaKe4cP4E9I1xIp/Tm7+/X1URw4JBO9SIv1Z162umB
	 otwyTkR4GKyRw==
From: netdev-bot+sinfo@kernel.org
To: Roi Levi <roeilev321_@outlook.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] ethernet: enc28j60: fix overwrite of ETXND before
 retransmit during late collision
Date: Wed, 23 Dec 2026 14:49:34 +0000
Message-ID: <179803737421.3287.1674440283626406870@kernel.org>
In-Reply-To: <LV4PPF63A47B47A5E7466FD10429E73B96CDD27A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
References: <LV4PPF63A47B47A5E7466FD10429E73B96CDD27A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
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
