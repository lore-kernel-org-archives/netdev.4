Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798306194;
	b=kFcEbcLHFrO06r8q7BTJJ8S5aevV7snvvpTWROtJmuTUPV6D8zEJJXSPgxMzlMsOtEBo
	 iPuvLUanOOk9Yoy2haJ63cw35C8GjHzuRjft9afQ8uf7DLI/uGfbxboeD5czehLGdw1cf
	 WSQGm10xlHDMdqXiiAx+mSpR6caqIqiWMMkz2XbTsQHerMERgsC2pv1mGc12aGfNp+EE+
	 G3SCv/H57WE4PTFnGqn7f8BVeuTGHX5sL7sJl7KLlAmvg+4H747OQLpl1QY/LVYXlis2V
	 mf9TmJJJJNOc9Q/vCXHl1J5vrUjOgtjauVACvOJKb/+eD/VN1+BZ6wlMYe0z9T5siEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=29Jq5rhG5OB7lxF3SItlIpTUTWVH4vtZrDTogIigMwk0yB+qm5PYf88BEJmZzT/arOYu
	 u9QNcLDZLPRHtcyeAi8WeUrDHat5bjA/AWIdr6hHLgsYJ6Sz6bQ9gTX7RWQtQJ4olE91c
	 lKAg+D/MAl7zvi7hdEGc/iuNDfJ6B+GIgc0+0EDXHlQOOLgRqAw54MpMCIgJik4cR7mRG
	 XlRuBDETMVeTDrBG5aIDipHo43DPpk+2E+oAtZpbbfD5tYrVbvMSAgiFUXge4Ubki53I7
	 1PyiHpdBOLL0V+G/A339DwItZxHtxvVSngPV0C+KAkmb29ARAKrcRySKTzkbvFCYnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xhxj7V7u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46AD8606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 17:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xhxj7V7u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F110C1F000D9;
	Sat, 26 Dec 2026 17:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798306193;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xhxj7V7urMJfT5Wb+vMpUxlTfzItCGnHwZwjDkTjTyBLLMdUYeCzTWRtIdP4sEA0y
	 GyZ5Mt4so5+wXS6+7sC0+R6CW+NGprgBw/Xxa/8imVTpgchlNru++cjBfo8whxF4od
	 vc9FV+9BDX7+UDLRymxlOTU040IAc2QrYELaThFj0UYKDra5GvFtDZtQW3oGHzXEq7
	 s8acJs1FsYCdmSmYFIu5gSUsXmF7aKOA7j2g07pEaB8K5guzjk2PJ4RfIGZcRxlvxz
	 mIsRqk+Wvo7xaw0JZnHbUm/YC9oHDo+IEsbYkDqWinMYWx9OKZPbuF/QVhYpWNOcGT
	 //KtqxS5VIjqQ==
From: netdev-bot+sinfo@kernel.org
To: nasm <kernelresearch@proton.me>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 Jamal Hadi Salim <jhs@mojatatu.com>, "jiri@resnulli.us" <jiri@resnulli.us>
Subject: Re: [PATCH] net/sched: reject re-grafting existing qdiscs onto
 another TX queue
Date: Sat, 26 Dec 2026 17:29:52 +0000
Message-ID: <179830619252.3287.2805089546122173774@kernel.org>
In-Reply-To: <7A-L0Vts7lD_c6_kIqAQGoW8RGKzQuxep8SUXWWuK09qoRSjTYP5xUEJ1MXu4r2g5pjlQlepGd_voPVshvTt4YrIlkDbPXfRDnI679Hiw5s=@proton.me>
References: <7A-L0Vts7lD_c6_kIqAQGoW8RGKzQuxep8SUXWWuK09qoRSjTYP5xUEJ1MXu4r2g5pjlQlepGd_voPVshvTt4YrIlkDbPXfRDnI679Hiw5s=@proton.me>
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
