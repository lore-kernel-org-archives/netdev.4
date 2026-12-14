Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264132;
	b=kTckMEByDDwljTh4RKpo6j5DbY3gE4kZMLuoBbhj85oh+csh565gS2eSBo7p5BwywVED
	 yz1xEGhGBE1vaD/CPgKUdNT/pMo3pPevJoCfYPOGbam7Jvj82eYZNFFhJbhz9/CaM4yFx
	 0rAkyK7t2gSVCtFlyw/zB4p0Clki0JyOv8hWRd32pr5+8eSqsRB/7B1yXtuNLcR0sFtaC
	 +zINmo/ftZ2eyQRvqGflPRZZHrw75H4jFyDiBi9u0x56lRhMoAvPX1uNc789rkaqwUozq
	 lgPIce/OxhYbvT+aVNcJpF1SKPdf02YJLDJq9IAbICLoyOSPFYZhhVccHIkxq3e7hBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=n5GuN45sYfvxd202hV0UClm6BZJLCOyGD2ifilyPNFv5iRjObnu700oFzC50E8wKEbIT
	 UMPQUVMaxkGTKElvQgRZ3voY9WSTeyA9MiPKCiPkMw8xR3/LdymGTzhDbfIvhSzLfx/aN
	 c0txWBx2F6uzadsPo/DtXStnjDvoVsa/coiNHBwTJq3gfQ4t3WNEiTS9LqyGr0Q5SUc4F
	 VIqmVVKsYXvO/urIohs1AJ/esiu2VLGknDTeFzm77+fnTEAnkx0VX8rOQnJBUkTXf2uAX
	 vSQqGgRjIBKJWA5LLQ4AWK8qfGsGuCzIhlq5Yj2hIYnLFCPpHb+HE3BPBLLX2O9TsRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSQqkubK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97535606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSQqkubK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1E71F00936;
	Mon, 14 Dec 2026 16:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264132;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RSQqkubKpOp6iLkzy+zcDHB3bnIv3IzluccfJTXgpp41SA+3TxPCWa8XJtzE/HKTi
	 fmr3yVciAFe49h+CgIRYpkX5e1Ij96B19C890AdVJpysSCFm/+kBQo/Bd8ky6TcmYd
	 EsARdhR167LAS9+934iPsT1n1EFV++94KS86ih1S6qvA2l0pb/z0DBYAeY+10vewco
	 hePRHE1rWCnKrfBiaUP8P/Ppzvsn0vvlRMg2LKxtsIC0VUG2/oR7KTBom25h3uVW9H
	 KzJVhBNtQ3i2rmzEGvYbYNS60MQPzVk0ZeMr+N/lYCpg1ZyrDZS+lLOb6flGmTNKRL
	 Ps1jpYNoHcY9g==
From: netdev-bot+sinfo@kernel.org
To: Carolina Jubran <cjubran@nvidia.com>
Cc: jiri@resnulli.us, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dlinkin@nvidia.com, vladbu@nvidia.com, cratiu@nvidia.com
Subject: Re: [PATCH net] devlink: rate: Destroy nodes children first in
 devl_rate_nodes_destroy()
Date: Mon, 14 Dec 2026 16:02:11 +0000
Message-ID: <179726413101.3294.11766654512942108250@kernel.org>
In-Reply-To: <20261214155559.2704596-1-cjubran@nvidia.com>
References: <20261214155559.2704596-1-cjubran@nvidia.com>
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
