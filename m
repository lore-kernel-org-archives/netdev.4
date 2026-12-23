Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028375;
	b=gPKYP2gm9oIBr+fpI/Q8v2rKo4N8URXW0731s8Vb6Q9DvdiOdtZRja25lwZwWyPwjFmG
	 TUowIufoATT4iKYHldrblEWKqaxe7bBnW9q0P9FFklP5kQMtLKpkJYy8jOYYM+8hdehPU
	 SHXKz3nbBNdx8hrFQeTK+YE6a4mKwqJw3l881bfyOhjAd8jjzTglmOgkLp7XgUe7QkBh6
	 nx3p1JNJ3IY91+OTCscXzsY1fm19FmzFGcdAe6fYmBTfMT3c1vnFZQ3iw3S7IVgiZghlU
	 8pwLZDSmy/tX85x/9gDPubdlQGzt7TX1ksCftZeRyX2PmxLFQO+qQSwR0KCo7Pht4cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=qCqU5BPd2o/SpfxGjHMUSz5c1F6tsMdWO0z81wu4sqG7MD1hiNQIGFy9rofsdoa9ZTMj
	 lTjij/ucFk8owOFL30dnO7aroIDp12qMzecJQFsZkI+PvKL+3aBV+RUkfvZo32p/byaV9
	 gipwSB4YPeHoLut/8zWweU6gIpZ4w9jZWI045e0rG6S8TBOd0zKM6Cwit9uwgCf03FKlp
	 lwpqLfQlk8kAjOKtWp4ehxAASXMXlc4Q36kTcyU9Uysoam+swqc/p/NvnLJjS51w9j4U3
	 xf5uxsnvrL0+2BHeVt1wkU+wBObFO6edxA0HgV3kBBdNshjRAygVyyUianYZKyQJP6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVWLBXKi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5630F606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVWLBXKi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178C11F000E4;
	Wed, 23 Dec 2026 12:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028374;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EVWLBXKit9dbwzjEdHZDhQ1F0jFIk/RCSdN4cVEed3Gcvt0SWH4kZWXDTYX40TykC
	 mFSrBSX1njpnUPsUeGUBUuczyMwGcSN1q4PIUFXyRWYIQyrFbV4e8/Rqno/VQxTjsO
	 Xg1ActIIFkb9F1QBy1436EZJui1v2dGmd8jKGe3kwhLP3eW/YHCNWuUSMjALJt8Ux3
	 +Lam9M3wVBLlinhJ+lNdc7DcUdoWKIGtH6cD/drX7Sh9YWECTiVBaGQCrtoUEqmQ3u
	 RSoiiRwE9dNrBq+yfA1C77jZxaauo4Sv9O0HF9H5jjsbB5DK4RGASVN5O9j0dyIWM6
	 At7m342j/T+HA==
From: netdev-bot+sinfo@kernel.org
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, idosch@nvidia.com, code@timstallard.me.uk, vega@nebusec.ai,
 zzyy19904204639@163.com
Subject: 
 Re: [PATCH net 0/1] ipv6: icmp: set selectors before preferred source lookup
Date: Wed, 23 Dec 2026 12:19:33 +0000
Message-ID: <179802837364.3287.8213370826623046935@kernel.org>
In-Reply-To: <cover.1797827831.git.zzyy19904204639@163.com>
References: <cover.1797827831.git.zzyy19904204639@163.com>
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
