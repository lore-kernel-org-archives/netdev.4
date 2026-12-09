Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838826;
	b=R56Uk6D6Sc8EIvC7BKFBMkcMxEW4m/lz7HeHfLhZIpwlHnUwE0C1SkrVQMqlKNs4OFRy
	 oufz/88lTX5AzGSMUsBTILlLrqBbmUzxv5RXBGxzcb8KwhZOgW8QNPs8EUthETiLCTbZ7
	 kLZ8VCoGB2Rl5XcOsepFtok3hT8ZX9nelpjx4RH300GsV62ann5fWk+Ph/iCxPxVCYG0W
	 +6lvoSipV0IrE08I8N9i+3NEki32G0rAfvpA4+bgZ2zWTbNlcQnPpi/eGQ66zyv1iFnum
	 2pxifsm978v3k7bpak+D6+scawGAMog2IntM/rhjBz67ph3o/rTVrTKS4zFhfyZKE4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=xbF4iDATW++gVtTw1LPpWLye1PTgxXGFd70NWhgIgNYNOihCI0Yf0vdGO7COU/vKlekH
	 FJGGEvgSNLXq+uKlmyq7OWWXD+z9ZNdUMCv++JZBmiHQAhq3qkbdxF/ChpJEjepsde8GL
	 a0VEbw5t+gBbznnTmxSUQzw/Ny3qljCyBa40is2CLM4AdyZobzv4zMoSI71csuQ3nzPO9
	 hPJ0kmYABeV5ai/V1nTCmx/GZadCF/Cqr1XmJwsRxjVsSKXhs2hWQDD07+U+AuAtTHEMH
	 vH4FaOPDUsiTl4LuN2pcmgROK/ZIP0/6PFnZiTdVevBwQJx1ZD6f3/uyB7xGpohppiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrVWz7lb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FD0606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrVWz7lb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DEE1F0092B;
	Wed,  9 Dec 2026 17:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838826;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TrVWz7lb1s6qLzA4LiMpbpJMGHcwPQ3Jit6hrfrTJsRIofaFaWrgpPFYxlqpMGaJN
	 tYs/DoGbmFtWZe+w8paH4KwCwfMZRMYJBZRoQ/N3zDdjN12p0N0oUKANwNzRE6iIya
	 LHPOz3YlHMpCqYFGjzGp7jEHCPtP0JrRrtOhZtvghuhPtuPgEljYZCb2rlCaKIXyCA
	 RhikO99ZcxWytEYOQDpiJI5SyRe+k8ISaAACUfFOQXqcIUwT9gElRY6SgaIKUsUUvs
	 mwdnh+uX2ri5sIY2teKFMzHHbs9ETxHFyjFYnS2Dkh+ZD8WFjVpIJp9kkTwhngmlZe
	 +Ysa5x5pCxoEw==
From: netdev-bot+sinfo@kernel.org
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: netdev@vger.kernel.org, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 radhey.shyam.pandey@amd.com, michal.simek@amd.com, linux@armlinux.org.uk,
 linux-arm-kernel@lists.infradead.org, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, andybnac@gmail.com, git@amd.com
Subject: Re: [PATCH net 0/4] net: xilinx: axienet: Fix teardown after failed
 MDIO setup and open
Date: Wed, 09 Dec 2026 17:53:44 +0000
Message-ID: <179683882472.3307.5028609831300828627@kernel.org>
In-Reply-To: <20261209174554.547951-1-suraj.gupta2@amd.com>
References: <20261209174554.547951-1-suraj.gupta2@amd.com>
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
