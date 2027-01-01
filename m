Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798774282;
	b=0fvldRl4X37X+CJ+v6UeRxc33MnhciUFDV5HfoDtjnUx+b8yQS3kBVmAcsarcNXbO5Fn
	 as7nSAS9t9pco0EHtnP5NGClv2aZK7qN8eIJqyuh0d82p4AZAdLrXYcYEDLjiQyqdwLcB
	 K7cK3rmHMligrvWqiYco3ygkqTKQ2dn+2VHP55bTATQWleTUSeJUzKfVIGQftyiaHmxGu
	 JmYgFptnQRW3/ZxzYl9CKVpb92LT10aasFEWe5mlGkv/1dgrn3N662cdKt+HlDDgNGJrM
	 +YFBLK+F4B3YoRwiS7E5YWmursPO2OLpzoTDgqPkRMZeUFRxwHdkCfE79ZF9KLDjMUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798774282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=hJ6ECKuc9dDIpAP/4PL6rIZKrkLnIfhjGu5vilztovKTLDmjFR5+DXCcg8YWEtD2wb/3
	 muoRA/02P3d6UOchc5875EnY/GjogYqogWss57PFL6ZYo/9rWSRcCdJlLfQ+jAb9nZnhI
	 lJU6UTQYPgFizh4XmBPdf/C35E+KNNTrxB+UDbBib6eGuxOB+2yWFxMWzsWxUT8jYWtR6
	 OEv5ZQBABYNCktvN6rgfksCKRImHV8F/l6GQk1IK8H+GFLuKWOKe7cccqcGDe5GRU+3eX
	 TT2zjYdCGAx57/MfBet1mq7VOm2gi+4tBv4RKG0XaFOZWDXrJ6OKft5V2OPWMoiPctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex4FSI6H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04903606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 03:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex4FSI6H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797BE1F000CA;
	Fri,  1 Jan 2027 03:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798774281;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ex4FSI6H1CEDc8tlKkJ1/eKyJZc9OHxFeHr/yNe5+w8JbKvCLA/m8rohUqKs8BlhF
	 91dj4e94hxymrPMjDktit4hgrp3LRyJ/U7Fxdl1r+MewMLOMgpJ5JyuvbJ9tewhNlh
	 yotJC0lxPcpK5zUvnpVWG9/EdR4tdMfM+D19MtQnszca3tV9CV8tnxb3mwdLeuxDdg
	 1jiyCQFKd48W7sQ7oRnWej3ksXZWrnu9uMrqm+crLA3j9gGianifxiZsaN06YXWBMD
	 1/HkJ0z9u2luoy3Qw36lprMf66gmG68GZXiGWIlsV8L9pl1Tq5e9lne+NQAzEcLxEI
	 pY5NBnieZ4eHA==
From: netdev-bot+sinfo@kernel.org
To: Jason Xing <kerneljasonxing@gmail.com>
Cc: willemb@google.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, dima.ruinskiy@intel.com, kuniyu@google.com,
 richardcochran@gmail.com, gerhard@engleder-embedded.com,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Subject: Re: [PATCH net 0/4] net: convert dual-timer RX hwtstamps in NAPI
Date: Fri, 01 Jan 2027 03:31:20 +0000
Message-ID: <179877428002.3287.13797085686116009664@kernel.org>
In-Reply-To: <20270101032431.31469-1-kerneljasonxing@gmail.com>
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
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
