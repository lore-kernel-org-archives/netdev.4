Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782361;
	b=baRGEAZckpxjXRhD+orR1tv0/jbRjwUkkHmju74NwdCDALI2eVk1b70N8590MMzoYV2v
	 xvLrRllc0oMgJpNvlWI+GpQC/HJgz3tsOl6m7hWy3i/QyYOkACO8CLU6XlKhHAf62I2+B
	 NlterJ79UWW0dXjSm+KbGcDUWH1Zb0kY6hT/21ncUErvH4BWZt9w42lwMR9NuZafAnwet
	 r+C6dSOYCwXJ+vlh1k34q4HqaH/SlF8ry5IGTsi8zcAoTIQaCgJXxQ7kt6OUyderShppZ
	 x+y13raF1Pz3Ci0ko/n8saSyZ1UYI9EeY3Kvrh3JGgE9J1n1rGOhFepHKXfwfFautlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=bJGSEl3aj+pDnVmb7KDyKEfaxw0Gsg1Py2Zl2D0yd7m2xQeNKstdbm0H4GAbna/Rtt1e
	 Ubhh5JArJlB7HV3yFn5DnDZdrwIvGrQJpe3jZfEip7GcoSGSsSRhi9qFstUF8Bz+6SmdC
	 6LM0YvfvodIphWb/r9gEvJsc51MNBtb1ptSy230eDocN/1S0e42kLmcNlNmGxYCQ9Ktx2
	 omx3c6jj4xvHy9wARXQyPBkO6ADMXl+s+Qe2b4Boy8WlifkVy+XtuaMMeK05oV1EnEdHV
	 KDgEGbDMb48c5jiJ/C63Bd/r65L7fMTtt2YRZo2/ajCril/7t81y6MPDS0Lzqpl/wpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LT3WlO4Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFC2606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LT3WlO4Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6845C1F00A04;
	Wed,  9 Dec 2026 02:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782361;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LT3WlO4YR57sUei4Hwz5NFu5moz3597QScqUgN2NOA7HSnH4YhMIxQRLiuAVu052V
	 KgefGO8U/kEmNT3OWhYRTxXodxznwQRm0vJsyNhgf/9pzGmGQCT6COP3oJYDtBMfL0
	 0YXwj9KnRMG/GgtTwYp0721O0ohV0Jk93cRwpReQoHGOZVDP08jWLXaPseem6XLBI5
	 5vbFzlH8ngmg8MATj6yTLMV8E7Jl9vXSqzAvptisX/km/puz4G+MlLQPHRPIyC10++
	 Dhj30i6svuqGFRNe0wbA95sIDrQEvgx++JDweSXRKmgRtVluAX2i2ZhVhwW6UdULXP
	 xiLOp9sITRlaw==
From: netdev-bot+sinfo@kernel.org
To: Sasha Levin <sashal@kernel.org>
Cc: Justin Iurman <justin.iurman@gmail.com>, netdev@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Alice Mikityanska <alice.kernel@fastmail.im>
Subject: Re: [PATCH net] ipv6: ioam6: skip inline insertion when the payload
 would not fit
Date: Wed, 09 Dec 2026 02:12:39 +0000
Message-ID: <179678235991.3307.13219022527436860189@kernel.org>
In-Reply-To: <20261209020744.3733546-1-sashal@kernel.org>
References: <20261209020744.3733546-1-sashal@kernel.org>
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
