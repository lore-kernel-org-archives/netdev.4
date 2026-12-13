Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166118;
	b=YpiejGzagv1E470TL+lv5hqiUtZ7TRK0elyW+XPU5EMAdUZHBy7rvQjPenuCjd3iwfv3
	 jKz3cIu0MDTyXCny++AJBn99m4MAu2b1H7vq7oHSTCH0VHCd+lCsFT7NoWtGgECfjguDS
	 INKr2zZVfBXAaXUpNX/wwRxoMgIxohBCNS/sQsmRun/w77Q2uvh6XSAybiWI8vKWN/k2K
	 mjr5wNtpXPtoo5QXa2/TZaMRkBI7hWqVCSfFXA/hrdLl6LkJVenQHiQVrDGSfsFYCtirM
	 d9XW1Z44PivonhitWvPBw8i9Nr4ybLG5Wijfec6kTKRXKVchRDw1Z2E/aBdNhz7t31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166118;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=eOcWzKIk+yn9UowZ9TsDUx/PljNVsZmR8IqrXFjLt0XD8AwPc8M5JgXSWJIWh55TaTcR
	 UYLJRDwxO6YUm8GLyQy0mDUZmCUd0+4CJj2SjMKcb4fIVU8Lgf7ciEI1hoYi90YNQI1tW
	 dObfYr2IpeYzddvSlWAyMZIaoEyKsoLhiI0cTnSxn/8ISdVSq4Jc5C1n/c35ZaaxZzBFT
	 sBvnFGEBKDvN0FCBDDjTz3vxeaJ4AAiRi0J9K4sD+AOq/Ozcdc1n7HgilTKugOBq6D86i
	 ybsspiX6/CkmaLu1X1tnZSgdrKrqlfCQ4bvpICmE30UojKRaEVoF+4QD7jqWDdk4iqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XySyXbkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B167F606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XySyXbkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA971F00936;
	Sun, 13 Dec 2026 12:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797166118;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XySyXbkRaPOZ16RoyJneSSJ/Z+vtJdvtfP+ZLXUFgEwvbOKDaevGOSD3Kg+b7mTXG
	 hC6OSFTMdPqWQl4sTDcHfrs9pepATI9RvSUYSpQrRk3NLgTTIbgOMcrb6EywUcy/gX
	 sYA7Y92UM6hAV/ZkqiVDm9yZHn5vplWp+orPjgjmeAMCAJKwV4k64D5QjaumsL+sj3
	 JTFxfr18Ox6tLe1eBrDJvA1/9auXX0yzGRJO9uFiXKL0dsFD+32DxwhjYvcgltEuFh
	 j1ElWek11FQEVxDdP7/mQavHTxL494RLXjoeA5N9AFzHyCe7Dru9kqOO5Lx70geAyy
	 06LowMDWfamyg==
From: netdev-bot+sinfo@kernel.org
To: Dai Wenjie <3596417740@qq.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 bo cao <treebacker@foxmail.com>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v3] ipv6: reject datagrams that leave no room past the
 fragment header
Date: Sun, 13 Dec 2026 12:48:37 +0000
Message-ID: <179716611739.3294.8071181531517597556@kernel.org>
In-Reply-To: <tencent_2CF86E4D8D91845BFEA535F92F06DF856A09@qq.com>
References: <tencent_2CF86E4D8D91845BFEA535F92F06DF856A09@qq.com>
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
