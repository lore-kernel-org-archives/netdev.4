Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426247;
	b=Wyvqd9MbZzrTsbRpG3sLb0xPh349lyn4ZCcNR3K10/ycvTLsTH+AoCOzRJe6pz6NvNWY
	 tqMLntU72pTgnlqJ6dxeaubjEc03PS34+mdwRFX5ue11UIyGIqy+WfT0/xWeYpNBHlfTz
	 gSvj7a+z5tfWjQjZoHkTlN3oTLswSsYcTj0+tX6US5zVdOynxQCH5bsLEj07qjpSYyCRM
	 LCHXXFpXzPZSzL803SKEzi0IzvGPxQnZfNkXsWR3zuMdT0t2WO8aj9Wn7yfZwIDJhbwnY
	 pqd0tIGKx8DxKK1BAXwcnA78YnLC6bNh/G0iisRcuHgQ32rLdO4s4hQEfZtlOKQT3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426247;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VQADsQCl9A8fBX7nRVB3ksBzP2PZm5PPqZcgytXv6i8=;
	b=IzBgKHinkHwizD5KtbnbYM548E7aALlnXyM6CLoj2Kx+M41r/cYn4bFBYWjsTy+b0FRh
	 ZYKwNFPAenj6YLMxZSKX0Rsqhs1ep48OwHI4GoznfckjoCq1MHzM+gUP9slh/aX8lS63V
	 7DSOdyngEm1MHGbdlEeIT3kkG8lAuzjk5d9I3oh7zT4ttpib1opxTaIZluadjcZY+HFsy
	 mnsW3oLMN7NpEvOrf6P03oYvGY35vrTv//6u5le0CVOByys1ngxGT9bbJxKqrZIshZvou
	 mH9detAeZOWPSqVfqHWtbaPOFMj5snE5E/71pV/nfbwaKfZa0iDM8C5CsCllEuPbBAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=BOl5jccb;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3A86606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 02:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A86606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=BOl5jccb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=BOl5jccbM5yxIqvG0QZNkbiWef70dZ/IO20iWODSrOyQ8oD5khizaxPEfHKFXnUYXmPB2TTrc1H4q
	 UMci4NWIL978MD/eQ8FtNzgrGv54r7DCWBt+Ql3ITZzuOU7fLuZ5WfI/40m2b06rR/fK7aA4N+Acum
	 63qZNdWSUQpQQBhA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b31ce8582b-70951;
	Mon, 28 Dec 2026 10:50:45 +0800 (CST)
X-RM-TRANSID:2ee56b31ce8582b-70951
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b31ce824e0-3f691;
	Mon, 28 Dec 2026 10:50:45 +0800 (CST)
X-RM-TRANSID:2ee66b31ce824e0-3f691
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: sashiko-bot@kernel.org
Cc: lvjunyu <lvjunyu@cmss.chinamobile.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	ralf@mandelbit.com
Subject: Re: [PATCH RFC net-next 2/5] docs: checksum-offloads: describe inet_proto_csum_replace*() behaviour
Date: Mon, 28 Dec 2026 10:50:34 +0800
Message-ID: <20261228025037.1313573-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-285862@kernel.org>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261222092050.523576-3-lvjunyu@cmss.chinamobile.com> <sashiko-outbox-285862@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thanks for the review.  Both points are correct, and both follow from
the "if (*sum)" guard in v1 of patch 1.  v2 removes that guard and
rewrites this section accordingly (sent as a reply to the v1 cover
letter).

Zero field

The section no longer says that a zero field outside the offload
target means a disabled checksum.  The helpers update a complete
checksum of zero like any other value, whatever the protocol, so a
valid zero checksum is not left stale.

The text now only states what holds for every caller: the helpers do
not treat zero specially, a zero UDP checksum means that the checksum
is disabled, and the two cannot be told apart.  A caller that rewrites
a UDP checksum under CHECKSUM_PARTIAL therefore leaves a zero field
alone unless skb_csum_is_seed() reports it, as it already does for the
other ip_summed values.

Chained calls

With the guard gone, a zero intermediate result is updated by the next
call, so callers do not need to mangle after each call or to combine
the deltas.  The section now says that a caller which chains updates
relies on this.


