Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147007;
	b=Snh//exKId+lHKJEM73Y+xw/mXKl5iM2DXk4Rr4qE3P84U3BYmuIdQ71+m22pU+E9IKt
	 LKxOW/UOVWOdrrZjVLWB0RvqUIp6C+UjYAGpdiQae/NLK0DccDJRJjFDWMzAFXJ18P+Vw
	 Wj+Y2xnW+6gVV6tYiJTOAiKezICCiovR5FBtSBKlCb7tLIQvxAjQf8rGCGdxKjWqzImAe
	 fozqQUIKW8iyABZJ0doWSkBGWg62rLtHe/5DjQcMT6YJUOIACtbL4LmuX/ua+GclD/xG1
	 0VgUg4TKU+QXiN4EEiv3uBmVElnylo8z72fHtOt4mY1mbIHf/4g7k7qWYJXHJrayyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=UisRhsmagNnwP1QgPBS9bWytN3Rb8kMZ785Qa8qZrxJnb1mdX4ccn5Sc4RMaooaY7/fT
	 PHlTisJYsJRYSNJoYqouix8PGgvWB6j8BeJN4JnKhcuTuFjk0wvnlOod2STXrmhByJ+DG
	 haWAhGYnYeGmgHzE/anDhs9Ww83AXjSkXEgkFgqpi3+LCTHfnoEf3nEF3TT3i20o9toS4
	 M/Lag7qR0wzGwzaYrd5Df99SeVXszMjQRYlRBrcA+fLdf46PO3hIvmml9cCFy7mdb9ZbD
	 QgfZeU9wSn9SbIjE3iPn2EFPG4MSjU4goOF4Qzpz2Krmx+yY+dHwXpbJrqWI+dPeckA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfEaEjS8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CE1606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 17:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfEaEjS8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D44061F0092F;
	Tue,  1 Dec 2026 17:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147006;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XfEaEjS8JzLLQrqmf4pjWm3gVAES7QuuwZ+6uCOLDrZUdcAMRjdIWUiUanzUlru2/
	 KvACGPOuFEUHDrznLpPxbmg1XijWgEBMOjwsorTdoxYGWabR+pzmiUJQNcg2YfUjIT
	 +d3kSdgcC16IPMuT7h3NEvK2s5tcAK/2xYzUWTzbHhhXVMZwCmb3QBDTEq/my2l7qm
	 0cskx4WzfpGeQYWBBzaa/9PiTXwPuX9Wing4m9EnMZlZ5veIc3WvB/8Um36BvTrWAA
	 bKr1HhBbi7lBtfC9qkQRJXEHkBZx4GLNc+W1bzOhxPEbNYEKBI9XmHHkcBWBKM07Kq
	 Hd9n+dGebVg2w==
From: netdev-bot+sinfo@kernel.org
To: David Ahern <dsahern@kernel.org>
Cc: netdev@vger.kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 ralf@mandelbit.com, ja@ssi.bg
Subject: Re: [PATCH net-next v3 00/13] ipv6: validate cached dsts against the
 netns route generation
Date: Tue, 01 Dec 2026 17:43:25 +0000
Message-ID: <179614700538.3305.16670570277031563913@kernel.org>
In-Reply-To: <20261201174021.7211-1-dsahern@kernel.org>
References: <20261201174021.7211-1-dsahern@kernel.org>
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
