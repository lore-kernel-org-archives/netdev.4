Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891544;
	b=xrqc90JtDjBnwLHC57c5/4LjTSMLlLmHst6hYtd8uSojVIHzmo2JSe4mua3yyXP5FGhw
	 WBVhwMDnzhZQjG8KlziQL3yLTEvAOo9QUm6M2vZluv7s7A6Jv8A9vqXbn6KsB+mlFnj8j
	 q/6nABaaiOZwW7+IjkZpIZ9OQEywmDN+aWlEDKN9R+wEee0rIs4u3wG0vIHt0fN8YfsMM
	 0/YYu5VToggKeCBa5t8Rm+8S6Gt1/CxlboFuw6xre35HbEpLF1XIef9mQc9qcjM8soiXF
	 +WM+EY8HSR/XhXIjv8E60nkV5J3/JOxB4+idHn44f73FI4NoSyhahhwtSWfNMPkrbng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=HfiRoTAQhk+4Vr1T4aYKjHSUfiqY0YAOGcWl5z8o9oOZfamoSIR+LNkY/SsSu5NgLJ7p
	 dJHxph3PrZWhVlgj9skO1qkhrtqJypIjhsYD5ZymgxVNF56u2hwZwZhaFXirrg3vOpIrL
	 XRalEufMJ3Ub+k5NK/flJuJnxIn6giWD4Wl4K4xJjiUCkFDekRB2ZdQy/KXqYpwkNmM9N
	 pVemOrHJi6Wbzp366TLoADpm1EixZ3Tfba7iH0GlSM4/EsKoCZtM+gE4eiHzc6Akdm9mp
	 j/DGpm7Vvxy+eC/WOTjKtwy2XoXzbMxMo+nx77Toc4vsERLIMPFmuG2OxpP96bd1jSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kP1o05c7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0AF606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kP1o05c7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6741F00A04;
	Thu, 10 Dec 2026 08:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891544;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kP1o05c7Q9Uz49yGvXqMubPoQuST30Ppr/J35STW/G3COgRxs7A2ATlGAUk8BCNa6
	 LZz+CC9A0Hu8+s6v8atl22HtQ1ocTFdF9iod7reZe4uGIcj+44y1/yN+qHfHdvadI6
	 ms9R/K5EXuOV3U8zWVQ9ZjVv2WKCvVbPTaYdQHqFoYSyFkoWh0FICi+zTY7PFZWic8
	 JWSFHvlROwCwtLLRw/t8LtCyKiy9mBQ1EzJehQ/tNjen1fYgyZ4LWAqIpFJ6pVeF68
	 TAvsVsjTovmi8uQzXtN/Jn+syaudt6cuQsxwl5vV+7ZchmXXyVttynn5tyNseftc2c
	 sLLtmDL/Y8wIg==
From: netdev-bot+sinfo@kernel.org
To: zhuorao yang <alex000young@gmail.com>
Cc: willemb@google.com, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v3] net: ipv4: reject invalid fragment ranges
Date: Thu, 10 Dec 2026 08:32:23 +0000
Message-ID: <179689154323.3307.7059973228612827375@kernel.org>
In-Reply-To: <0f3c6a488ce748599cf2724ac1d3d3e7@kernelpatch.local>
References: <0f3c6a488ce748599cf2724ac1d3d3e7@kernelpatch.local>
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
