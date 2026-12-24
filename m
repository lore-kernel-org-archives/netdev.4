Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117489;
	b=IjGYo/FE021QBJdbadAWP6DxvvN4of7rtrIEgLd9W6FX59qxS42VeMet31bUvl/slhfd
	 rxfo4lKNJt64gQYgGVbn8m2o0ZeuVVTiCirCzW9xqEXJ6rVRFkjwwSfrBMbKyVJDLBNiT
	 UO1B+yUzDKt2eJ4lxlVWGNfvSChiunQB6Pb6ur4Fg0YnfL8jcLBn1cGe9dOCae1BL6FCe
	 Ljg14TvsuQ+oEPWbVATsmTB4CHUGGwZzi5MGMx6gRcH7p9ESJ/dwT5PZwt5KN6iLHVft2
	 0w+lE1GvA0X8l/xzcPIZlEQi0TO0p34dMIopxhEDqLOaMWwgjsTA4v150F+TeiUVcmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=5CbPBTgFT2WtTietAywx9YowL4xgATYN3Y9VL9fVmQqYILZV24uX9vgWeLPvAk1WsVni
	 dbqRphQd2Vha15orLmAzrmAYn0NlunL3avwgHNAeFTR9UMfqWuEloz/GnBxAMBj2Jh3Mw
	 Fv+c0D3IadnT4aHrDx13XGLMbQ5gr0U8y/6v8cZS4Lno/w+Wb3VXNjh8GCAAi51fjpgwM
	 qsyGyzlyaGptIeIkh/jzsKSnr8OCCC7TJYi4O4nxUmxRpBCefwsiXVA2n2RYsll3262fx
	 Ur19pm5ujuYxtjjxi+m1LyUSRrFxJxrgc2w/hRMhvsPM6vQJf9mRH7PYPeXWeMDQ5rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTvYKTMb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCA7606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTvYKTMb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2823C1F00AE7;
	Thu, 24 Dec 2026 13:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117488;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mTvYKTMbqzSX1NiqYfBbXU/22jTWZ+2ivzWlKENo7dZWBCZ6nVGs3leHZW3kCfW+7
	 BXjczR+8VDOK0wlSDaZ0s23TS4vOcmIj+5wDjaQbhBeiiLjOQXd9+5CjCeUyue98WG
	 NNbmj7GPaVDgscyLuzHcvax7ozIWjlWcnZ9dh7Vq4QCj2nWZ5siXHjxEm28wI4rMAZ
	 Ub8yinwz8euJHNvDIAskxytDIycK7j9ecB/IydUupXeKL7tQ2s2/SQZPg5Df6a+JW+
	 v8mfmikXQV6yh35DdTb44dPOaqW0QR4x8hHhTr/ZVSUtUJcknSvL/x6q6gtS64fOI9
	 uUIQCI26HArew==
From: netdev-bot+sinfo@kernel.org
To: Binbin Deng <18983559317@163.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net v1] i40e: Take mac_filter_hash_lock in debugfs vsi dump
Date: Thu, 24 Dec 2026 13:04:47 +0000
Message-ID: <179811748769.3287.7288047261079258077@kernel.org>
In-Reply-To: <20261224130132.1681505-1-18983559317@163.com>
References: <20261224130132.1681505-1-18983559317@163.com>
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
