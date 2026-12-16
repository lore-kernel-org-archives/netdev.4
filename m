Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429104;
	b=B3DGmziS4t2CW1GnJ3K+Q9wmAmvjzfNHRwuLqElijovdw8PpDlKEaoUXjXJ4uHXThEBK
	 vOK7JeIl0pV2Y+oBfST33Yc+yVIsNdGQLyzGFyObOHh4m4RibSc6PfxRxzAz02H/5VB2E
	 c1OpXNtGgMjPqiX3l9EaVAaDLYi1+9JZDYQhZOTCJSk9qJ58kIsQ3sbc7VuPQy8ZCxdqV
	 QMsjBXkrNN6t/44I8HmSlrRNY34dDrMkJdONN4mCEcIr/5Mjt+oVvzqpMCYAfrmCdCwfl
	 Rj5tRLb9CQdncoPuf6bWb5lMS9hHbjX/Rw0prhjC6D09Qq478+v8RFrZ8TUlytXUUEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=H8M00dRFIN1h0NKyopQThexcdNFuYfGTFONIA4Xh+AxoMbVSnJRr7fEppjtbgot9xnbP
	 ajAxzVpcEySkhLYWy0iQTIcP9AsM+VCtCKnH2PoBOekliLfCrbeomRTn2XbIj3cUMFJ/G
	 ZrNcAXO8Ofq+YMJHukRICP8yBA+A4wfu7JfJpBU0TJwxdtE06EV9EgzsHILmzytdKLMsD
	 8Tqq81xGCZHm8yVmzKMWP23h4WB0Cx2g4eYr8qrHRID3C087nYYw9Bq0mqS2tZfXXhibV
	 juVSRWLEzIQNHRBex/CSHCVlwewStOOZvIBNJn+DJGtyCs8sDng4xBLsf8+vhJCrYWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eX9QwZvY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918CD606A31D;
	Wed, 16 Dec 2026 13:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eX9QwZvY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0E71F00936;
	Wed, 16 Dec 2026 13:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429104;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eX9QwZvY2FkI8O2t3DiswloiKcox9CBPgpNeKV61xwsdUxCyva5Gy5gzCYA5UmAWI
	 Gxgpq7DNIOH3jhlJHsmbbv5i5nBvfmRGHgK7Ko4KtVRyF9jO5FtZ6KxqwUYLbDBFY2
	 3kLDDp058BddxNpJz4b4MzWtsmbkTLv5KVGxjL9vE7QbSMB6rtTgmHDOkM6j3jcyP0
	 GxxRAR0KYSUJQIjcSPasBqeG0zmUQwvgYOnsfjQ2l3TjGitGDsPKgvUBkVAB59fzgu
	 hd7+FqWoWOaxbPpj8DL48XoWvapdXC4LuNLAXyW/aM0Yh8MfIGodAX/3Xq36Vbluwp
	 EcBYfMRw4E+EA==
From: netdev-bot+sinfo@kernel.org
To: Zhou Qiuyue <n0ps1edzz@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Kuniyuki Iwashima <kuniyu@google.com>, Hangbin Liu <hangbin.liu@linux.dev>,
 ipsec@lists.linux.dev
Subject: 
 Re: [PATCH net v3 0/5] net: close dst device lifetime gaps during unregister
Date: Wed, 16 Dec 2026 13:51:42 +0000
Message-ID: <179742910287.3294.10235103987296423758@kernel.org>
In-Reply-To: <20261216135017.742-1-n0ps1edzz@gmail.com>
References: <20261216135017.742-1-n0ps1edzz@gmail.com>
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
