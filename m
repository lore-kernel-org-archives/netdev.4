Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795937642;
	b=2GkHyAlut503Ah3X5Cw4ycNqVHXdf2ux7rT7rMNM0ZtQrg8Mz+VTW4511t4kGcukgPhf
	 ZRGyNFkTx274P1s2uqc8hlKIRobqw5yLv9aFPmiVpUBHvfg9RCtIEu4EVpNjfHIXQ5T6p
	 Dvq4vuH+uU/ieh7WbG2nUOUXlFOKopgagiL/9Hosx0oR05t2c1QI/lS1cP6THxgjtM5w5
	 5Ir1KyGOECe0UEpPNwT3p4+VjjbSMgNte2NZXsfDi8nJNgeCkaYS9yVFJumekwn8byFzz
	 vLf/qryYLsdW8FUbekeN7fDI8n+qL3Er58ymp1eElKrITg7qJwwWYYz+jpPuJ1qh0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=r8qkteUi41oFCJNGAdffpyB6jCkn0Kdrmvoa+/peyV/rKQAcuoG3mTJ7/0Gz5OXdvQvr
	 RfpOMJq22pKz/9evJ+lqv8LYwBSOE+Ss6pRtU1F43rn0E7K7eisyyVMVKHGXWTSJueWr/
	 8liu7oV4O5Ehfgq/PjJiyPCAQjiO1Lr/NcL+r6fufjgkm3ILH0BT1wDu2GoMHrtrBem8Y
	 J934Y4Ac5WjD/E4ebZ8+JmfAIL1K7WEIylvaFf81a5RRyBqWmvtMtIfO4cZ2xAIMKhGkK
	 iMOmYY2r7ZuwUOi36UPsgWXmpJwJ9to80CPZZeZ+FcxZiokSchk94AhQzoXsVWK87Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BE+g8ekm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5215A606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 07:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BE+g8ekm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C7F1F00897;
	Sun, 29 Nov 2026 07:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937642;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BE+g8ekm0IsWUwKAkCvtucGt2HVTkhXAl+TeV4iKq8VeNmcchPsprcn/KdOSXuR9e
	 BrPiyKUupmHH0meMa5OBfsy3n9byJtDIk0LnPwdJ6UHN+0SwQiLI7fmPjdS2jzV+aL
	 oGomiPYVGg6QmKu1Aag78EPz5ykjpzDcr55w2KWLU1RF6JxQpCrYnMviGP58d/2ENe
	 Y2Yp82ZN0eqCWa8YkdwtIHbd/20J2n+hI/QCrjpPZwpQfIid521Fii5C1xZ/daT9e1
	 KCDVVgpLRHo6hO2Qu3Ks+MR/c8Da0UrKayGR+75IOR81xR7DkL4wRo6DCwvZzqR41Z
	 TLsm8cnZ6E9Hg==
From: netdev-bot+sinfo@kernel.org
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Timur Tabi <timur@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Timur Tabi <timur@codeaurora.org>, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] net: qcom/emac: only disable the clocks that probe enabled
Date: Sun, 29 Nov 2026 07:34:00 +0000
Message-ID: <179593764092.3305.9171344435636509835@kernel.org>
In-Reply-To: <20261129-s2p-v09-v1-1-6b488c52f34e@mbzuai.ac.ae>
References: <20261129-s2p-v09-v1-1-6b488c52f34e@mbzuai.ac.ae>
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
