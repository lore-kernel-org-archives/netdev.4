Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055418;
	b=1iI8K+TjVJxZneYJjVgD3gjxjio1L0qxQ8AYpfWFBvNCOdGf0waKxr+S4SKuMALx54pW
	 2gDUL5e66tPapGGaelyDj1F5I88pdT4cV6QC7mxgKEgBsxhV4PTVU3v6U6wrBN7ja5w/h
	 XcJ7jj0/koNqlYgoMih9umpqZEXpN3U6zenKPdWStyr4qZ90h3j14eEU1AqtJxJPFksCV
	 hFzM3F8/l8OAMmuYELqo933S5a5XCX9OrE6OkSzzvzxvAoD2n8TGaw9b31ZOPocqJ5BzQ
	 uApku6TFsHkVtzzErnMiaxkwLTJW11fRwfv+MJoY0TzUPHzpiK2/ATkVEhhdaWXMyeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=PSS96csukE6nfful5fbebpFrA7WhbPPc8NxXQU2dV/2DFQLWM5jPt0Dt50E2oolGDz5O
	 zkZxtk3W4UHN4iMrcg47oAVDvx8vsvCHNGKREJ6MhhqH39rJBaogEsBPfSGkWUoWpNTeV
	 b4GVzsXc7SLNR/hQcxGDWOghAnpjbqhVIm83wVOjd0gkDUFWeqxydZEQ9ZE8CEmIOHkYZ
	 5AMMzcB1RMC9DY2rqulZLpgXotFGBxnX6rg3vTQptpmlnGgRtWN/RW1ak5JHoRmW76AVI
	 gyKu9Wj8buU4sDoAZCAFXcDNVfhm8PKYFvzQ2Pdowg1OaFTeoWjdWk/3GAj7GUb74RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BM/pIuOd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D55606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 06:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BM/pIuOd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 352E11F00936;
	Sat, 12 Dec 2026 06:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055417;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BM/pIuOd7l+SjezDNCFR+6iS4ZY00QG4tnaILSzsZVMbFlJjULESZCcPVivu78zAH
	 sZ29mePoFhPAf0WnFx2Dx6nDuc+3pfMLU3YrdTK9+Ozv41xEm/8hd4c2+tP4bA57Ug
	 Yq2VKSnWhj6EmPjqVJg0Vfh16w/lOCYwaLbkTI4R0LsRepsazI5fhwnWamEfgo/VET
	 KnxZJCjcNei4kB29HzNh6WihVjImPzxZnBCdidgoCzSJRwdLgNTeK8+YzXOsNAFhg+
	 A35t44b5kwaO3/F7aIrPrnTcvw8VLj2c1XevQ1CF6Bs6uK6l7Gw0Pf6oX5p8ULgub9
	 +UMJN4FBSkT0w==
From: netdev-bot+sinfo@kernel.org
To: faycalbaklouti <uugzozefng@proton.me>
Cc: Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>,
 Juergen Gross <jgross@suse.com>, xen-devel@lists.xenproject.org,
 netdev@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-netback: bound frontend xdp-headroom and
 snapshot per-SKB RX headroom
Date: Sat, 12 Dec 2026 06:03:36 +0000
Message-ID: <179705541671.3307.6318156072338782197@kernel.org>
In-Reply-To: <179702565712.2219494.5777281738138446436@proton.me>
References: <179702565712.2219494.5777281738138446436@proton.me>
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
