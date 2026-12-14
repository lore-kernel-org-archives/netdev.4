Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256324;
	b=R7skJDOSpL8DWuyViW9M5V5OdliZmMyYFfFgfD//q4tjULnFiyOW16PCqZIBak+uPrAF
	 lB+suyhDX80IudMiQxb/phZbtMp6YSpAdrAqT7gHp1kpqqZbSxlsC401iZLiDq3Cgs6gG
	 cof5qxIPFeJHJk5cgL8tnxakTupCq4s7Klo/voEx8c/WQ/qNWMXNHiWKl4nP5XqQHUW5f
	 GREMIni9S8OINHV7gkjWUSNxW4bURF01zhpkvLDamdNJf/nPyuHzaj1vtioTeiTEkN2eo
	 /myJem8tN2CKktnpCJEd9VHL8V6tHn9uRKfHxt/uqzPeHi2tiqwEOLHlb2lKkrj2kSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=aVv0YxJSPy50uCju9NqZvIptcWr6wS0NSlitKSyEG790yf5lY4t7To75w65k+4GKETCG
	 pPT5gLrCviW+xIykgeEeHU7fWY6tQMiPAJBDpQUXOh4OKx9lpzImFlxh5C9JHageaUqxb
	 ymSgQDqsJ9m8CLS7fPaYYG5qmneP11R78bWAKk0zF4WgDQxxr5RMJXe1EjwH6k3aFzpNt
	 Q3FZOKQZXtVGGPCnKEFaYj5ZsZL+ITtoFJUXRQhLGl45xxhkx+iPfuLuMwZ63lKwX4d+m
	 aENkgDTqJsrxRrZpim/GsqRiXZpChDjaNtwV92VYzuqgI2AcvruhGNvUKX0T7Eb6eCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnifxlP1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462A2606A31D;
	Mon, 14 Dec 2026 13:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnifxlP1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C881F01563;
	Mon, 14 Dec 2026 13:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256323;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gnifxlP1f1yY0tLT3NLs4rqpqtSMRo2gg5f1ZPuq4mPMxkkAyCA7TSPVn+lNjmme2
	 mO4aA4j+Hgm/8iASQJsuI4hh9MiZl31XDiAAbE9qKnoYFmN/FQyk2gc5TOXpqiAVRi
	 073df01zlV/nfewW6OYyHdcory0xY2t0b+6aq8AtOuVDBX6BwSliH1DTZ7Iy/CDQMS
	 CPw6s4r7MdBPSUqYcS1eFDQ4EY6vtlDi1a0yhsYZw2+gGHwi4ED5WUlI32YyQSckJz
	 HBhwwLWyjJXsfj8QiEyq3sxLoE5ejhk4j8LBOlKv06H1pO+vVayWsWqn1gec2GXCrp
	 UOG7TgRWlGF4w==
From: netdev-bot+sinfo@kernel.org
To: "Andy Crichton (andcrich)" <andcrich@cisco.com>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "ipsec@lists.linux.dev" <ipsec@lists.linux.dev>,
 "steffen.klassert@secunet.com" <steffen.klassert@secunet.com>,
 "herbert@gondor.apana.org.au" <herbert@gondor.apana.org.au>,
 "davem@davemloft.net" <davem@davemloft.net>
Subject: Re: [PATCH ipsec] xfrm6: reject transport header offset overflow
Date: Mon, 14 Dec 2026 13:52:03 +0000
Message-ID: <179725632320.3294.13350996119438106032@kernel.org>
In-Reply-To: =?utf-8?q?=3CPH4PPFABB70E9EB9548FEEAEA33C4DCABACD8502=40PH4PPFA?=
 =?utf-8?q?BB70E9EB=2Enamprd11=2Eprod=2Eoutlook=2Ecom=3E?=
References: =?utf-8?q?=3CPH4PPFABB70E9EB9548FEEAEA33C4DCABACD8502=40PH4PPFAB?=
 =?utf-8?q?B70E9EB=2Enamprd11=2Eprod=2Eoutlook=2Ecom=3E?=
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
