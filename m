Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830146;
	b=ff6V+0744hhHzIf+cEtK7Y2hkupy+7BQpP99vIzeK1OF0sXVs9hztlv53onLBl6GNUzZ
	 lnnaLcImnkvNhhRxWslNVlEtpxY+e9DLn+QHzc96fQ+QLbtj4KxHqt5TN9ZQHi6iiXCC8
	 8UeubzgaG2mw3RCHzjP+xjdcBwlgg1/EGj8ceCr3ZifbJ5ATiB+BXXUqK2sDgRtno8ada
	 V2RmVlz08Qy9FZCMo8OLN35r4wo9gufF72lbSo4sfRjfzIU6YrKP1vb1Nz1r6awqa0skp
	 G+ZOnviyYItV+DM1+ddLyd4BfCsrG5kh7/YuLmn4fQonlsSMa3m75YLhW1k/hYId+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=hvQDIuPW9Nbaok6fUxAQgFLQg6C1Dmx/LpCtA/VAbCoHWxINCzJ7eBoI7RvRc3cCTjoc
	 25CWAdNjcPMFU8+xepVZq78y1ZaCmD3U9uaAnWGTcgHui4I/awK4sAvItrDKEx9bsoScm
	 hyCpjo+e2mRCwNvLdm9SbvKK2IRNlG0byec7aFOENwZjPDSp9jFsYKEOppwu3DLbW22Bm
	 FA0XWh5/BZCIzHmZgXcYrCB951s1b4reOhqU28MaM3tjOlYkZZ8fXxQr84kq0chXb5KkQ
	 Z12hyYbqckttePUyB+BjrBlFfHaY9zDr1Tj7rmK6mx7hnLXBXYAqdVrGYKVs4RBUmaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS7v84Ca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF268606A33D
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS7v84Ca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 511031F000DB;
	Mon, 21 Dec 2026 05:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797830146;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kS7v84CanmeuiwzSRNy5X1QYwMncV+qkhv0uLcE8yOukD/IC9mLNFhPBK8AlWic3m
	 fDkeY0RkdGXSc9CMLpYk7QJp31rq5+d34SfKkCwf339Mj8Uh91ja+nniXpF3rlkrVI
	 INmnul/wbSCxgYTlocjNWUOfLXydsmPurhVt5G2+skBV6nI3a4tEKh8EtKn+VnZpeD
	 rq1LtPJB6vpyXw/HuWKLqQlDIf6c1m7Ln7PKXSc+p8a0YjEh+PCKLgCEudmyGpl176
	 nt6JwpZn/nDMUYYxolyXtjDL6Dc6QwUmGD3d5jkyXx/7Pwrq+SiUhkvxTfcQRrhJlV
	 7aeJ946zSE5gQ==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Sabrina Dubroca <sd@queasysnail.net>, Jakub Kicinski <kuba@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH] net/tls: replace smp_mb__after_atomic() with smp_rmb() in
 tls_is_tx_sync_sched()
Date: Mon, 21 Dec 2026 05:15:45 +0000
Message-ID: <179783014591.382735.9873554046934045445@kernel.org>
In-Reply-To: <179782992659.3852368.9851485838714608241@otcaix.iscas.ac.cn>
References: <179782992659.3852368.9851485838714608241@otcaix.iscas.ac.cn>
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
