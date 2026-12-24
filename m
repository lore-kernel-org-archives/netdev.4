Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142473;
	b=vhxRydxhsW5eCSQzGq6H3s69DSps19OXvB3lIt11udOlU4cGutq1i54KTumlvN8u82p8
	 bC0LMo8PRjzZh+70p3aOrjQgb/lpJUOpkw6yLimZyjdicx7KudWkhbqw5QQItw4wJm6/P
	 YZtPjZC5H9pDv79b4zpuf3jYn7k034fpyPg7D1vVUdxSF9x0piS1kI2unXHQMZN5ABWwc
	 2qeYOUbRaaPnBtCqnnXKKh3j/4VUe1DpiWndKseyt2RCvXYOPz8GbLsbFQ/jsbGBy/5kw
	 /FpTfoDU1eAKxLOl3ZeelmDvYROy3dljA4eU4QdEq7XuoOAgVY8c7LebUABJH2BK4uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=4YUC053tbljgoNyXyEx3eTKdbX5maQy025vB58zelCQvc1xXyU5ak0zQgqvceO9n7M0F
	 zlfDTKrr6mdhfG31SEDcOp+qM81NCh9vKmL/eayu7ABV2TKB0YHMqV4BOSPA56vsvsTHr
	 kjrl94R0vRprw8OxQyjjrGZHKSE9/ShBHGzbzCHj3CktXxBjW9apH3ksSb4Ygm3kQMtB8
	 PTiIgq3jTK8EZP66KYkh9ZOzDlkxhrXc1PxntDMvmdvlcOVkCkMbgNUxIuJVWBGEeYXeM
	 DmQK+q/TwSUv8wV114qsyYMWVQAohlVkfHee+7Enyw6YXi1iajByb2ikQFXNllOM9WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5dsZULc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A76D606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 20:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5dsZULc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687491F000D9;
	Thu, 24 Dec 2026 20:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798142473;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V5dsZULcdRRXQH3p0OThELgcJjqdw2KuYJEqZcEDVu734uDBW/zcNwFjdarQlwYcC
	 oCfCNQeCm3zrzKlTKn9nTjrvlhspWIKvd7ttvnVOdXU8u4d90RqR0EJ8/EZ1AUYRKE
	 t/9KnQLXR4qPlYNCbbgRvpnMMfijzUPrOtAe57Kzkw+zqumgRhB4EcD+Iiu69bcehA
	 +8ucxxXwaXvkLW0n8XjEacegbREBD/FeB9BJ+iWVQxknqPSSRagRl/nSSmNe9P8GUF
	 71ce5PqxtxI5pL7OaiEDAoNx2nZ/xCin2/7rr40wAxVSsje9Sg0M3D+Ne1wCaGMkd2
	 iN1aNCaDUwQFQ==
From: netdev-bot+sinfo@kernel.org
To: =?utf-8?q?=C3=96mer?= Mete Kaya <omermetekaya0@gmail.com>
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] rxrpc: Don't treat service connections as client ones
 on cleanup
Date: Thu, 24 Dec 2026 20:01:11 +0000
Message-ID: <179814247193.3287.13825689816751343725@kernel.org>
In-Reply-To: <20261224195720.1860576-1-omermetekaya0@gmail.com>
References: <20261224195720.1860576-1-omermetekaya0@gmail.com>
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
