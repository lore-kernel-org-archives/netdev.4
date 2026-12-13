Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170562;
	b=K8seLd53zibebCgaYSZrgxQM763MS3hWx8rLqQeKaviLlunlGysiikfdQVPSmAP9ARsU
	 3+jn512Hh4gAV1eJDpgYp8V6n2o7vjnyrv2Z2pdd49T1Q0s6tB+RfkZHvup3XSKPrEUGP
	 1mi4T5+hMdXcSZvn+6iYLHcw2PgXrkIoDB5nGMvj6BqtqGD+NHte+8rOaqt0DlutpITHI
	 RlvRwClSdhwJHzpNgXA+jhDUIxwOBGi1SwWl+Khn51/FHduUsRFNK5SgaSeNraIpp86WN
	 Aj0hqQI0/E4vDOTw8nVPwn3nSbF5TByeUuay17c6oFUjIFuB8Z6t/O5kzFnxY0SgLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=eTy487A15Fw+s9S2wBixRD2dp/afuljhAT72nCgxt1bbz4y94zybkv2ovzz18o3p7JB+
	 9r2r1QgfdN3pQifdJ9MqUO+nnhpGJFm87yN9iDLUgehbIgDnKxdyt9M3QE6GYC6MQ8WHk
	 G86ZJ7HhLz8KI0WcpLWv6sSMZa7iFOCwswhClMKTtd5KAcnhNPyWmDjcjf8J4XbomM8/x
	 PSQ0GSREhfZIHX6xy3jVDcqOSLSzZZZ8awxHJEITUuzoJZamZjZeycEvrNpwMXCT2fYDE
	 QDC/orbw4sb5C1pAJaoug4twOARmxzEDIfT0GLYbt8F4p94gHc9X4SECvvuri5WQLNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXCk957M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A62606A32D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 14:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXCk957M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D44A61F00936;
	Sun, 13 Dec 2026 14:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170562;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XXCk957MPb6n4Uj4WQojYlvmhSz7rbTI7XBU7A1/BZAtPLuVDmovrBMYWQQrIj5AW
	 596SQYu39bvUA2ByhtbWnKQKOHLNFVa/07xRgDMFXnILmJdoF5pTsOnGic7aSW410V
	 iORzaJ9Rx40ehu7Rx1w/uZGeW95dg9EXKh8cxoxacmIOt7n4feYkIqdlomwGIM0NWq
	 xxREUfQgAUc4M1lh7v9U3eSSCnc8S9Z/3MIdV8O12X/1zE6q8u6QfF1QtEb54kqG6B
	 1j8t/BIdYzWZEzCnGlwMAvi89Kvq9goquFpfWssLPdqp0ET9B3ZA9X6v27hxMd373M
	 5fswjcLXE2fgw==
From: netdev-bot+sinfo@kernel.org
To: =?utf-8?q?J=C3=A9r=C3=A9my?= Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Cc: Jon Maloy <jmaloy@redhat.com>,
 Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net,
 stable@kernel.org
Subject: 
 Re: [PATCH net] tipc: bind decrypted per-node packets to sender identity
Date: Sun, 13 Dec 2026 14:02:41 +0000
Message-ID: <179717056140.3294.8593023704166031452@kernel.org>
In-Reply-To: <20261213135409.3851810-2-Jeremy.Jean@oss.cyber.gouv.fr>
References: <20261213135409.3851810-2-Jeremy.Jean@oss.cyber.gouv.fr>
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
