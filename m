Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008151;
	b=uAPwzUp8nh7fS0I1zBXBe/hc39qjm74T9S2ucP7To2/yU9s0l1z0+ltRXSHxdd5vObgQ
	 lHxMlTWbT63KTDr8ipS6EWJAL2nxOSvWi5kiDZpO1NqaX54ebQ+hn8DMbr/dxKAWVxnxL
	 oZ9koRHy8snwCukeAKfukfBQRmKWLw8TCa3qzkLL70tBQ6Ej660EWUNmlbRolGIvdsDno
	 CKvOjkx8+PkQ1mYdmWFb84GivOfoh+JDHyRopZXJ6M78aDrQI0LB5Ka+5cZspq8ArWImN
	 qte1F7WROz6KT3j8g1f6K03CD7Q5fmySjYq5M1KVxjg8f9yJgicOdAYjKBm2Rq7e5Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=YnJptceAniIvYUD2EXJtK2JXtntwDmTOyEYaQM0Y+EEAOx/15VS1OBJnHvOYtBEWYfK3
	 5spRY4fn+N0rC0PVb0gi57tXS6SznKFcLZeHGi5/pObEgeYUGlzg/E491ezKddUpLY7Tp
	 n+/hMp1S6lB6ln/RsT1GBw5Ja8ZtLjfLDmNmPEMWYr1J/2m0y4b4us/Qgg8Qe0juTlp9g
	 dADLNUPIyPSqG6s1cLPEt8cQAbkfazDh768P2u2pyKXfwVp3hNjiPPzz/2/xWXzblSq/+
	 5SGOlgPO2vb1jMOwgELe7fr09v0AVvCT1MAK+iPJsqDAzpm/uWuXAfCqH1x02Fo7BgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7IrdHck;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76483606A330
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7IrdHck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243331F00896;
	Mon, 30 Nov 2026 03:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796008151;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E7IrdHck6dB/ro/jo+Imfx1sEQT7KlpjdzJFOHq/J5m3sq8Ts+YHMS1p7suZnCQrX
	 zFJd1ZkIJDvwLY4MJM2zxtiVJ+NmYL2Zzt7JNJ5crRxAQpmwv0TtN08LtonXyyhrnt
	 igIK46bDeI/xVFj5Z8LUpf5EMGH/4n4+aApz+E7vJO/+U5GpMMdGNKJkoOsCQc2IGV
	 BOIHQrJwySQRQWTnNxMKWGZ9nu53UQZatOxks/HLjS0bztCR99gws65GvvS4jLsVWm
	 yHNL/iPhEJ0d2Ju0OekLX3ecyWS49j0YED9P9aPgXgyHSOSjlAZ9GkH2NKTOMKnvK0
	 FvnflYzVQMxhQ==
From: netdev-bot+sinfo@kernel.org
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 celston@katalix.com, jchapman@katalix.com, willemdebruijn.kernel@gmail.com,
 joe@dama.to, kuniyu@google.com, leitao@debian.org, jiayuan.chen@linux.dev,
 lirongqing@baidu.com, n0ps1edzz@gmail.com, vega@nebusec.ai,
 caoruide123@gmail.com
Subject: 
 Re: [PATCH net 0/3] ipv6: validate flowlabel ownership after cmsg override
Date: Mon, 30 Nov 2026 03:09:09 +0000
Message-ID: <179600814965.3305.13080682738211081431@kernel.org>
In-Reply-To: <cover.1795693858.git.caoruide123@gmail.com>
References: <cover.1795693858.git.caoruide123@gmail.com>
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
