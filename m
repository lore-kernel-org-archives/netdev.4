Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004004;
	b=NGFFPz1r8k93KesolfpglW5Bt/KhPnqCJgSMjzXJGwx/qu2an0jJFTPyO1RuVN5UjJ3y
	 c38Hi/sRmezGf6QpNXrmQXO5i/AGDy7/qhhwCEXccL8TD/YCGNjWJEhbjiwDPcDtVsQjG
	 pzr7pW2BXcn2cv4Q4qM8zbNNMp0n5oLvnKo8UPyLlxZ99MD4CYFZQ64NVp1Memh46HVDq
	 x5cIixsFY50Jr2urBKX+o7/UyNZiUIon6id+d0NhTdsNQb0C/ggclnd9TVZlzHnCcckgR
	 WVRxraAIvon0SxDuPO++Yn9UwP2MC0Qwx4ztAyjmXrGpx8nrKBl6jpNmuvuGgT5h57w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=drPNs4ZDVDFDpeE12E2YQ91lgYpy/7AyMS+ol7H7najU2q3/3U95Y69ulqrD6YBoRxhN
	 XaAR5G7mk0xwPjaEicwPBXqetg/1jIXdQQ4M4zZWQm7Ml4YXhfFpWvX++OY3Ic+nEMAg4
	 vV5zcX+6nCeDfy2R/VAXHDMEdtZJILOmuImajeROHElkS17WNRxJX+T+Onxt7FNJACiYT
	 dBtf1GjNnLFBlw1ERmUgR3Wbdwl+TAOYkskdMI5d4XXd0tmqiTNGRAHdRi9d0HQUpj3Oc
	 mLaaA+7n5CAlDPZsKpxRGsyRYyer4pLJiwodo+gup/O60BZNpoAvchQV4qAI9lJ4Lgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omTag7u2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28923606A689
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omTag7u2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63D881F01568;
	Fri, 11 Dec 2026 15:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004003;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=omTag7u20bS1FegLFWdDsE3Kr8s4B1yHJm/1/VJlz83cwx96VIeeofw+eTDLnlffg
	 U2Ds7S14myVPWegNY3v84OE6qpckEU2yzkT9cR2OSBbZec+JtOAQ4cHtcAqLkTl5em
	 4G3H6tw7yEzBIkV4uZNNCo+5sxGVJRJSbS+b7NUtzr995lKfBN/2zAKCa2cCND+Usf
	 zmug8mWMnfXopoitibTxAx7f1AcQEJZ4se5pdNDEFB32x3yrlYiCN/nONEgFt2whj4
	 ZXRkfXjdFPxTidLp4ev+Sp8pnNP3cEiy4yux+k/igAOwVpiZ2g40MoPfCNLJ2QpxSF
	 UKz2BKe4TS3iQ==
From: netdev-bot+sinfo@kernel.org
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: phylink: make PCS phylink instance access RCU
 protected
Date: Fri, 11 Dec 2026 15:46:42 +0000
Message-ID: <179700400294.3307.5979546755512702948@kernel.org>
In-Reply-To: <20261211154346.31572-1-ansuelsmth@gmail.com>
References: <20261211154346.31572-1-ansuelsmth@gmail.com>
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
