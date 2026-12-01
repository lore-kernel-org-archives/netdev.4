Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112539;
	b=srkR24HoeAWSzK3oq7krYrlae6X3kelq8LLgq5hSuHpDvaLFXzEGe8/MH/FA+yeJ/M0n
	 YUt+23i2SFgC4xPfpehBo1yLLuVtRJGiI+CJBVZhFF7HZpMNbjhSGrxuxW057TrW5X09k
	 SS5E4gF5AhtiRd1ebBXPZhOu3MDPtwAlWW8v32Yx64rRweOJ5Bi9A46m+mNSabhl0K7wk
	 uIoOfduVZxACp1KiLRUdzHDejpI+yI1+rK8SLkbbTEsY0twlosoeZL97dmPpzS2RJwR3k
	 mYPrMZyYFMj45S1Y9YTFHSX0l3v1I2qLPE3npuCRyHywruhZoCEO+swZAK4jc1TtE9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112539;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=CByw8uefbGyjP0XzwPCKnYn2P3f0xHXc1j/LIlVqA2Y7mzpgyDsivGgfD+js44rp2oBC
	 f8lY+YyIMlRVit2tA8xpEyIsUjP5QIebjGbk/hEoGsXd38hmaLBJzgtClWHTaXOrMCflf
	 7+1U0a/gHFdnxPqAhwIjGsr5b3gW02DRM/8rXVRtAD55CmI0zF5N9aruWvXZ86+q0M0AL
	 JWPLeTk+5Dm/WoP5p+mUGt0QC4zvsP3/lNQfk3qw0QuuicPMrqZ4VEoEcUCGDYTr0imeh
	 3jnII/agyQ+N5k2dCoTwOAKdYNOf44GsvkbOkVMDWFvrUzs+yNT1RaB3y5K4ItYKokg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAJFdlbg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3131F606A697
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAJFdlbg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F0241F00897;
	Tue,  1 Dec 2026 08:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796112538;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SAJFdlbgrbg+/E7J+hMG/IbRkxhml9r0yEr7TG9gBeGjSDlITRyeBQToCRO56W9Ut
	 zL3ekj9QgJRmvdTWw5yDEOd8PQ+xWLufVBwJ2S89s7nXOp2BkMaPOnqUnEG68v9MiN
	 VvD2UvBSAaO6yFk7UHrTqC0EmniLyPZrSrnilnxTWJXdNdJUPW9w1/mc4fiOYsr+J4
	 rl/vmw3ctEdXn+vIPcPDXcxUJgeR0Iqlwbf/dLnQt6DjQMBjQhj6h1cuLeGqXQPoWv
	 1qR2WFGbDoJnOAp93ixW+fmD7SfBT3BcoaE5WuHHBQv3U7glnhVeP4TjskstqXUJ+t
	 r/vxUgIhUuwIA==
From: netdev-bot+sinfo@kernel.org
To: Maciek Machnikowski <maciej.machnikowski@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, maciek@machnikowski.net,
 netdev@vger.kernel.org, Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: Re: [PATCH iwl-net] ice: fix slow signal rise on SDPs
Date: Tue, 01 Dec 2026 08:08:57 +0000
Message-ID: <179611253794.3305.2209520576387952618@kernel.org>
In-Reply-To: <20261201080620.149128-1-maciej.machnikowski@intel.com>
References: <20261201080620.149128-1-maciej.machnikowski@intel.com>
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
