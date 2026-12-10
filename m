Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913202;
	b=c/l/TYSsa7AnyAA4aKkSeeVjUyFQBJs/ksXiDtmt4s9fpe2hHk+on9x//2wYrZ2Ao38L
	 lxcwD5lv/kY6cwhSzX8UfnFsBNPJOHqErRVrE/M+VrxY91Whxk1zA7ov1y+UxlGb5gOvC
	 dJpBln943yCFpBztaHhjQvFRuUl6/HNS/AG7MLDsLtjQofWcBelsdS9tijkyylc7PkvB6
	 jHPQpXDqgyG6PzdxZ6lTPe+4y5Oj1+kZbQ5zdOXvKuSstrVyF505TgebK6Jvl5CJhe33w
	 Y4wB5rkkA5cFj4IxTO3ciB3z1DEBOeCaLaAl5tjGam5h9p+O8lVawg687sxN+Kfgx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=J5KZKX+j597mfjpTlfbpAX8vwAXDi58PMNDyRTjfve63VysVXtdy3WFwy7UtfleDokAp
	 P0+ekNUM+HG4aPRvKclPyUsgAX3/ZKugpCgpkoLr076guqxKoWB9ZRSoxDRdxaSkgPGB4
	 FOStvVtBmnZBjPTSSNK7v+MyTaypa5gQ3y6SkbJmVL2HGJYJaWBrnFcyWo5Q/mhNFykNp
	 UszHs/YVR3TDvWmKnPxEocPY1rQNqao02xXCm69Sq4SGAgM4lgUlptrUuNZip2cL6AeZA
	 6+53FSNeegbfE/SDIvqKMMGpOcT6+KmlOE0bb4kRu8Rk4ZMsbpOHoqJO3cRBbQiNG+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BF2uyqJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541FC606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BF2uyqJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A75C1F00A06;
	Thu, 10 Dec 2026 14:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913202;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BF2uyqJkZ3vDPZPw8JRoBaqgWHLq+szwHi5wRdeKhZfEcZf+5fRBeDq8OOXSJWgcA
	 B/dtcNoGVoMa29IAO0PluRUntL6V6SjrdQ7RjUVDIdJCYPSOg0LE9sz4blcDQN46qM
	 YbwMqWW/+p+mCxeGMsKR8BDnJJSDiUTUgha18yZHwUGoChZKIabYP9/vRrrS7oYaFN
	 gBSIRexaX7alGZagIje/B1aLbWXwMZu5A1pz2AAhh2aJeeBWv4OuUUPaZ5hR2+9ttt
	 L/ayDX8MSXUXXEI4GfszfKSfFEzYMVej272H5bYzvC9/eV24AlWjA+NrzM0Or/ksdb
	 P+2qdPHwENn5A==
From: netdev-bot+sinfo@kernel.org
To: Qing Ming <a0yami@mailbox.org>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, alex.aring@gmail.com, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] ipv6: rpl: fix stale IP6CB offsets after in-place SRH rebase
Date: Thu, 10 Dec 2026 14:33:20 +0000
Message-ID: <179691320095.3307.15440964778056918889@kernel.org>
In-Reply-To: <20261210142959.254926-1-a0yami@mailbox.org>
References: <20261210142959.254926-1-a0yami@mailbox.org>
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
