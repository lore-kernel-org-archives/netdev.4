Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267956;
	b=TeopRwD7Y0LL6cIzHTT4P2HapsmMI3kbmwXItY6Pkg8jeM9vSqJlqe3MunxzsLZf+RGI
	 Lx7Ynwu7P6Yl9gHYBfUghYUp99geq6AAaFeZWWHL5FrTfKuVig+L6PblTYHDN/ZYeEMMV
	 Bu9phhXW/TGTZ9T9NlSKFhjWbEChSGSQGmF6vBrFMXsa1Uyopzgar+DzvKL3iynIcShJ2
	 Onu94NhfJWp4smQNcqsbGJIFxocTYSoWQoi5mSXERG4rbWMR7FEd6jGgwv0G7RbEiE7sN
	 KQoGr8F0O9PssJIJk1ltuqi72m9gxghKPL1O2DDvLqXjsEm/iAuGdGwMdoAX6wIDD8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=LyV2XfViWOU3VF6raDi4OrsNCnzgcBeOm5/VqXG93XZ6aUJgBq8Btorb6v4roCdNGbT0
	 O7zbG9TgsLe4hJxb04t3Llv2iPXKSj4ifPZBp5wtj6ydmeChcIxf2LmPqvOzE/iajKlF3
	 f0CnPncMzKTq2hcxuHmWglJWyMyWObSx9a317NShjRdiPqrbP/Y4p0FowxIE4M2bJ88Xi
	 6ymn7iOKo1xBSKMrV+ZxMh0YfVdMoVmlFIGogDeoaYW/rBMRIQWN9kyzlFXJPUxGNrXpt
	 t+mBdp8SNBJwna91KtmenYMeTcG+IA3/bExFlVZ3CWkTkv7o4Wb6DO8oqQE3riMecUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs3Qckmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA7C606A681
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 03:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs3Qckmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9372C1F00893;
	Thu,  3 Dec 2026 03:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267956;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hs3QckmyjgclSLKDlYcUCPWl/GPYWoMYmxtf7V5f1O4z9COH65jZSEhadhuKYYv6e
	 FPAxMnnBxB4pIS5LkSJnNPKGRAF1soveVhmFIqlZbJ5w4tmyBSsf91VvpF1AgUwWC+
	 FQNvKxXSNdHBRn2oSikpV4x3pTwwakdyMYe2YNitpnZBpV5a8DsDqbmpiUrICQ8i9A
	 s/aKNBIwTngz6GJ1l06tjxhyCaMhdCaUGiOH9dw0gezuNsgT1OHgZfq+sJ16EVykB9
	 ECZ9P09HCKzifJurqM0bvdBxlvzf3iNbmcAP2T2692J4mPSbg2KlMsOk3CJZ9wQUjh
	 FAJg1ITweXZig==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Andy Moreton <andy.moreton@amd.com>, Alex Austin <alex.austin@amd.com>,
 netdev@vger.kernel.org, linux-net-drivers@amd.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S.Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next] sfc: wait for RCU readers before reclaiming
 failed CT entries
Date: Thu, 03 Dec 2026 03:19:15 +0000
Message-ID: <179626795510.3305.10442888705932848341@kernel.org>
In-Reply-To: <179626774776.1539442.17436520173285566977@jaeyeong.cc>
References: <179626774776.1539442.17436520173285566977@jaeyeong.cc>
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
