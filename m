Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792539;
	b=fkysiytnQXGLmCHlZ+bycqG74wTcugti2lTpDfur40jY9+XgQDfkgWdDLhvCm2ZbdITH
	 4VHcWX5vdavJv8Jlj+LLWuY3ONvUNY4pTgTPgbmJafEbf8sFfe0OPydB5aHQmU8D1F/Eb
	 dUnHO7eu6AL95QxtT5kjypOiJ+FLIGHxaG1S0YqBWZM2Ok7RwMMyObpytj4c4susB4WYX
	 vI/pviI7mhTCOuZWF+3ONp92ao45VOFZyA8rZSUAmtQyDrNSTO5xXi1BxLPvufufP/JHJ
	 5MX9i8KfAa7ESHxN/mTdNK/cYI5iz15m4fZgQ5zYurEWrphDU5DLH+kesmaSb/qqoiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792539;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=hM+d/pyeOm/Urii0AzIpuDs0M5XUcnLGuaFbhCJFfMWcxztSD8/rBVmYOjWkcIjuIAqk
	 3m4tZDNTdh25NqmVvsbkhe+/xbIKAEAsfbZiohmxnOqKSCj3YJV1HyEM6LqI7cPdqhpno
	 mEcmXBzAoV1qBscRmce7gny/KeFE5Am65Rk0pa7hjmTPA5mC/jT6suA1ZlN9A2oBObcxm
	 0NIlcOUwKMvbSCZCfOTZNZWoSP4Z04EDjSRqWwU6k/CkUgFr/8FBjD40VEljtTTnYlah4
	 t/WcSpaU1bBLxPDEGI3fkFDBAjP4Kbz7IhekxT68qBC2zsv8K3WpgMyz5Djr785cjdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a16tqGab;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C68606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 08:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a16tqGab
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D9AE1F000C4;
	Fri,  1 Jan 2027 08:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798792539;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a16tqGabLYaB8GrRaQNS6FtvNfZfJk05pDQxQdT89kDdIKcnNXhCsfxR+BVsNNK18
	 5KVzm8Ls0MT6ye8yOJDoBEtxdLUPNLUCeDzwYlP85RWB7gQex0oRkgiuQEAtnrVFnW
	 INBBpX9R06x0GGyprfSPv0pKECufh5gLTdIJ5/hGZH4G8aiqpyCqgrw5hu9J7lwM25
	 3KhOMLtALD4IHMzYc4rNioOe2q7gjCwbil/D/lD4jll1pL6C2CA4iqZMIBDM4S1CDx
	 rZNHs+WZDKKQCeXtBLUo1q2IcnvHtxmLq4lUj64P8Zb0RFpdYIx0sAAjOaahvuzjAW
	 5XBTH+bSdUYqg==
From: netdev-bot+sinfo@kernel.org
To: Fizan Ali <fizanali324926@gmail.com>
Cc: security@kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com
Subject: 
 Re: [PATCH] net: inet: fix double sock_put() in inet_csk_complete_hashdance()
Date: Fri, 01 Jan 2027 08:35:38 +0000
Message-ID: <179879253815.3287.4331226978586490377@kernel.org>
In-Reply-To: <CAJUJqErhiWShmHHjSs3o5=R1WJfeQsvRvfF1_i7hVPjts1DV6A@mail.gmail.com>
References: <CAJUJqErhiWShmHHjSs3o5=R1WJfeQsvRvfF1_i7hVPjts1DV6A@mail.gmail.com>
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
