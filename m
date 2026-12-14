Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213448;
	b=a0sFmogloG7LM7/JitjduzLFAmZMl8WU68SE/nD9mkzyVWPb52IqysdViehXnyPGb3kF
	 Vt5RhjJXxIIJGC920EQYI6I6ykwRKUEbGPvfHUZn41ANUbkziODOx3P4Fv1n5BDXeNyfT
	 iBWMqclNAnonp1YnGXSIEPX7e9L7MZCg8hg1x2pBESdqikavr+/XyIv+JwIMn/z3hI/cp
	 2fnRXLNlx4WxCjrC9gszc00cyBML+ZeWEQhlAduoVrorbd0lodkqOc5vb5Jg+HsXElgFq
	 yVle0+fe7kvSkHEe+twECxtZ1eza6P4NllJIxn4WPdOC8gC+RhO3ird4qrRFzpfYefw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=3zo2yZGfYzEdrL4RRJa4mJ1MV4WjwpSt6zVfFX76IuvioPi8kWfuPg9cwA+sy6VFpx3S
	 n60tvxX/wU2xMtWh9ewMrlJt86st+dbhkVMVpcEmHLIELOWDgSz7Pl5WubUPgB/J+T3tX
	 tHN6iBQrMjd70jfhC1M3FU88C7U63sZo3X7W9IBEXQx2lXob9q5JwItdq1EaxT+5O2W7u
	 RMUOCiKC/tpReR2vcKecBpZ/JYXg54i7FEDgX7hOe51otXrc6VQkYzHpaGeOyPkztF3hR
	 v+JkBGJLRqn2wAjRKqHdL0dMizmx1Z3D6rRZfuepka7sQGhlOX3p52951KrFciOQx0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bs0fM2Gl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD39B606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 01:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bs0fM2Gl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1E9C1F00936;
	Mon, 14 Dec 2026 01:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797213448;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bs0fM2GlzVf1ZXi2lwWWRosELAoT33RJfOMeFhMHpUKGiIZsK7B1eFiU39ZxklhN9
	 yR3S4MaYR4anM0vqEFtcqobPDBaeHXW//E+VFnoRNER/crAE+WhF1159WzuervdpkG
	 +wNrzv03eJpll7ssFCYIzRyJdUDK0XAWwR+IfIFXOrdWx2EWz6kFKqVgceJZcejEhW
	 S45od1RHfS/N2knmPEaJb4ceVy1ozHFwVr9g9+HfKVT5jRSe88UCez2zfTyr/Dj4eP
	 wMp8sQI0mMcI0zt+lgXPznruSMczPBCxG8D8ADhDqfsGN5uaZLgtLPjMGph3As1/xx
	 OVEownFg4H/Dg==
From: netdev-bot+sinfo@kernel.org
To: Tung Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com, lkp@intel.com
Subject: 
 Re: [PATCH net] tipc: fix incorrect initialization of replicast node counter
Date: Mon, 14 Dec 2026 01:57:27 +0000
Message-ID: <179721344735.3294.14079347057130012915@kernel.org>
In-Reply-To: <20261214015608.87129-1-tung.quang.nguyen@est.tech>
References: <20261214015608.87129-1-tung.quang.nguyen@est.tech>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
