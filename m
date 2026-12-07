Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654921;
	b=iN0jITqgGLvJxTWp1dlaMUYfIb5uViwVtOWqrHA1WY+HMKpRRehdmgN4hmmkd2TcLMFe
	 T5FnyVhZwoajek+3Ds2KUmMrtff8sXFelzHSlXtj0fGBzElcgqKkUGpszsHo71xs/oLyw
	 DC6rktGrmLWFgohltiPr9VXmRU8PsrGL+PcNKKcO2JLtxC+EBfEgMXIqY9qot4KuPfWnT
	 cJrTq+oU0VG4aNeoZK5rd7PMDDSaYQWHnSbUaUBk5XakJBkEGr74aaIimgorG1UR2Pgrr
	 D25Vel3dhhDVCGBM9LCimgmUnXONOeFgMTjMFE6qAQmJscmYGPGIOEYlSMaiKgG/WgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=K83pYDjHhvqWBMbGGPXlIBrfKrjKkYnZP6RpsCHvbVdQ2GRIWpKzLJdBbiZi4J7EZG4n
	 Y3GGbd+84ElJadDNOHGmHRhasqxsAZ8t9IyLZeUpkGgKIXYSFUMIGGz3faiPTHqj1v8M2
	 hjvwSeSdvPBUPych9zcRxci3Qtdh0iZDwpfzyM/i26JeN6Jsy6SByE3sL/DPR7cJ5gHxl
	 xmcZozIPXIXq3zN0OoRHhMsB97XvM0W8ltypLxfFWBkDvhIjSIKjlatEXvDIAwBRsq9M6
	 3RXCC2O1Wm9DU5MZKfjpu/5PcY+wFQIIxfa2Pt6VlGswQ6ZWIPiiZk/9FHT/ZGC6xrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwnaTt9e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F46606A335
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 14:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwnaTt9e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2432C1F00A11;
	Mon,  7 Dec 2026 14:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654921;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YwnaTt9eZK0WWbcTCYzIBaZ4mvZ4rVuQ1iiEqR0/fyWm2da4fIGuYTSopfCAE6+lG
	 hTq/ZsoE0xvaoGRIqv7Znw8cWbvuerj+qU3A+K/1sPwXx3D1K+HjP/Of3UD4xULohe
	 c81SXgOnQaDVgf1sGcMIV+8ZACFiJk5YUB15gXAr8OTsFcYaAF/1cVV+l6p1ZQ8dIB
	 0uAO1ayx/uoHpjukhvFwyMiPtFFCg/w70MaAXLcLuccvMsPohbop/ztNTT1hjaRQei
	 23lez3Q9e1JArNvt61LNXaS/hUYuSbJZkHs7lnRJYmAC8BheZfJmTrMqiQIGWQcFI+
	 axXaT1/Z91YaQ==
From: netdev-bot+sinfo@kernel.org
To: Shawn Shao <shawnq1@163.com>
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH] net: sendmmsg should count messages before copyout
Date: Mon, 07 Dec 2026 14:48:40 +0000
Message-ID: <179665492066.3307.6990120928594525987@kernel.org>
In-Reply-To: <20261207144312.4092480-1-shawnq1@163.com>
References: <20261207144312.4092480-1-shawnq1@163.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
