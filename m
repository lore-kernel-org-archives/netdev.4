Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204906;
	b=f4aHavvbAT5pcDu/GCeY0c8hDLj3nQfKbPjrsrBc69VX0R7LS9d6me8/KO5H0k4Q19/I
	 BGt9y2aUFnytsdv/N26y/eeKQM4Tu5HT/Sl3vza2ckjEw7zV1pah/vMUkmzju00EgWSum
	 rbzFlgPLY3/ltau7yY41t0wqBd2a/XLAjg3LZIBL9ikrQCT/ZHcx2lHYMD5jjgMn1hs9K
	 K1/Lgz1CBwUZHmGNPfn8RZS06KVGh16NriEdGXzeEYxRQVje2ITcHO7ia4lU/2/LfVnh+
	 ezpLNfziddmmP6evnvY+46hw9/T7dY4Sw/AGot5lzP+pwndwfJKd0i1y/vKIBRdGIPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=TEqTBSmsDQMc6pjwQ0ow54QTKz1QiPXFC9Va1+C5GxHOXm0/SNJZdJwuNDfnjMmuOvKZ
	 Hu2mpPb1d/LHRGGIf2+9mslxM+RcxC97hv2HtaTyxxMz0VsQwEGVMixBs4gxLPUJbvgEF
	 M7EU5Mq2lcxwYB4QKe0ia+CuxoM2MtvXul7/paqUYMdzzV0NeJHMwdAe7+L97cZDyqreq
	 gfQ/lU+Nx3jc7KPJJkDLlWJ82ASIz3pGAg3RtX/mx7+w7I5F7EQjVE8Ty01cKBr7VvCkQ
	 o+9KqRtheFSLL8yB0z2s1VzzjbvNUQNL3D3kORgRkUWEyphycFkV24byRhsLoqk3XVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NP8IaHlF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC710606A323
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NP8IaHlF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54981F00934;
	Wed,  2 Dec 2026 09:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204906;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NP8IaHlFPWC+3CoXoQ524mtNomclodjOhnvnQc1vKflgWxC/DvrW95sMcDJekDRb2
	 xTVnpsbakM/DQxwh5D+v5Vrd0IF/BvIaaFromhASz0bi4p6oP0Djqgvk/vPcXtkkd3
	 wlfafWhkFyZiKCv8tmSTS+BOhjguToQfOGfc6Tpm8bcOCoT700GiNMQE/zAryY1fpa
	 Tz1HIgMz5AU5iq+w32Uhsc4b6COd/B3kGO6rYwppIT9vibit70DUW8xmlXPGJJvvsV
	 JcuDaWax7jPfaFFmcvgru5tF969PrD7kNCYBs1jBjzSJeuakDr0BafKPFlOildOy3x
	 9OGW+NiSNnZwg==
From: netdev-bot+sinfo@kernel.org
To: Tung Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com,
 Andrew Stellman <astellman@stellman-greene.com>
Subject: Re: [PATCH net] tipc: reject service-range connection messages sent
 to a datagram server
Date: Wed, 02 Dec 2026 09:48:25 +0000
Message-ID: <179620490521.3305.11059138041447203327@kernel.org>
In-Reply-To: <20261202094607.219027-1-tung.quang.nguyen@est.tech>
References: <20261202094607.219027-1-tung.quang.nguyen@est.tech>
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
