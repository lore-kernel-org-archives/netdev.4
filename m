Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492212;
	b=ddURGOxvgOp9Y8Mz+eompe3UT8zCRuwElapIsnto0U2L8xwbF9ZHx4FP8/1BAz6yJ+HF
	 N06Lkyy01zIdi1uL3Ao3UMfI22YiVGOVbngtWhUQCuAQCZ9I6+VuzyZXYRAj9yDQg08F5
	 98QACUc3cqKpc62/PvjS7zj17dIZhT7PPtFrNpfpf9EhufPmPEljXgXJHTgyG0OTHanhD
	 a0Zs4aJrjBrLwomcOcXpEe0AhJHWmHgrjpcuMq0lMo9pg+0zIXdUMWar0M0srcgv7487G
	 d9HIdgdXbJscoPLRr3Em1SHgMIoXWoZNHPuENSLEGpHda7NzT4E2SNjazjpwmBXxocg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492212;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=UBms4xyeeoB95Az+VHVY5kD0E519DFAnwNNvN82w1pBh18IRwQjqnoP0bm+065o9Gsd3
	 4AmvclOyw5uCCGfPHTpG3VYMCnm/IOmiz9lbfiQ48/rbJKPjSHX/d4/d/KgGGzED6Txy/
	 ADjugHc5SvRGbpzBUvDkVzQXrR7gHSrQ6DLkREmjHbPR3HHzA2emd972dcJe8TQjPRR4W
	 gV21WsLr42Lb3KmOer2lmma0/3Hl8C4YAj/EyT3urvPqZakRzZ0X2fsAwf8QMilqAoa2j
	 G0XrrOXOMSbwiSyY+GYRop+E39WcixZD8BWzeYHtjT+LYiLZCEik7Mv9HMxn4tiDgYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cacl+CfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D161606A31F;
	Sat,  5 Dec 2026 17:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cacl+CfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F03541F00936;
	Sat,  5 Dec 2026 17:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492211;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cacl+CfEIrq6+yoForK24dZlNN/OBHs4tRlREB7IeTcAtAuqD8LU8JOZe5yE6Q7Gk
	 dUjq2zMmXoP7deO9v1giwG3QyQCcWlLpW9RWKzukzVt4iscPgncGCKX9LoNkjUYnWc
	 mgEkhaCp+IJTebk3F5Zz+u9jqPi7xsb55GIehKu+8mhEYzUPx2bogdQ4AlHXhIxV5d
	 AbGuljxsLBUSSKOgqugP5hnU58jZOVpH3yKcZzQB6Jxji7HF096TtsAZVT3WIoTMPw
	 sVlqdJM7o46ITDz8gdbxF/Ra0MEGziXVcel9ypoijb5m8LcLJNnuz3mx6oHQoVI+GC
	 oHZe6gTSjZRhg==
From: netdev-bot+sinfo@kernel.org
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Russell King <linux@armlinux.org.uk>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
 Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: 
 Re: [PATCH net] net: stmmac: keep RXC running for atomic filter updates
Date: Sat, 05 Dec 2026 17:36:50 +0000
Message-ID: <179649221052.3305.15602691154606585271@kernel.org>
In-Reply-To:
 <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
References:
 <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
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
