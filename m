Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901430;
	b=lHzpCHIKbtlhz/8X9W0Y1g44YyWbpRCVy6RJiHUPKpCRfg5MNI/qJmVoPJ1Wo3PAlFld
	 QksFo9qnVKHCQiQo7lwy83RLeum8JtxleNGDz73pBbaprl4acHDMKARXWm//XNgIAYHoC
	 lNSJXtnyKjo8uN+xnjXaKBKPC3RrZl/y834QpMkFLqpG7GOiTl2vNnkG8K+KgcSdjmZ6t
	 gHhHej8/bRlupiuU60KYSfAVQUdqgyFlODuAtmAVkhHP0CXX6tjbp2SDNsdniV6ncCiYr
	 47tfkWCsqGMwDdfkSTpgmgHPIGveExnmgoYSa/cN6B8xmT3nP/Wr/sf0KOQMwDlnwyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=VorDHS8JcEu5NiQzuX2nBZPL/hlrYEdtoR4d5xLb7+mroZSbeiLWYB7++Om+2FVqYTfj
	 PT+c0QEL3V6NRU3Br1GI+rALIUFntiWE+YFU74oNxJ3aSMDEdPnAq86fYiMzeQokJyqGG
	 ysxziti+Lw8JgPVnuJEstnaYh/lH8ylsKgYwlAplR1Fv6Pn3aR0XAzqi7j2U2p/i1Bi44
	 tqcY1T9FNdXSJTHKAzXGk5KFRpen95JUFKVROtIJ6RGqRBrG7NTjYHnS0jAktBOA5v9I1
	 xKZ2Jr5HbADFatvfpobx8TItZfGJopJWVuaxSriT1AdT1VBLtSbWXCfOn1edHbEtWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQy5ZeXa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51965606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQy5ZeXa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C442D1F0092B;
	Thu, 10 Dec 2026 11:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901429;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SQy5ZeXaYP8vMBthU4WEyIUJyEKXyMdzJKBOL9k5Npo6Q+e2At9ye7Z3cF/dm4OCz
	 41DQ6FOU+fDu7ou0IsXgb7tWaT2quonJ05LYaMdxCc6Hmw3RDtdeo1JhUxHvKe1fHG
	 rKGC+6Jg7i7LazcZ+ubEHDTCofsNJ+4aK5B7iQ9FIMWcTDxpI4Oe2lstvExo3Moiv+
	 UbSvYE3l6jKISDVZ0Yho28+hNfATbljsBfFHi/Z/vfdDBAjfy0qP7R6HtUNAAT3das
	 8XUOYOzuaoC9R9bTRzz/oicBA1LcJK3wzNDCBH2w6sRRqa2dIEKe/ulx9E0b5c3KHW
	 JJFIFonptvIuQ==
From: netdev-bot+sinfo@kernel.org
To: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH iwl-net 0/2] ice, i40e: fix info leaks of uninitialized
 stack memory to VFs
Date: Thu, 10 Dec 2026 11:17:09 +0000
Message-ID: <179690142934.3307.13704501275293132204@kernel.org>
In-Reply-To: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
References: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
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
