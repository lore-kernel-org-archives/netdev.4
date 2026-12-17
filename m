Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797551299;
	b=jodGmn700qg2+TB2ELtCsMGmxnMvUUnHVytEukcxNW0ZM9LxuAGFjipRGcqTsdK09RWC
	 svuCQnyW6NL20sVAxxqP35RDiXYm+5bkl8m8JQ3wts/7aXvrqx/kiYuFAE9oX+5jrk3Yl
	 tfwtO3Bu5yuNmxaWC+4WVZFD45yNe40ejdtEkEix934s8FP6v3auEpnp+RP+kSSmFR2on
	 lg9/X/B2zhGbkcAJ04qHdGYqgO/OLk2CuERm0HDd7nc8KUnAHhhWLy+vZFX/D25PjB+rg
	 BWlTii2UVf8Gy0TRScV4qTpCyvvgIVQ1dD8/HPwu5V93OSGCvVeNe2Zj28/qWxOT7/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nJfashL3Lvsz6vf5MmmMhL7HM9RwPB7p6RmZJ4Q7AwE=;
	b=MP6syVuQhDOxUePYL2ubxDOOXblJ1xubjhijtnEQMglnIXctsDTZ3Dl22D0RlHHKhvvd
	 bLX/OQ9yDFqToTZh5zQ/uwa7PVHUdOpdByxhIV/hP4zh8EWS7a1W64RKUZGr/u4x41vpB
	 CNJbQwIuieXnrWdLWEAcl5BHXeoUvB8vT2/NiJpxqrxwJN+Q2JmcHBogntg5rDXd1L2rA
	 7OPfjlxj1Pb3Hf6zU3M2X8RG1qvlKWcwYy1+M11qiyylRj3VqwnCyRSbYFiCC7n2SXHoq
	 PI0pm9Svpc4MU4+59FquuWBkKI0GCzhVj3aAwgK1pqF6jsvimnOI5cDqAIBRmc8zGzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Zl2v6nWb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6363606A68C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6363606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Zl2v6nWb
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-680b0717952so1346864d50.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:48:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797551298; cv=none;
        d=google.com; s=arc-20260327;
        b=D3CEn122CoxJPbZm4NZjhThykkiha2LfAiesVF8wW5zmrpSde+OE68S6+Jdip4ShE4
         CnG64EYg8PE1Tc1lvtrofQhurii0l3PgjvRfjBRPVQI9OST2QzEHE8dVyuKh4zA2dPTI
         IezhtyuGEl8tYvqZi8zbezpHoO92e7He2+fSePWk3yJx3ej6a7e1spFnc4R7RukhQwWI
         duOrcGYsQMlcRU9SOByc1VY9mHwbERhuOmXL6a2NIi+wIPimpIsDwzxtoaKNrOjMEmie
         XlsRRdYYGl4JEnEPveuBPvsVekI5RM7zwyPnHdEGD/nfMf32X7jb7S8z7LhBUveNWLQl
         oZcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nJfashL3Lvsz6vf5MmmMhL7HM9RwPB7p6RmZJ4Q7AwE=;
        fh=TAzeQW5nDHD1/QyyuZz7zNBMb662+RZtfbMgSVezknE=;
        b=lCYZT9/iw2oVgUO93QCGxPlR/Eyp6pOdP74NCEuHFM+dNfiK4ZMezHb5845MzfQrVc
         J7uBZ2OSCT1HaQL+ygVGMGB/sdHVO3WMkJDaf9t8k3pBWSbx+JQMbRrVQV8JtAX63yiy
         l1ZGvZN+uxX6LS9rxVRq8KIdrsJabNtT3wfOlWvxFR8HHpO+UlWJi1c1u6z3ToOczzYS
         4DiBjZtw04sQ6bgxWs2QImEPhTesStrK2wbABj91M6+B4OMd7uZf+bbLBfX2Gf4kEZWG
         oQADHh+PTAvIh5PzV6TL51ikR5T2dsoV6pnXNU+t7OAONHCBb9Nxce+zI85r7FvZPzj1
         MDSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797551298; x=1798156098; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nJfashL3Lvsz6vf5MmmMhL7HM9RwPB7p6RmZJ4Q7AwE=;
        b=Zl2v6nWb/Ey44AYEP8IE4Ds7gDP6IH7813wfRe3HhsbDlPVUH1CirXCQOlhgIqivNB
         yDhzsyWt6laa/g99JMSVvlNBgsyKJJtSv0S8ONEOok3CYUoGhqL6NzCSOwLrE07MA2+j
         BKq8hviED4fKr0qWhieibQlachq21tVmnpuBOG23828/xnkHagc/l1Rl7c6Vo2B3JJhd
         kbkM4n4cKVAn3XX/t7WdyATxbkDM6gGSDy4BLXr3SmcH5y1sDdNDbvF3mFDjdcYToViX
         bntf0bD1EOYQEeH8nOB5jMk8XwW6zbbjNQLgfwGVgVDoUiWF4qPYbRY/ECV+H2m/p5r9
         JWaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551298; x=1798156098;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nJfashL3Lvsz6vf5MmmMhL7HM9RwPB7p6RmZJ4Q7AwE=;
        b=kHYt5sxxNNQ94VbByLxhbwWW0hBXhoq+7b/i9kEgugEl/1KtGe34UYn9CkBsG7W8PD
         jWgNZ69m/xA3iVfVFHhkSyJofc49kswEyWU14VM/SBLwK3RnPqZ1D51Q0a9o0Ktlbm+Z
         /T+8/py4EnWfr43Xnbbrjk+gqC+Os7b+4p/9WCmbDHxGsrUHSEacjGQf1Hu0vXYFE40z
         koI6Xka/6OV8ZVCnFF5FfA4tNHBwTseLYMKk1XUkzPNdUT02xSbhPCv4NpiwP5zk2XT5
         uxn61WismtXO80UH15N2IeanIoO7IPR29tGdUHeUiyp3i3WNi1rBmhA+Q8p8Ed9mpcL4
         Qx5A==
