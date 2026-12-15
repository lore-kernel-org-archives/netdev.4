Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301608;
	b=anyCZsPx3lHAm1vOagSyV6tbe3UdqBr29/GaHeiTFUPKKRtg5OoQXI26ggyAfDENi1Uq
	 kDCfvlfwrbuZiiHsQCFhPkq9cNqboBm9K1gRxVlJby1mYzn9Vn/83ZI+h1W7Gyswq68tg
	 9SG3ajB8X8nbwVQ1H63dEr99C2vG3qNk7je1wUPI3LN+yc8Bc13rvtlipgSvtE5LF2WrY
	 n5QaPPCeBdbF9y1bPZd9FzOoCP1yEufkGw1lueeBkdBNaQTs52OcbclN4sUv3CgP2xSDs
	 jNh5yuDP4IITMqhsA87QuamCcUSsJWdv5JVDZ5/csZxBLd5nUPyTebnqN35dYqMz8GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=AGzMrhhPee27A328mJMHLWB9paD/TyjUeXEcJiiIU4qZsCJi5qyLwMtpRCw3z8Jb19rD
	 SVmnbD/sbFiCzehHCg/O5ge+QzUaNefFFtet6nmgJyOzNR0sHfWt6wivspwQoDBRoaITz
	 30C0YRbCHcAOJn5GhdtclSrQwblRNdsIFTdxeXcDDEWSVI18DKDe1SKL3WXQgCSf4Nxd8
	 W568kVVmupeVgn7lGDsGN3tKqRk2s7pFHD4gUVWu3AkUBEjg9FD959ZTjlmB8pZu8rLM3
	 e6Ter/XBPx+J+bt/jalrE034QCva3RnHIt4MSV9tr4GoHawp6HGsUHzvhxZAt7G54bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7IAqRkg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D1E606A690
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7IAqRkg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0806A1F00936;
	Tue, 15 Dec 2026 02:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301607;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j7IAqRkgEv+4ANW8lMZcV9DxHWOuX5efJBaSz9mqJZTPRzUAV4ZJotfIcSEXDNT49
	 dqBZ+g258hVg87T/ya2V5wJrRDCYP2C8Spp6DRdDclw1SQrXyM00BpRpvCPLSlaRTD
	 sf8OQBAuVc0Nq+t7cdW9vpPmrqYVNpMLdYw2KL14UXEgKmSDjGrB0C5wrz2QSO48Qe
	 eLHDrDvaP5dwIQ37tAYdt3K4H9060qtCvH5jumqI4TDzgN1Wfzyxtn312M3q3bYCI4
	 vljus/HGgQjH6XfM8Z7UhATX9lTtVK0q/KPPew/0tBOlhbWe+t0z2FgLoAPSTs+DKd
	 xpajF0HMOBIGg==
From: netdev-bot+sinfo@kernel.org
To: zhuorao yang <alex000young@gmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH net v2] net/sched: cls_u32: balance hnode reference in u32_change
Date: Tue, 15 Dec 2026 02:26:46 +0000
Message-ID: <179730160654.3294.18181205680129153513@kernel.org>
In-Reply-To: <35c80f3904444a06a38170d715c25878@kernelpatch.local>
References: <35c80f3904444a06a38170d715c25878@kernelpatch.local>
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
