Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732513;
	b=41MUL5DnA2gXk4HUF6NrYxI691IsmGDoSrpHr/jQtLUQf/395eQelg2Zlyal0c2p5OTs
	 71CowqarCEkGJ6/nIZQGnXmivBTm69wMSgn0LZix5ZvYY94DVuWvQ49c5ypEuo4CZe0q8
	 gpuehc49UsZ78FcnIgpXSFGt9UBc7dlDd/U/ntr9/Y6ZMDWgvq22QJeTxjRX6XQ8c3yCk
	 EwS9C1+eD9hkXXx+uhwaHtBk63OCyUUy9Yy/GHu5/OEihKIJeT/dJW+DoxuUs1+mv5Pb3
	 7AVg7weLoRXv+dcMaG7sT9GJOocVMwmDmUpkB+PkFM7ZJ1XA/pbh745rb/0+d01xsKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=wZPPdNr7s2xeS2LhVYk4l2DkrgiifBtS5EyhPZc1nMs5wk2+/tvdGtFyC5SOXAR0g9Le
	 A3w2jpJWEA5SQUiVkz6h7BxwOxrluUfutSLTFsV8nZP70dnNdR1LnAae9bS67F6VWSYHD
	 s4wQbPv/FVnmypw0/FQfiLTth+WK9wFjtcgeQjsahmAJyp8jh7RoLIxXeEmzcEDP+4ZV8
	 36ncr+iTsIiNfptI6GZxl0/iiih7hR2WB/YypKuTXf08H9OUVRopam9l1zkx9TmmT1K55
	 6EcaJ6YBQZVdQu3aVDOvEsuSYjNqep80OdrqgTmvgLjDlfcn5hD55HNZdHJQdEB1/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGSP3e8D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C03D606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGSP3e8D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991561F00A11;
	Tue,  8 Dec 2026 12:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732513;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gGSP3e8DptPYRsRozP1PPB8qG7FnSNhNAHjMYPSAvMLwDbjW0VeZSP+3EQ/cSNSdL
	 XRzuFXlfVu3q1/l4hOpx+IMRuH19RvnYaBJc/f0gKyofmQlUJbUhPwVihvUH83eHiS
	 aBPCbDZO65A+b+j+suD3XYJkBIcgKmsFlOAUR51IKmxnIZkHe4mwk5HlZImbrriGjq
	 ntXMj5lDqMs1Kpkxy8jPpFKynrSnlz49bE7Z30LzVqAIEqMTYyLHUoCzesUBHxf8V7
	 WqzoOG2ZfO0SWFRFeHMxik96i86qx+9s+5dQSglfqb1SbO+PnKZ7DTSGPIxSiG1d/r
	 rXoZGB/pHT9kQ==
From: netdev-bot+sinfo@kernel.org
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] net: phylink: prevent PCS polling from restarting during stop
Date: Tue, 08 Dec 2026 12:21:52 +0000
Message-ID: <179673251217.3307.18114484767665239074@kernel.org>
In-Reply-To: <20261208121657.154180-1-ansuelsmth@gmail.com>
References: <20261208121657.154180-1-ansuelsmth@gmail.com>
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
