Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916780;
	b=Ov5lQ57cLomdOKoi2+O3n68AEO2oOlhPTVXViIyqu+9wyZBOjzg0HIb3ELj1Pa6e5BtL
	 Qg4oNes5kt+BPUJjIrknDwlRnkYTPa1XRO27oxuCdTg6Hi11mewqUpSfdK78rSVeKBcaY
	 xbbOERI/61JCkWtndp8CS/KYjXB3leWztq+4xY0N8PHD0T+oKqPDoJPNTr5Eew0f5tepC
	 K5tWqQ9W2kLOVBE0AIv11zS2+iiyfHH74AczWPGLekj35cMcUCNCOTrxPMS1yFQIcSAad
	 xLbbR1BMtFiRnrDBx89br2elIFzaZpTRoJmLViR99t1m2aMhP1E5/vBe3pWtNloiBjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=WJfNuoc6gZR3GWElbhIGS0PQQPWPnBnTVHisxxUGx1EYlgIuCkUt7rrQ6giIvbBBmCjN
	 jw8BjWp1WpDkcOC+BZT1oPV2NikOURrZO/5kSOQJuP4jvT5qhjtYB0L+Bhqk9OGV/2uLG
	 dAiiCpLl9I9jbp79lqWJnTeQARZBNr1Jnz5ToeGgtu0gWC00pWBRrICj39PHtg3ue8tqO
	 +4a8yUu4fffdOQfzD5qikycNfVC6zRO1Q+90MvsVX3mq99A0NK98v77zPBvUMviN2TSjs
	 cio6piokR5bdyjwVi8k3ZnH2NXu8bFc1Cp5dfMPoIz60MpaGeHKnSeJ7SftCJavDnkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPi4j70R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22148606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPi4j70R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8CA1F000D9;
	Tue, 22 Dec 2026 05:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916780;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BPi4j70RKUtaYP7InheeJkJA/i4jxN9LoJ5wQqgmk90bQGHjPVuOaGTwXEf+XSCzv
	 dnzYeEmRRQrDT626MXmpOuxm/c69HdsUEzXwnD0KHAUvIXfuOM0RnoRRhIWo2xERic
	 OLx5m3JQmnxZu6Cv4+ld8e7aDs7VvjlgIKyyheoLmchTkAjx/kZZOh6y8PeknIJ7g/
	 y2y7eSbqb1gWBSNiv7jF9k+DRceVVxRDK8WiMV92tMglvDbXHxwVrGi2tIzoIWvD4Q
	 OAmOy7ZTX1tkDzQqyqMa4gT2Q7n9ysDaatlpUq6bWYG5mJ8uqYxvfd1fAFlPSPMVCj
	 UfCnDHi5ELtWA==
From: netdev-bot+sinfo@kernel.org
To: Yu Gao <evangao.dev@foxmail.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Daniel Zahka <daniel.zahka@gmail.com>,
 Bhargava Marreddy <bhargava.marreddy@broadcom.com>,
 Kiran Kella <kiran.kella@broadcom.com>,
 Akhilesh Samineni <akhilesh.samineni@broadcom.com>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Wei Wang <weiwan@google.com>,
 Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net] psp: restore psd->generation when key_rotate() fails
Date: Tue, 22 Dec 2026 05:19:38 +0000
Message-ID: <179791677863.3287.17460863895060969728@kernel.org>
In-Reply-To: <20261222-b4-wave1a-psp-v1-1-d4cc416fc89b@foxmail.com>
References: <20261222-b4-wave1a-psp-v1-1-d4cc416fc89b@foxmail.com>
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
