Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628735;
	b=Th3mc6zmTh96KM2PoLUpVJ3V9nFKfV+NJv39oJTc+ld9mlrpOvPk9rdZb28cZCgNhDPj
	 hX8Se3EZMOpBQbjkfu3GaClhr6ezQvYsnqYeK3z3NxEFxaxHWjYiq+lJxr46RIjKoUCYR
	 ngIstopYXpXDsvxbX4NqBJyRugiJWdFVwHfgATZeUaCKD80nmojMSo3NBxjYEYvNe/j7N
	 6ZSD6pjfbIRkjvhHWlsQkvuerSI/EfRf66PR1lqivTPYsvBhMjZZ0CjG/j5sM3E2vL9Nb
	 Z9YZAZPkghC+Fft4h31NTC938ghXXRM+PwPZ2PGJkpJk3xm4sWSm5dpScHnQAHaHeMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=kOG0J47iNBjZZ+D5DVHruu/exiERGlFcO65Req5+XQ3kxQjaKiEcDQuCDbPtHuCw3O1/
	 TNITR0SiBi0OoAQuOOaHCRel9AnIH725e7eZmsN7fTINFm0KSFxHqokbf6QLey2rk7DIJ
	 SSy1C473fOYrVsae3BXF7MVvgqR1tnKKB+uD08Zlo3fJH5TK3n+BwhgL0FIyXS4p1uzwq
	 cmFPIvSJRifGqvTuJHCT3NOgSCfAMLvWFrCkpau3amazw6KTVWo47NLB0UUrTJfeJPOe9
	 QIVQHLlxqgusghjPOWjfTUhVqKV3Kk48O8ygi3gIHN5nWhBsWBKrNeysKsr0lBxU+SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmY4GzN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80AE606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmY4GzN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9C4B1F00936;
	Mon,  7 Dec 2026 07:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628735;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GmY4GzN2MFPSZaMa25SWwcXu2mR5GTrkpVU/yvi/xVzVxfdYOxxPa5YeMnpvoPIWL
	 6I+pDFZX3tfeCNIONbMEpNC16xcXUqlaQwmFpPLz+ToXLidPRa5XbQFRaySM3VrydI
	 gPTQ4Fdk/eiBY7Q/TqMHMSRKUgVvBgA5045KEYO5bGQfPp9kNlJK9RsXC2FuHYsTFY
	 EmiX2+Cr/Ernejh6wvNlLrL+aDYFC6o5drSUuwOMFh5L0W2CSnoIuJJwx2zRrdiX27
	 KU0Ib+4fZ0OC6Mixo0cAZE838R2wAUFXfhJylHFku4N5+tkwXwyltSJdXgGo8zEJQq
	 QNa0ci1mfVlHQ==
From: netdev-bot+sinfo@kernel.org
To: zhuorao yang <alex000young@gmail.com>
Cc: idosch@nvidia.com, dsahern@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, johan@kernel.org
Subject: Re: [PATCH net v3] ipv6: Do not mark temporary addresses as permanent
Date: Mon, 07 Dec 2026 07:32:14 +0000
Message-ID: <179662873432.3307.15707863880673760111@kernel.org>
In-Reply-To: <329ac4f0f3d94bbd8d854d3e182794fb@kernelpatch.local>
References: <329ac4f0f3d94bbd8d854d3e182794fb@kernelpatch.local>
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
