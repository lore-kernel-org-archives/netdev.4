Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611094;
	b=GACbOWJRjfzCFgd/7YwFa6zZONnbGIIolwIeX+HAoc3ek27ZA3v2k3E/9O7ZRROuRO2s
	 t/4CJVAVEo4fKGpKS0y4prLYZuBL+/80psDJMgWZYC+RDLNIgPTyt6YkmUeaDUWXtM9P+
	 95uKzx7ohFHIgJww7Hyty3yW5AHPKb38Qp/hF+/89ASm6OgxgAFrMfENEchJUKhbL9sIm
	 RpY8IqZpO8aQAZwY+sU9kWewW+joVi5SpijVIVO0D6x4+7LJfgKt9aToQBVOaqDkNIrpB
	 B3wyM4dGnx0DDBLemVLcSsf/nCFMhQoNMV/wNA7MkYsgAIDlVqvj0wkpH6+pAcwsaeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=At+srTbmiSl0nE86jy7fU2CJhsdwe8U+yCu/HESYOicEDfdWSxF7jFPlVrhLaLC0sCH+
	 8n2nxfciuHk+u1CZhb7DqeD/LN0wdSNNx6Dm7+JFEFd4E0TTgyDlF4SsEMa4NAc4inbXF
	 xnGC+BtJjTi9Gt9b5p73wqeDxt4LJLit3g2Vbi5i/eW45R5Un0FcPIHkw9IUrbEQUovsi
	 T4kXfqrPmhDmVRGXhgZpCNolUvMBIauEMOVhFzwHqYq+p7IHj72G5NZgKuQyh0OuX0X4G
	 Bjis3OerhHNXAPAuuYt8Lr6e+6KkCjhKPjez/YhBMWBGzGZ0zcJT3a6e9vaGh4W+eyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeKPcUQ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8865C606A693
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeKPcUQ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8191F000DB;
	Fri, 18 Dec 2026 16:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611094;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SeKPcUQ0h3Pa2KFNVpVxsbH4dVwuUIFD4DU5JEJajRGNIbSr6Fo4urg3iNNxckNr7
	 2VmuU97Meh3oGoNqYi66/DGAGb3tM7Jg64BUSwgH7KfV6tQyK1FAuUd+csA4KsCAcK
	 /yj0Fq2XVdisUBi59erlPFSetxSV6nx+RdM9EP8VYVCs2oEQ2bCHi0TYNBet7nJcRh
	 QG7cB0Ob9GaRVAaSxJXFX//uzBuVHXCnnIh5+4tLnhLBfqK80tV2KUGwHq6I6MOn12
	 t0ZTlubGHPFTzGQ5/p0CDB8Q8weZ0Msyc+cC30RWL9CFzjKwImSJav1ut79qqscqe9
	 pjyE7G3jOJSZQ==
From: netdev-bot+sinfo@kernel.org
To: Forest Huang <foresthhys@163.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
 Harald Welte <laforge@gnumonks.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, osmocom-net-gprs@lists.osmocom.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH] gtp: unclone received skbs before building echo responses
Date: Fri, 18 Dec 2026 16:24:53 +0000
Message-ID: <179761109317.382735.13244027608601832941@kernel.org>
In-Reply-To: <20261218142944.157934-1-foresthhys@163.com>
References: <20261218142944.157934-1-foresthhys@163.com>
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
