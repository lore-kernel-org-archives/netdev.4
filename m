Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683386;
	b=IkYmkHier3uJg+2y+nSJKWgLdthcu1VnhtnzedpBxlU13DdVIl3py2hOzoOL4RqUuZU/
	 QgqJJyYQJpVHO7efBuQ+VYW3/erE9peCdAWISBp3vDPAGE790kRiJ7GxfsUo6NSTy/EPn
	 v5AwmZKXZfkL4sGzKD9fvwGcjrJkQB0q4unzRJvUzawhzKkZ6iapyvxOq12SKzJVTeBRq
	 smc4+PxMAEGasbsMVEyXc6aT9ye7IbmAc+Roa5IUF/+M8jbFS0kX1ak26GydbTn3g53lo
	 OJB523Jjo+o7ikMR+/kBXl+oMJkEmNwzF7DVy1JMTSSe+CESXQ1CdOFv+1LcPF3GEmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=yGEsMTZxOTF6Lt+pVndsNoObLC8wavrlGS7Tp/KLGCFxAgon4fst2SZ6b9lYtcO7kV5X
	 64nck3M2xhjZuUVf8VaO+iY6/OCREGN+0uT4vwZF0MxB0EsHll3rCUrRmimXqaoLpZkDJ
	 Kgc0WAYQDvOWqM/7HicwtH/uwets9hfj7Oc8oqxeLaIcs1npTnqiRbYcQtTpP4wW4rER6
	 IxIc+C9Urk6ujZCXnSAf6Fv1UKn8Iw11eye50f6sf7z6/M4CK8r8LF+RNQgB2ABL1nAJK
	 oJ//pSlTOZ4SWygdhFqsr5+5h8cGXUE2ys6PR/4WaTT9+PJvekY3F4NWagigxtoSbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdVI1fWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7C9606A333
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdVI1fWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792041F00936;
	Mon,  7 Dec 2026 22:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683386;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CdVI1fWimzChkuA0ej1lLhE4Qpu8stUDqAiIMp83xLIT6F/WspxD3u1PX0ACc4p5r
	 z5aWBISX8NHxmgUxBch71/G+AOAbngY7yVZOHBcBoFmYJizK6z30l14f/s5Qxp3aFL
	 ZhCjF1K0qO8oTb4PGp3A5F/04oe9XUAfILqRXJDEIdg+2tJMREiSwyetUlS8Ecqjkb
	 /9OBQChrFI33TUlTe2a8p9l/Z6aMtf8/xxrGoklAOy13KRT92T3rpH4oZH+pzs4Tke
	 kVdk0XKxlP6nC6puSc/0OcK+Mhw5oo76GjloY/vYhjn0iHhyny6vva7w6Xw+Rodvag
	 QaajpcWDqrf7w==
From: netdev-bot+sinfo@kernel.org
To: Joe Damato <joe@dama.to>
Cc: netdev@vger.kernel.org, Michael Chan <michael.chan@broadcom.com>,
 Pavan Chebbi <pavan.chebbi@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>,
 Sashiko <netdev-bot+sashiko@kernel.org>
Subject: Re: [PATCH net] bnxt_en: Re-arm the NQ after a netpoll poll
Date: Mon, 07 Dec 2026 22:43:05 +0000
Message-ID: <179668338500.3307.16714228791984369910@kernel.org>
In-Reply-To: <20261207223627.1713589-1-joe@dama.to>
References: <20261207223627.1713589-1-joe@dama.to>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
