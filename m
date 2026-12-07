Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635948;
	b=Tq22fqYnZ2ZQcxsUXAL13Z3fgWKdYijuDl+Iz9VE4v4oB8toHgv8HUR9QUlFnnB4+PPu
	 nIiD51IfLhvECISDUZXRcE5gf1qlOVEyYjxVYpZ62fzlaVt63q1tSbdGDWLKRzWoI74xE
	 Jhc8e3I/bxFV5nQdtqTW0NIyiV0bkiYT/Yqeg+Fv2hOHrfVKHwDf+J0adNyo9m1zCk7HE
	 eJznvMyAWIjC7uG8VtwX+SxzbD5szALd+KEUdhM7ql6m59u3NXCe9DqDUMMhBaI5idHqP
	 sdhPV+ix5uSIa7a7tn3v3IOqIyNM5u3IehZAvh+6xeoGyUj2fwRPxtDhoNN3buvzyiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=KzQwTAPnrwOY2jV0Blej84pS8RRQjTUZ0m29MPwAJdN9V+4hqB9tN+KKwTkHfbhJchKk
	 MaJNapNI0UQyO63mHNqF/35olq1CZrcunxNyD8NExRT44bplox4ma7ILRXZTnprJERCRD
	 F49K7BqcSoL4HAfLxmCBC3TUR0lNk0cIE/e+BAi7vhwib0EYqheFSoV90T/WRKVLD4ao2
	 JbHWL0V5qNHBy0VY3Cz7nM5y/ye6nfqHJKhZZN1Iiav0hFe/PILg24Ixt5D+dAP9wZ5Zc
	 h2RWkCkZcEfDRH0TWB266Pd/JWsWrLgQVIvlU0TLXcD69B7NC9N9WT29/iMDYUZJvoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avIWLtJg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCC9606A33D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avIWLtJg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23AF1F00936;
	Mon,  7 Dec 2026 09:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635948;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=avIWLtJg3t+RcNUXDx0WjF4tjjWolLPRQ1cGK+Hl85s2KkxTOCznudFGxVReC9oPk
	 6vjUZQTY79CYOZjp9xEFMyvTxlsnYgbnyXGpIOXLa8g8ysPq1rD1j9nUWr2W+QlqE9
	 MZntGlvir9WsQBpswTBec3cqMcU7A3SkW89XsMbecZYYSHICvDhBkTfNkYtgW2lov5
	 BxOv22569eLlxaK9fH02kOglA9+R4OetS4VtcE/419P+g+Y6bP2r4NJspOMXB4SEpy
	 X8KUwkDDrcIl3YuhlN6BUcp+nK2YQtlvIvTPaVEyWMNzU33XyhchLKBYL7ZfzjZx08
	 LB+k+rFxAWthw==
From: netdev-bot+sinfo@kernel.org
To: Pavan Chebbi <pavan.chebbi@broadcom.com>
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net 0/3] bnxt_en: Bug fixes
Date: Mon, 07 Dec 2026 09:32:27 +0000
Message-ID: <179663594733.3307.11784348970405035275@kernel.org>
In-Reply-To: <20261207093307.1598229-1-pavan.chebbi@broadcom.com>
References: <20261207093307.1598229-1-pavan.chebbi@broadcom.com>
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
