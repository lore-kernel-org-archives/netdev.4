Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487084;
	b=MLI/Y2SBiPVshfF3lQk35fDqBzzPL9wWEiXcR4DL0l6ksv11k+j5Iro5Gb6ukSOTAXAG
	 95OdElR+0SJPPVkX62o0cQKFVN7TlbXUgrcCUBFjbPT4lpJmpvBnUcpgUAJmKdpwsxMRC
	 pRMSXmNLARDAhuKn2PoVRH+ECPPT1+V31KpR8kLAgv3QlVnQ8ZgKps/fe+gJeAnJSZIgk
	 oswXlUb8PInn2vlwlOuoj/rPquybpZ8W/S+JrtFZWJwJdJAL3/bVZa9LpUcuey4VMr54Q
	 qHFImSKFj793wfnkUDoi34XgUBEoG+VX48DV36PjJoF3167+LtvmGGLr9imAKdMz7Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=1NuhS9TtQeMHKe4cspSTj/rhmjm+hQaEA6okLxIMsIuUIe+ueZU6ZTgrPk6Eq3Qphyxv
	 2shkn4JDOwyFbRzGTs3CewffqgrVGX362qrwGM6NKOYg3dSXjDVanykmHYZejvwOnJR8m
	 8CDqzjDYSU5hGDoCnaQotsbkGe3BCt8em1dqBH3T66MjaBHtQKWzPgysStxIw0FCV6tNi
	 iYCKbllk/9EYgUMhZUzuu+2GMnH5WvAbdotzcSn2ul2pS37eHg/9acunSS+CsocOXkv3f
	 kWPx1eH4EfIPPaUU0DMZrT3QFH4kN6xkvXS9uU9D1xePu/mOWcyU1+oWL5yXHMcKWNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frPTFc9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B66606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frPTFc9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C91D1F000D9;
	Mon, 28 Dec 2026 19:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487084;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=frPTFc9jNuCf/jxIBdCfVhGNIHf5kHWtpEJYi1+Kojw9j1T+LnoX1pKL8ErHpu/zW
	 bDh2BaDZpgX3KYhfXHVSXcZ5uxX/wI10V/3CwlZDkHaltdiNt2h2vQa85HWxtk/xIa
	 IDN++rqqQZP0k/obx29FKMd1Ie77wZOxkZgm2kPQd6AWnG2rio0uRyhw72MPDeqNFN
	 QV7bdlPFeSQCz7ZYjecD1snAzmzB0pKGGVjsegHU2dlPk4dkN0BPa6BcrKGe3yj16r
	 lclT3X+ToHM2t4Epn8WB9YMKd3tdKALZLeBm9aJE6VJQAk9vVM46VgR79rSN4pnecN
	 JrPQ4ff2RZjkQ==
From: netdev-bot+sinfo@kernel.org
To: =?utf-8?q?=C3=96mer?= Mete Kaya <omermetekaya0@gmail.com>
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] rxrpc: Fix bundle leak when a client connection is replaced
Date: Mon, 28 Dec 2026 19:44:43 +0000
Message-ID: <179848708312.3287.5911720718048680699@kernel.org>
In-Reply-To: <20261228193909.382292-1-omermetekaya0@gmail.com>
References: <20261228193909.382292-1-omermetekaya0@gmail.com>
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
