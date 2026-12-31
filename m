Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693802;
	b=pEIkywXY1l8LIdRYt3OqsaiM/WdSm8b0laDRjyokOge3oDTOKaw3+yXi5ExK7mvOCmpz
	 yxYLiWNW+v6gnRlM5gcRJ0pX0C3ugUGC0qdrObyOJwW9bB6FKNErtnLJDvMTqKvP6gAoA
	 nJGOw0HGuwoFhCryZERQ2UoYElQB4vAqapIyy0RAmtEMEaHCIftnjQK85R5wRD0oPDbFc
	 yOYXc3ZFDXVR7Wlno84JbTibk3SVse3gcPogS32I38g+2l5k6/WgHNa3CrpnLYUGBeCpg
	 Lrrjo6l0lMQ2AXmS8O1vTAtV28wtN3VWnkeR2DAul5NLsLTJ1P35WX7VvWEPy7/w3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=HaU99NXEAWfoPZnoOTibeojCdcduOinVsxRI6TFruIXvzEMFl7wvZQwaMVehf3DKtYML
	 qXb661//3Om1m84J90/XG6cqVzewaAKE2W2vpF2W6T8om6Z36boTkmQM78oY42/QGPj4o
	 CfSQT1drFfopOhlsFJj+vFDFFXcUkZS1MU11x5mm/ngISgNOz5EfRb5KeTDqRUTTWzCCP
	 wKcMVKMC6QDfuCPiLKqqRWmrYQjHLBEIrU5VExpO/mMaA+YeIFJDCD34iwiTDsIZAacQt
	 8nNmmjK/AfmlMrUB86kH7yvmpZa9thkd9YQZ1eLxPFx85+fF+JFWT85SmtX7kIRi/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhy5YL5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD8E606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhy5YL5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E7011F000DA;
	Thu, 31 Dec 2026 05:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693802;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hhy5YL5X15afnWd0cMb1SLxQQrcIB/W6x7HLwI8T7eXcO6AVxXXj8pJ1c5W3ueX8v
	 B0+hm40zA1EUpnrFMz9SACnMy+Zu/rg51E7LH+36IsxDerU1Ol8RZuU5IUj5qW2XG0
	 bXFNgtP8Uicztv2Xmig2K0XqYQAYFIHZr6u18jPXNDnvZIqCvZSfI6Ne1+FrqXguBw
	 aIEDcrixIXOe3WWuysQNQUxwvO8EpePJrydvy5oB0yE8pWAYdoypRBr1ISuqvJ5qVC
	 bBDJEO9w66UkAkuRrRQXp0BxjsCl0DeJnNt4qonbFfL2+Y4881cJ6b9px77jTUlwFD
	 4/8YNklgcSI2A==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: netdev@vger.kernel.org, Sridhar Samudrala <sridhar.samudrala@intel.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2] net: failover: include the network namespace in
 slave lookup
Date: Thu, 31 Dec 2026 05:10:01 +0000
Message-ID: <179869380111.3287.16183596081189452074@kernel.org>
In-Reply-To: <20261231.bug108.v2.signoff.b3d9f589e60605fc@jaeyeong.cc>
References: <20261227.bug108.f36e7f09217db6ab@jaeyeong.cc>
 <20261231.bug108.v2.signoff.b3d9f589e60605fc@jaeyeong.cc>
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
