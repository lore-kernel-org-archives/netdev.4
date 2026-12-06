Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598464;
	b=FAT0u6pIbNN2PMVuNsu6YfDVLQByNkQJ6GeUCj5qe3jyRfxIlPs18to8p5SALfVm2fBM
	 Yzx1QiUdWito+XjqLlkU09z5+FGs7Dvrx/6OoICMG3gRNJGwazQ0jcxHduG34noy+rI6z
	 9VzRipgmTGZptRdTp6J4tUcG8t4FG0wJ6VhoedwK2fbmcw9OQJXGUnqDhRZh9cZKKnx/J
	 03H9YG6rkDCttP/8oWCEPaTcXzMJt5saq0S9WMANlpqZQD0Rn+sqL7DUPc7boUT0t+FX6
	 UU1pH7j9bQCpXUecFwF9jr+CNyrw/sCtIqRZbJ+yjUBu9BN/PdTkXohLR9J+ob9cDsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=SXPb7WUUsOGOwx2R2Eeh4r60YzkN1AgiA4LGgjery6AQPxeUEEqZEodzDKmwastZsH7K
	 b30M6GsMDwXR7Em6yZA5wobYdx62I4F5/VCJF2Nf4x9e0CReMtKVXWPohR2AmtDGdO8Gz
	 B8PgXH+ppLbcq/TbT49h8SzR4vpIInH6c61dPWMO4FRaBgwh2Sg0Fbk9kMgC93CydhaaG
	 932+NTuMycQiheru8fKkoxWxtLds6nxKBXztENuf45+LPtoofWtXtHKRa94Xm9PrSK2uj
	 ZJ5Prpk1+Nzm3Qm1kKSoHOI/15Ui0pxJVeQtJmtmU6sm64XINfV3E130Q9U6IJ0MYaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMjiz+jO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4F1606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMjiz+jO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7A8E1F0092B;
	Sun,  6 Dec 2026 23:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598464;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RMjiz+jOwElzILSyBRvPgd2Z1ET+QLsJQJMUXmHGjAmVj3ByQSBP9aBLNxMa2mSpw
	 rWnCbjGfU2sdz+zlhqXBFBmSHoQmso47NebXsBDcABD+iuzVAdGTN6F/3y44ohUCZI
	 VJzgWtxYQzJGiQqXFlhdJFxhdijE4H5BP7RF9IZQhOuVe5ZwANSf0TvPbip89dVN2t
	 pCkKx0vNLRGo0tSi9LF/tg8X3+oSkIitdMTYH37pDZXcCizDHebyOmk1fMmZqZAfnL
	 ymkijL7ubIc/UoKN9A6BAYbF8W0REZZsF9a+eGaQ6JJO9Gs0ILzXwanOkEhve9zIHL
	 JpgcLHQuxDmcQ==
From: netdev-bot+sinfo@kernel.org
To: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net
Subject: 
 Re: [PATCH net] tipc: fix skb leak of inner messages in tipc_link_input()
Date: Sun, 06 Dec 2026 23:07:43 +0000
Message-ID: <179659846339.3307.6141765519009535126@kernel.org>
In-Reply-To: <20261206230206.89095-1-mohammed.saad.alquraini@gmail.com>
References: <20261206230206.89095-1-mohammed.saad.alquraini@gmail.com>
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
