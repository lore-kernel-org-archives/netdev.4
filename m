Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216071;
	b=0xr5t4yCKSIjhb0WGStixZ7O/8vS28ORte/EIm82y7UcUNDeDQebY09P3x26SPdVtP9m
	 jYxAs1x9UnV6aFUGwK9rTJ9pa6C5mvGeLcpnu32R4SdfB+7jU5im4Pk+YHMOQMPr5/YrE
	 OHXiuiAx+bLVvIkfk5MCLcxEpssh3zySJYi7fz2STQqNGW8UioQaLSgQktmFlxVs9kSNu
	 0vUynWC5MMHNhLYKtex/JLY70hx2A0ZqSM3RXWCLYRtppYniBp2r7gr46F78lq/5QgHYl
	 v2OtqDQVtMDaq51ZqD6kNuy3OiLRYWr9MIs/1Q5nK7QRyjTaVGreaJHC/sD0gbOkybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=NSNpdPwPIpxVN4p4hiaDp2TOkgCSJv5NKcNLgc2PLFBU4hcqQlV6Gv5diLjSEFyOK9GK
	 kWpps1RFSOT/Xrl4vqgKpEushW36rhb+Dr8FKtBVmGASoTpT6pe4nY28deP8azzw4+Zvx
	 bHg/UPwSukrEyrchmnRwggMEdkfoSEcHgOpOHPj4tW4qvdRnUqiBJAkKbob4uLwR8c72N
	 5t6gPiNrWnt7dURoj+O0C9X3TjA3+TejQCjs0Mw6SIk1nNeuDxQjUkMVSe7CxE0WvVV8e
	 hLiuZu/TxBJutmkPSUCzoYcOu4sRRsfsHnUuG2H8uWICCDMLPzuegi3I72DmBRnmIcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POpItebd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF08606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POpItebd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C701F00893;
	Wed,  2 Dec 2026 12:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216071;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=POpItebdbpOhXuP6K4S9NdPrXHygbh/5ucR/ijyuT9cgeZ730+SNC50SluxYxv6iR
	 1ef/T2OHnf5JKLeQ0ZTfJeZVqvAs1fEPiOYVoX23Eqvfwdz6v4Hz1UYdQQsEPzEhx0
	 EU7G/w3PQeVR/I540DNFBfiHuDDj6dAa2S9DyucOKD6ed6YcWSwlvyI+l7JTb+Cx6/
	 aV31N0Ssk3x4a6ZeN09NLSZIeCpNfiZI0LQwm4qAcAJRhALCSS7/PsVFyhMOpGLyc0
	 Vpgghv6ekM4kjngckEe5hd8nkyBQ3XYgwQ5PCXNmfr30fWvCzuJrWM5vJx9dCQmiQ/
	 Jw+HKouRC766Q==
From: netdev-bot+sinfo@kernel.org
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 donald.hunter@gmail.com, jiri@resnulli.us, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 Petr Oros <poros@redhat.com>
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
Date: Wed, 02 Dec 2026 12:54:29 +0000
Message-ID: <179621606997.3305.9895859089789760409@kernel.org>
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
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
