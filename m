Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668711;
	b=Z39KSyKblo8SqiiV1x4E2lwQspKrTJLaxIUaKwXOuryBwFF1Ed7/Cce1FEsFAUeo69mz
	 8d8fGezNOuhrjdPTGivyq2nxx9u6HvxfwjF3RseVk96sYwVgG8PhrMM3fyuSEmaZuCGY0
	 Xnm2IHuFyax9k1NwSliKqOZDwz3ZqjcPLyRpXiLFYI14frXZMLNyJnzqvxB18KANbBOfu
	 ERAStjAa+dUpmku1R+/mt/ZdLMWsthdrJx7qQrf6IMMJv94I4ipfauVCuzepIVjhk3eXj
	 Xbcuqd5BT6ZGu0/I481RJIQPdyWzEJGXfWzfN4/F3Lzu6V7mRDwOTFXp4Xv8yYyRKWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=x1Cf+fkQKIzMDWOJ213jUbNB+gSuk366Wy/+rUwzCemI9mCJQYq0cbqmaOau8P77hqC7
	 HKVaDHIMYsB7aTo/zK+DS/JPBABRdwF13x6ZD0CiqFUulbP6pKTkt5SqZ6PH4KPL9ythe
	 /XFSyImfrGdzT4LMhM/3Mr52DXgNs3T3aapQvSN6/iAkAfbHmlRh392EjCp9Rowjqe9uQ
	 N8Gj2lO6IsoDb2MF8W+u1EJ9MIqt2aQWmlw8KvPqplr8BdMyHpWX+rlHb5NsRMTjB19oM
	 VMPg4WjlsmD91K7DyqGBhwPUO8quT+fRQKH77PQoTtiwkMwoxql7YaUEQ1XoQazFnIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+0ggGAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC7A606A33B
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+0ggGAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2B9C1F000D9;
	Sat, 19 Dec 2026 08:25:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668711;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+0ggGAlSRaMH0QOfYbuAkuIUIDEF0PaDS2n1qCYAAlBuDHd2GvL0zZIIMCQHB96g
	 m/iMGI+gF3xLS4EkhHgQd+E2ab9jK0PKYoZ+hxLVgiE4Mm9fVddQLB1nwkjPortz82
	 r8tG0KZ72dBuFvMeNjrLKG+SiyNv0dgWnywe6/VESOMthQhkFERgENbDuvAdm5ca4V
	 1GbTuUhpuB81nE0yfDjcYhP2tbUrDZZk0Fzw67P5DW0020ZuwtCYpIvHZJf/zmPDs+
	 Ve8BbPXkkcRbDH7JQuCkWVJN1Ab9H+J2sXQGg/UeTsz7tEZNEKYyEpvUp4oErigZip
	 zMmsZIMuttb8A==
From: netdev-bot+sinfo@kernel.org
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 rmk+kernel@armlinux.org.uk, vadim.fedorenko@linux.dev,
 vladimir.oltean@nxp.com
Subject: 
 Re: [PATCH net v7 RESEND 0/2] ptp: serialize requests and stop active EXTTS
Date: Sat, 19 Dec 2026 08:25:10 +0000
Message-ID: <179766871018.382735.17993334834412974301@kernel.org>
In-Reply-To: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
