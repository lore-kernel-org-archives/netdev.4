Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114310;
	b=P4HENxgEWbO4y6VAf9hgNp2AANW7/0Cc/h9gmuRe54wF24f+yAUyu1Bjen74RhRW1T7+
	 4un7YzFtVnzgVqMLssgrm5S42cFjfaKNcPSMeKB0Xj+BgQ4VcDiHq6yg62BNWKsjr7B5B
	 VrOGO5MozMjWVgKmt69jzePJlg0pyIQGU1rGuWUOdoREyOsdcgXbNjz4Wb2nFUQOqn62K
	 uwLwUIu8C3ML15u0vYWgnflBTvATLxApVllFNrbaOwMm3EJbohQwznMbqYtL051taS0SE
	 HP8nNVJ0e3LzjtDIUnpQQg4PTeL6B+ePHGA2esbh3smhFea9tyl3Qjw5kv7AZvdiO+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114310;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q7XGTzCe/sAanafXl4slcBOG0Z+FLD6q2DmOA7tkT5g=;
	b=0i0vdyf6oM6UySpPLAoZl/Q6uTNNGcc7pZgnQJ74DB9oiXWMdVb5SoT9bLO/l0fV23QQ
	 AVx4cxcBD0HeDTLQGiZojJcx6zeMF9FJcABEZlNvSO97Q6KGh6S2WDiyxDULX5U1ZaG2m
	 W2om8/Fo2O2s82MYc/p0zG3LFpxCvmmVThTpHUcI+HP/oDFoEmoAVU2yIuuHWesxkqMgG
	 Z1HayjFD+Yt/Dtjybg7+DhYmOxpj00Olkx6wpMDq1Tg1zfvVREOYrMxgVwg5WMFbqoZkf
	 ORzHXk6g/iGp8TW26DRtlyLpzMopVzzNrq9rUG3HKlhVqgUm0PpRQ20SlddXVvDu7vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNuX0j53;
	arc=none smtp.remote-ip=91.218.175.118
Received: from mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF65606A327
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF65606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNuX0j53
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xwHGSLYDVHKtFW+IMge2kywMSK6cvpwA44Hy/FFB1q0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796114307; v=1; x=1796719107;
 b=FNuX0j53Gf67cat5wzAGLkVpS07WbzuV+KxmbCAKWdxJlxpEX/njKBwk3rERUXH01LBqIVi2
 imOwt4h+natAPjAv0B0wRz+LG67fQ+wBZpkgGVZQt7xWUvOVFLpuwp5VI+lFcspGH8aHySIDkfL
 qlz8z20L2T9t2eo6adK+cAQQ=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id ec4722a64613a210;
	Tue, 01 Dec 2026 08:38:27 +0000
X-Mizu-Trace-ID: ec4722a64613a210
X-Migadu-Flow: FLOW_OUT
Date: Tue, 1 Dec 2026 16:38:12 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: netdev-bot+sinfo@kernel.org
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Tonghao Zhang <tonghao@bamaicloud.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Shuah Khan <shuah@kernel.org>,
	"jiangjiehua (A)" <jiangjiehua1@huawei.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2 0/3] bonding: ignore updelay when no active links
 for broadcast mode
Message-ID: <aw6HdPDBQjGODHAA@fedora>
References: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
 <179610688311.3305.7238715495391461982@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179610688311.3305.7238715495391461982@kernel.org>

On Tue, Dec 01, 2026 at 06:34:43AM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

The issue is found when I review JiangJiehua's patch. I will add this
info (and Jiehua's test by) in cover-letter if there is a new version.

Thanks
Hangbin
