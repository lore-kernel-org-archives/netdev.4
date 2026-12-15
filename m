Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341660;
	b=0ZiKnLhLKdtr4D7gd/kAqrz8ftqYkEzwA8FsRVQa3UauoRf4qTZzOfFPC0Ylguz2PEWs
	 wNBghQHIivtb43b4/RpS3nsCV8V4XmtAUzX+PGBSWAQyucBlugN1rNu+LnPZIXVGuI934
	 ZShW/c/9E7ql33UFjn9OPptl+NsdJuZgrICTxx2Zq0ccoaLP2UoGFhOeVTwgOS0IjVvtn
	 c3RQIZzimEhJMfeP4MHoJot+QMtewVsUkGDp9lrGDVACRDFakdOPhxsGWTY+iFz9f2vZG
	 O+ZdU9e/twqjHrt8rt2+4a1c5IWge1JjiJSNN4mxloYjzbXqoy+XL8FqGjycS34OKDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=O01nhdWZhtJR/CJOK+PjdLaFVSrl0sPlzpC65HZiLzt8+IJgDgzlHMyixLwrcgG7Ly6P
	 Cxd0VFFIW53dRHInqltDof5CuQKCEbjLAN5cDYFNaFnd05FbSpTnPbzO7t5fF6fR7OKjZ
	 OWo9FzwVmA02Ppo5c+PNsIWbbn1IR4oVDS+PGS7g4i/Mc7ofkK3eXhCizMzc4Pv1sIKjN
	 1f34JgTB/AGPsB6lqh1Cd68axGdXcu1vod8gfgM0cfEN0dwYf7jnZ1q6NaLt8foR5FUwS
	 Yxv9Aj8BXH2ghC5/Jkr/94x7aB1V+29i9HF6J5t8k7V8CrO//iN9i+vo2ncY/OaAR+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ce5eLtsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855BD606A326
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ce5eLtsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCB541F01568;
	Tue, 15 Dec 2026 13:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341660;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ce5eLtsEe60r17NdT9LrakPeFQs8ciVO+lhvyNaFQ9nm7bZq7GFHY4HUPsKyXrPah
	 FG39ul5krzaD1Gmahm/LR6+EFZwxZKFx5QWRQNu0iUqvmzNkL7gk+bVCNe+zA0RnnB
	 l0zQcNFLMhfeadboV+4JJQ3CX6g+CZRxVZ2VHWP80DslRapOT2+4lQ6WqRUj/GOM5w
	 c9RKiHZHhARI0hASZbpmpKkum8ozhRVVv9OYFjFq5h996WmMKq6KNoYaEAsxhwF78U
	 G8xoKaBrBJf7EuDNL7hugSlx5TEkbGKs65p4eWb30XR6cW1DkJTpU3jn27swZnwG+5
	 S9hKX3HvlYnxQ==
From: netdev-bot+sinfo@kernel.org
To: "Jonghyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
 davem@davemloft.net, dsahern@kernel.org, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org
Subject: Re: [PATCH net v2] udp: restore the network header before the encap
 error handlers
Date: Tue, 15 Dec 2026 13:34:19 +0000
Message-ID: <179734165942.3294.14667594003566875631@kernel.org>
In-Reply-To: <20261215132959.950952-1-malhyuk97@gmail.com>
References: <20261215132959.950952-1-malhyuk97@gmail.com>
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
