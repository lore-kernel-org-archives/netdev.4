Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356639;
	b=YwNfBjB6HGLVpAGy6+bnj+4UH8yMDm0Mclkb6fIZ1CAGY9E7qCJtQwU2O2+8Gy1TvZe8
	 Y+aDI0FAWU1D7nH80gIXFDAbAYRFjMbXgNNA4TyCm6NZcTUA8ZVeKc/8SYLjOMsh9uE5n
	 rPKa708nzNKT9db+yVJtcuwwijvADPO6oWV6LGvTNbtdO0CKfQrxzHzD0y4rYkRs/1SJB
	 sXcoXdafl9HwyZpffh1n8NNyDqXYY2SrwWnedOxfW/XNSlaegYlnJgN1Dszff+q98x+IS
	 YLP6HJb3DwTa/Um+zhJwex31mwRFJWDn8VwIkC2N0zBmVV5O9U02CRn8EXqtVlFpH5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356639;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=eCh5CQpsL/ucb/oUrxSs5q0MvsryYmWc8izeM2gfwnVeSbek4sFbD4/YIBYlFHoIj/4T
	 AW9gnbM79UpVmJNFBq8ryoAFMikA42IhyWlDoTk48Dq1qXf33gWN7EEKY3CVvqZYtyzcZ
	 ykxDzC7wsnhzmi4kdC8PI0GILmN4AWRBpUcpG/8bZVNvTTmIKddzwKDvTAiAo7cgMmuhn
	 A6z7Sf3qRJLdgWhzORmGj4qNtNLoqyajeC1LmRVcTDhWikh+HwW43IMUKmXm5GcjT8EEr
	 cw9JYIa95xOa+ZUZRjiO8CLzj1HrXU+P7K0OKmHkW+y9F5JDQypuvaENGQ3rPvi4FEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJ10inu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C089A606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJ10inu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF84C1F000D9;
	Sun, 27 Dec 2026 07:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356639;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PJ10inu0s13ACsp+U0nry/6cF3vgSSRe/vPuLNhp5tszWMXtYcA4DNgvq+qT8ZLde
	 lB7/HWSBuzw+wgDlYmaUDFZzLbgJhUSpT49TN4tyPBfwkhWgWjFJCFbwD0uKOb+xZC
	 76IQaL7FfQGlQ2Ml5k4k/Oelt4ZE0RHCxd8IUjx8FSYngehaxKyA5O4mYPH1lUD1/G
	 +F29FKfKb42teQ1yTSQs9gSZDTE39CK8FIlExOw1m0qlTyKrtg/ItYs7ZJkk88CzS8
	 dUupQdaXyJ+HCMxP5yKYpVtnffYo4C+fliDrPpYZT2VB6SYl0P0Lajd5OPJGP2NwxA
	 KWj1V9E9UEzuQ==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: netdev@vger.kernel.org, Sridhar Samudrala <sridhar.samudrala@intel.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: 
 Re: [PATCH net] net: failover: include the network namespace in slave lookup
Date: Sun, 27 Dec 2026 07:30:38 +0000
Message-ID: <179835663834.3287.2183844258030803398@kernel.org>
In-Reply-To: <20261227.bug108.f36e7f09217db6ab@jaeyeong.cc>
References: <20261227.bug108.f36e7f09217db6ab@jaeyeong.cc>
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
