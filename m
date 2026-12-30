Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620904;
	b=l65MY33LF137Zbcr+04Hlwl2Ijcwd1wKlVXVM9p2ULJ3cgw7bXxi7y3XE4M1WlVvsNJ7
	 f59MOM3EYfomyuor4Rp6ffeIGfrEy3bAoVRDw9kzCKY5tHDHtqyuS75HYquB2CHX8xvvT
	 EAhkH0wjfeNXf55oylJmWWOZJv7aYcyg97C8VkkOEtYOirWntvFZx/uHPvmKXfIkxRguK
	 BTrZQ3q2ruuMzKGd6hk4cIzM7HDwqv/B8Xkecut4/OjME7NFi+8psVMKzRdFrOrGKHPuQ
	 9Lvo5cDyKF+Hlxfo1iSQ6lttJpRuugXG0HN8KwK0zUODRfJumx6AuAu3coyKt76DHZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=imFDpKGW4zURzm9g/cDaCZN6n0soyTgX13GB/t/KJprJD0jSrkIUTTnqQF3+Hl30vbOi
	 dXXlFCU2IltytH1dZOG50itpIyHBGcAQJiXSmuEpZJlGZXsTstwSpWsFoZoQ27WVMIL3J
	 gEEO8Q0pOfz4l/2wS/F6yXyY6srboRT/bQQ4n9HXSfgM2kt7zrIdVpXWzcj7SN5Aj1aXU
	 vegGqotwlQiJaH/BivrHHzLHmv3K/gTshjwt/lisPt9w3csVneuXpHgtWumwb8inB7oD3
	 zkyMtplF5Fzg0aENMVgi1VXsFNjrI8JesSzoJiaWLU8zdbADejLURuGVvV83euxL21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isKZVCdz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E862D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isKZVCdz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2CE51F000D9;
	Wed, 30 Dec 2026 08:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620903;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=isKZVCdzyB7hVGsWTq7Q4/I1G6bEQ4HmzEbgXYKOA5XVnFIBKU74koz7JcQu+AvdX
	 WMxK9uzAOq9kdcFXocKadjGTd/unPdyWs6l6ZZloU2CwYjQ0sfEq+gbX1K7N2bGYSW
	 jxWcZZQElTOljEDOPLjEM+V7lU2mhizwAy4k4iX2sjQbNS86kSy4cFnEwJmQaJkBTS
	 idyJWZWFYe7gGSJelNHCTf9+D7Y6er8xezJSMu65S/wqmKvF+K2CYoPcqN+Zsxcs7W
	 +2/9/JKGyDNFz4V/Q/TchoY7B5mziUn+dEUc1ydmfxocT2/vHL3iv8f6iGZxAsI/jC
	 i5C+/LXRfzORg==
From: netdev-bot+sinfo@kernel.org
To: Jack Wang <163wangjack@gmail.com>
Cc: netdev@vger.kernel.org, Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>
Subject: Re: [PATCH net 0/2] net/sched: cbs: fix credit overflow and watchdog
 busy-loop
Date: Wed, 30 Dec 2026 08:55:02 +0000
Message-ID: <179862090243.3287.15514825701162653144@kernel.org>
In-Reply-To: <20261230085123.11166-1-163wangjack@gmail.com>
References: <20261230085123.11166-1-163wangjack@gmail.com>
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