X-Forwarded-Encrypted: i=1; AL+hErEcE2KPIlVKy4Nj2pS/mVCSpkI4dI0vOO5Ep9q6V9u0TJEQHbMnO+4mepOz7B5nT5uXxnEyGyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJEjpCy7sO1D5HSlLGmeYPbTxSLW7+UT1PgJspbKgrrsOG25lH
	PAKiAprxndeOajYvjGy+mvYUMwDqjWQetEeanOOQYFyQ1UphdaofgJa756BRsVWVYRvF02pdwl1
	1tGfvtoHXpinv415HSTyQ4Nt/gUDQO2G7X8a4Ja5wkA==
X-Gm-Gg: AZFdTZcwuDf77YmX3bZ4bSj7t80WMrTPOUg2hF49TnPikidfpFAtGIpxVACZI97FFZs
	QLhkMnUYrpnwcK4m2VcOPxs8yHFd7rZB8+YMS/3HRSH1Mb/L3zg9ZWSg/yTgPU/s74zZeru6Idt
	TLx0oWXM97okABty6lsNm4MztRXLxXAmGLDYBjt1aI/k19oOm0lzezpc96IOd73GWq91kTcGUfh
	fUNEOUMO2LzbEu6iGe2B03G++2UBwdwEKugpvqVPntChvgHrnWF7As04GXwSCQnQmhShOZUxZZI
	NkjevIHqrfrvuVcnT43gVDj1xjbSkVx8XY87SwcANgRb/ru73fUn7Ee3rG3kTf6is8Z+aSNrKRN
	HgexFk9Dys5L4qxk2/FrJpNvZ0KpoExstChySZjmYKPAZXBEKJ8oiJ67BxKU9l1OQf4g3Rc9LXp
	r+/5ZJ9JqJxQvlRXDLIA3r5Y73OKmRoe/U3VFO8ENZHtkYOfAmylwEhCzry4SfBJN8O6yH7s2sj
	U9mflPermW1ghJrASArueat6p4vOgDaHXiy5CSWUFqpqfnmlq8=
X-Received: by 2002:a05:690e:480a:b0:680:3765:fdeb with SMTP id
 956f58d0204a3-680cf546637mr108377d50.11.1797551297569; Thu, 17 Dec 2026
 15:48:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210091732.4091243-3-omar@blockcast.net> <179724231333.3136.7859767765424325292@kernel.org>
In-Reply-To: <179724231333.3136.7859767765424325292@kernel.org>
From: Omar Ramadan <omar@blockcast.net>
Date: Thu, 17 Dec 2026 15:48:06 -0800
X-Gm-Features: Aa3M54pCSXaOIcEtV_kmVjDeBpzxYjE_sBkMxelsKHJE6SI-EcYmTpgP0BowUDY
Message-ID: <CAEx2XGyZ0cuMd_Ci5jYQxueEhzc39Je8KhsOspZ7UdaN-+BcLQ@mail.gmail.com>
Subject: Re: [PATCH net-next v6 2/3] amt: bound the source-state work of one
 Membership Update
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 09:58:33 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can this budget cut short a legitimate State-Change report?
[...]
> So once the report names more
> than 256 sources in total, work goes over budget.

Yes, the arithmetic is right. The budget is 120,320 at the defaults. A
report with an ALLOW and a BLOCK record for each of the 32 groups fits
with up to 256 record sources; with 257 it reaches 120,335 and its last
record is dropped.

It takes a jumbo underlay or a sender that fragments, as you say. On a
1500-byte underlay the gateway's amt MTU is 1460, and 64 IGMPv3 records
leave room for about 229 sources, which cost 119,915.

When it happens, only the tail records of that one report are dropped,
as if the report had been lost, and the next periodic report restores
the state. I would keep the factor at two. Halving it would truncate
every such report, since the 64 records' bucket walks alone cost
114,688, and raising it weakens the bound the patch is for.

> Does that estimate cover this two-records-per-group form?

Up to 256 record sources it does, but the message does not say so. The
next version will add a sentence saying that the budget also covers an
ALLOW and a BLOCK record for every group, with up to 256 record sources.

> [Severity: Low]
> Should this patch carry Fixes: tags?

I have left them off. Without this patch the work of one Update is
bounded only by its length, up to 64 KiB. At the defaults that is about
8,180 empty records naming one group, 1,792 bucket visits each by this
patch's charge, about 14.7 million in all. The cover letter's UML guest
took 5.8-6.2 ms for the 119 records v3 applied within its 3,850,240
budget, so this would be roughly 20-30 ms under tunnel->lock there.
That is an extrapolation, not a measurement.

But the series is for net-next, 3/3 adds UAPI, and a tag would carry
this patch's budget, which truncates an over-budget report, into stable
trees. If a maintainer wants the tags, the two commits you name are the
ones that added the two handlers: bc54e49c140b ("amt: add
multicast(IGMP) report message handler") and b75f7095d4d4 ("amt: add
mld report message handler").


--
Omar
