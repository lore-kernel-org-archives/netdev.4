Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990310;
	b=iOluCqLnzyLUPJznTJwr/TfM/Jak59f4UB1NFL/X1szJiELxYIUV6axHa/HFZaKgw7we
	 LJXJ3r/rK6p8hka/sgKTObybIEPkUklrZAi6VhJn8wKxfKtkW3qAGpXfNLqVe55Hczars
	 nEpuQRkPiMyXxvAlRF7b72S9O8CpGmIc1ShumhrUboMJc+cEzOPGABwjSuF684W70r2wz
	 iOez+lO/qigPsLPNbEX3pHTl8C+kl8p8cspSmkCCHk1DL/oIsZ6QEpWZZF3964HMWMqUU
	 RrL1NO3W4QZOvkRup7ymnXHtaE332phgfZOxhJRa/5aYKSfAotK0cX49Dq3c5XXwVzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=1J10fci8SukYASoncWf9ak2Zj9VuEtD2dHOvSaNjl4gXox5QBTaO3lF7C1ij1QDnv/wc
	 /HXL+PWEws4JIDV6Ci+fNU9Zb04GcvQGcF/xa4Bwu9rSq7gxT6NtYpWggsZ1EhJJSI7nj
	 aTCWBbirvoVUVBFcZDtxJ3AMVe0ANQ3hQ2FjrFYky4korswtf3mjAsO4YE2+2/LZa1WCT
	 J5x/D0JerJG4XmD4PuoB55bsAqAP7hPBpZF3uZ/qbEKjzaqEFEDsGNDVPlK6TWe6CYoft
	 TwIzDewy4+0xDSTikM9i5Jn8UQ18EcS6FsfsGHWzF26sVCuK+AbHcNUBpIvDxB6ixlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYw+1Eyl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F73606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYw+1Eyl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428C21F0093B;
	Fri, 11 Dec 2026 11:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990310;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QYw+1EylIbwoTcQF+ha7mMR0cvsKbhXMcg6w8msokgug+pvgZ18wGEjMkeC37Ok+G
	 rpIc03UJKtUJxZ783yP7KglgQHhd1Zt1ySF0YyRNz+P5icScwOGgPi55xdtMV+85FO
	 iYM2pDetttnlaWsMLQ137u0s6JIVBvI5LjOjAxNGIgs0v0Gb80xUI49mBX5pW035zO
	 BQh3VfUDeHE6VkOps2WoLKhKbemaURVPSNlFr26wiexl4gl5WootflQkvLvkmfMXaT
	 pVtSdFDYvDOmGmxK+4IKfV+lb9brrGSZceyTAWB/J9DgUQYlNP6zS2ZzefFO7cnhlR
	 tOEj59VZBKBTw==
From: netdev-bot+sinfo@kernel.org
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
 davem@davemloft.net, dsahern@kernel.org, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org
Subject: Re: [PATCH net] udp: clear stale IP options in __udp4_lib_err_encap()
Date: Fri, 11 Dec 2026 11:58:29 +0000
Message-ID: <179699030978.3307.2361239054028047482@kernel.org>
In-Reply-To: <20261211115456.3306831-1-malhyuk97@gmail.com>
References: <20261211115456.3306831-1-malhyuk97@gmail.com>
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
