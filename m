Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101302;
	b=KVMUcEbVUJRNlMf4fWGVOaL1j+Q9RBuDdgmmfrbtZD0dRdcfFj2CimT8/FAC/A7eOrM7
	 f6/qTUNdJ9GFf7yVd/dcok3kPzQU7XVEWpHjop4sChC1Fc1VO6NLVX9lIrNh3B/YBEH5W
	 WBalrPrhElx53j01fWYcUSjg7ankOkp2g5oP0mrPQmiyL01HHX+Gt51XMS1Q8ZzANPnPB
	 rQVIR9jDGbB2HzNOM44glboJTIBmJlPjPxNFCbLv4SyQ1PzkuB8O16URRnAOsEo5QFc/0
	 AorBVSueCW62QOPpfQuwFVedgj2P9W8GnFHYEiFIiGeOmv3E4R3Shll8aafM1LEiSgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=mWVJojz7Qqk7C8xOB7lJW9qvw1uwa7mxxOb+j4l5/xgTvnbeaogXLeLCMxZUfHi1x+i+
	 HgHDGub7CmO0POfTmCxWySAg5JY7xc9AQ69PgVsMKYuZ/22XR2l7shTmbt0MGKoBGVyyA
	 HzuFz7Sl3Qw//5RmY8yJp9LXtbgFETh4Q6FZbpJ5rX70krTbg7RtX+NWsu96gO/gmmOJe
	 Y1ESDQzCKul1uREDBs9ZaxjFOSy63fsD4CTmQi1yRlGot4WQP27z9myHOA5IXnGImuHGE
	 52jF2aAUj65ADjtjrEYdkHFJ9J1g+35xE/4797soKKcdi0wFtBkkeQrNvJWGyzGRzcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOOizHgJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE263606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOOizHgJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 199081F000D9;
	Thu, 24 Dec 2026 08:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798101302;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DOOizHgJFy02l4RG+8AGHK09ERcVErhvXvq3g10KYZ0X4YvV80HwrWF/vsltHovck
	 3iDx9uClscRrTQMMCGwJQBZL+puJ0gMoo15CYcwQlt8XIrYjb4WwP1u2j6p+CBjni9
	 3R+V7BmhOGnqkKoSjzuDGscHW0OEv9o6J8IGN+M5gkCVf5lhR4yrQXWiz0BTctEjJS
	 IRfC+5Yl/KCgWXrbXFMwjhhjk4zWAwKLnIJzML9h/u1WRvaRmYOtyBZFQuYvlkWKuN
	 wNv06ggwXtY/tl4rXOR4letwtr2ouOKdHvP2EPKG+oaARZje7tI4JJ3PRNZwVuwbbG
	 D8VfPXejJ7uGw==
From: netdev-bot+sinfo@kernel.org
To: Tung Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com
Subject: Re: [PATCH net v2] tipc: reject message whose source address is local
 node's address in tipc_rcv()
Date: Thu, 24 Dec 2026 08:35:01 +0000
Message-ID: <179810130157.3287.4577202144176597418@kernel.org>
In-Reply-To: <20261224083237.165750-1-tung.quang.nguyen@est.tech>
References: <20261224083237.165750-1-tung.quang.nguyen@est.tech>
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
