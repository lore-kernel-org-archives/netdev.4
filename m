Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134749;
	b=vCPNpmuDnHP5oFIJ3DaqoMkATTOo/PyTcGYpjiFxlpzzFjxWW173aoKQ9b+kd/01BDq6
	 +C6q/Ie98dHyReByeCsVHG6mAiBtDQ+Mu02fYFa/pzAsy3gsh3ft91c+fL3LaBn9POc3R
	 hCtAACJz0lv/zXvTgu/t02fw57bSXsoOX6uKHatG44cS7Lp1EIhxVkZsVE9yxSq6kSvuv
	 +FBpgxQlWJ/KuPmsgOryBMuZ3Bh9YPQvCMGqVlJT+EF2q6/PiTdA9FxLjNiw+MRFOWxUC
	 nJj0GgqY++UVOphFJTwxdmDuvW2Aq+TaR4AuIN93MLhetCttRtOsGWbpbZX57XK9DVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=n2rdtIxNV+SjLiOBht96nFVeFbnwKnwCWbihukxIJ8WGc1nBqRAC0adW2PloxoAyY68q
	 ii5dFF/VpA3n/oHFVY7rGW8y6kk0325jEBJALOlYFJFonjVz2kW5N6+TVqIA/5gTsmFns
	 Ox1fuOCTW7zEn91JOYJTs0ZZzw++zgKewpKShVrFpB/lzre3aUvgzzQbz2/5ANA/jIiOg
	 5yrzrMC5XQz7yKJon+WMCstKaSyzE9UU69tyYlGwGxvJht4pUS7bTfwvmGCSKzYtbnJ1r
	 Q2XnBuHmxlYgv/V4H2/N3ZLGdAeGVp46WN9xQ5AmaEUNZvJLOTtnERQ6mFK642rTPLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwhih2Ul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A98C606A329
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 14:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwhih2Ul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30F051F00923;
	Tue,  1 Dec 2026 14:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134748;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uwhih2UlsA1WzqHybSl0jRWIZV+Vv/bynCT+gf56RDzpL+6gfWQuEQW0okMfeJyaC
	 f1l38hgjL3Bq/xo0DjE4lkUUseNnhEIQIHVU/3AhBXRC+1kLl3wiXU402moA5PTL7r
	 EUaHbQKe5Vjlf4GhQSFfgH7uz6gBbuHNy3UBwkX5e8cIvBLJFVZe4xHHlfDXtlhbk8
	 SkmdZGsn0ZmxGGPvkvpzynsl9mJLIdm/L2C+dLn4aag1mv6QuZiWlWdDvLVFskZKqy
	 iGTrF7837d2RQ/D2pUnOVVJvnCy/LkY0TqmpER4m2bk+ri6qA197pr9YpK76Hzq2Bd
	 hG+BW13T/YuOA==
From: netdev-bot+sinfo@kernel.org
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: Sunil Goutham <sgoutham@marvell.com>,
 Ratheesh Kannoth <rkannoth@marvell.com>, Geetha sowjanya <gakula@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 George Cherian <george.cherian@marvell.com>, Jerin Jacob <jerinj@marvell.com>,
 netdev@vger.kernel.org
Subject: Re: [PATCH] octeontx2-af: Fix partial NPA health reporter cleanup
Date: Tue, 01 Dec 2026 14:19:07 +0000
Message-ID: <179613474773.3305.6983585960714775207@kernel.org>
In-Reply-To: <20261201141259.2945040-1-202635561@mail.sdu.edu.cn>
References: <20261201141259.2945040-1-202635561@mail.sdu.edu.cn>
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
