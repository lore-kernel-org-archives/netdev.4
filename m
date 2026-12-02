Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233724;
	b=UGJICeNAPP8//wM1tQATNjfJcehrQ9uIHv5wzwWjP7hO2ItC0zsRRLEy3wL12hVkmzIN
	 BynGm3H89/6L3R8mJYl3ardUnTIGWWEoTsL0wkKCwOohfs4uJmwEEzOwy+dD/qDCez0UT
	 RelLJWlGH2r8yrZ++Hd8Lirpw6nJW7Id3emdsvKni2hCF0TGoVbPLq8Nyf/I37LD5CTKy
	 R7VJzbGWHfZXDMMHkwJ/WP8Wu52HV4yZT5S970O2UCjFthh4OZFEypq8Q8/Ra3b3QBuHU
	 +rkAOXN3H6u0ZKO7DsFBRJPfK2lzUXPVITkWhsU31VtID4fYL/4mP248R3+apI8PkWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233724;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=TNEfgjoNj0BuC9qNSLrjvfvCL+9Qr03dpmBamDYAa5sS7nzvPacepkxdUndR9pm5PJb+
	 40nG9rokmkDQB9QGlC4Hvoh8fYKGA6YzuZ/g3rTgjUcisTEJL0kvIrS/a2keEM7HafMJM
	 fIOXXY3b5Z6rRE3dGczYiWlD/CpfqSYLVpQeNd8bfacAFmeQHMcERgIia4okPx2yLKKSV
	 DK9mAqGgbuo/bhoXYDbzlq2Tlkr01QTAi44UVO2Dni544Wmv3cKAukbYh5QLEeNVHnYTh
	 eNuyBffe9u098EgabI9Ga0fM7wMYYmNx/KplVymPwsMdc/7+3HZmmLg0WgcXcVd5J5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="anTIyX/u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918A8606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 17:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anTIyX/u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E571F00893;
	Wed,  2 Dec 2026 17:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233724;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=anTIyX/u1Cw87OrjIm8gmqp1zskh+1WrMR19M5KkQ461qdX/Ap48X+LhCSPn1THhn
	 JRYuZEUUQkpnXtMpJFGhP6geq4UU5+gMHUX1Nl0/P0MdQb8+FVSJbVMaheGOOgaUZp
	 d8Fq2IDy2/BhbmQjbYaLOgRsTrEBN1r1aAXGKWKeLadtRiLO6j5VpGIuQkapI5QFZD
	 i+dUzC7vPU0Bxlw18z+MgaraimXv/WrSahvZp2txPqH/8vUTQNMpGSY4e+A+slLlRH
	 ehf9/cNj36HLehIKzY/UkkW66M/Fz1tnghtFLQbzw/DhmcOFFxe6/Dr/Cp67vHqjkX
	 l0vFRK5qLQTZw==
From: netdev-bot+sinfo@kernel.org
To: Chris J Arges <carges@cloudflare.com>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, wireguard@lists.zx2c4.com,
 netdev@vger.kernel.org, kernel-team@cloudflare.com
Subject: Re: [PATCH net v4] wireguard: drain per-peer queues with sentinels
Date: Wed, 02 Dec 2026 17:48:43 +0000
Message-ID: <179623372313.3305.15756007006935075507@kernel.org>
In-Reply-To: <20261202-fix-wg-peer-removal-v4-1-55e7d45fd250@cloudflare.com>
References: <20261202-fix-wg-peer-removal-v4-1-55e7d45fd250@cloudflare.com>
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
