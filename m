Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731208;
	b=WAuqb2CIpUW04mi5pjTtaFMo5K6MGktwUv1RoOkZLVjfo1wBMpxX2U5zKiazAh55W0nc
	 KOb5qGIJcrSjZXgyw7m545siKNnpT4xsKw8cJ1Wga2rQbKPYQbI1yhbrRBSk3QQpCNW4e
	 Abo8XB2+ET0Tc7swndIPPuXKY8T7em9T/TBbFt3/QCNnW6MPhkJHxNZFgfJU0ix4yILhe
	 pgHeDZ+j+Dxr7oUSDan8D0yiFU5EbxbjsoYCtvWGDL3QgrXLf+LtiZtMMpp6D5SkorTtH
	 N15e2F1ovNLQE+WjwpdzEnN9poNyDrQG8rQhqmTGMo0n2QREKOfqlz6f5DvzXVCK5Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HXWVG0fjIRsZ9L0+SQnpARs3mo7GXrgbJPH4jUX605A=;
	b=o/FYJq5I0nFurkhodqTqbjgvwmnL6hv5T8vVGpVF0+vNYTBz66qvylW6Df3FfZIuXTMx
	 RhAkRiQXDtFxbg5EPpt9qzyIvhv7iWQVnWF+NRQbrZCnGQvwiYlUQXv8yZl9wAOytn4Cx
	 S3Rrz+PgKfMK4/8LxFQZrdEIReRarxjte10w1isu3td6uw+/34hcKOvKQ/5j15YNnxAwR
	 4y26tleBr9kFaYhm1MfM2mJ01nK75JP7Vc2kNEd5cAyAjJBDQv3JL5KRp2R+zZ4daP2cd
	 qTmnzIAq93ObBuRGYnPpwQT3shPDnZ/ZDtwuS1k7p1XfLRIgv8Z0RRzf1RokmjDIASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vduzCNmg;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB9A606A334
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB9A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vduzCNmg
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso638470a91.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 04:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796731207; x=1797336007; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXWVG0fjIRsZ9L0+SQnpARs3mo7GXrgbJPH4jUX605A=;
        b=vduzCNmgB4QTtyaBV+igkjtI7Gt+Dh5HI1TL0Pf+kOcZaZJ0z/EikJsjVHbSmfO06+
         C8X0ssxohr4VXhzKx3fxw8UTvQ4MzgDPxwK0xz0sHSuU65/yOmQP38BwQxL1ur5KB+Ra
         Q9rb8pmD6tzcfbbaXFC4l7v78dLLN8KExC4rGyw035Q+7FW/V31CIDSNARXZa+O6T1M5
         R57o3c2VUbeB4p+DO0Ke4qPs7ET59pkDjqRuaFX+uW9TORN/Rqvcqr4dcHzK9YBUlVVi
         wqlA+m2PK3arBx7vkDlX0eKx5qBFLjkvZItCtSw5Q4WvcXaJc/LteIzWzLMpI0+CYYvB
         cXQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731207; x=1797336007;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXWVG0fjIRsZ9L0+SQnpARs3mo7GXrgbJPH4jUX605A=;
        b=Yb76UxkuKdzajNcGGbpUBXiHc00eNuThKJXtWxycz9clnkr/4SAQ6zvimMuqwli6Yi
         WqOqsTng39AV6/QRK5+6Iv2HgzAO245XdW+JGiJFb0g7zPUNBTcG5+wXLkZsbSn2iKdL
         dF8ZFh7LmLG9uicH/MUH+MfSHEzz3N0p284a8/ddlHHFEwp2PQN/hh2+XFnRctmhjwoq
         JfsEfCkKDQGJGRw1vP+jJKvcubAKaKknoTRyZQL6dpsjvqQPL8hau1dgZV5NNluH+d/o
         HPhp3opUOPAiMTRfCtMpWOFfCdLqGLT+oNSS1aJG9VBBAxFxEkQBhuLYG3aXo4pdZuDD
         eQfQ==
X-Gm-Message-State: AB4q+uGNfLGCd0AnJNnCP8mrRpeEfx0/2p0sy+pYMbPCN6IekhK+DoSj
	DMnzTd9ipsm4Om2obLdb+Om9iNKWbMvv4U/qH9GIwK1PpJcuOtLeskgQ
X-Gm-Gg: AZFdTZe45eTthHyX89kkNvBrcdcRs5axEjmn8E5IRy8mR4keGMG1dwiZBk2o3Lt/hA2
	xrtcT3vOnlU7bt7RpZFi1k9319DUmi5/oJz9Ffw1ZvZugCU9JiULuGBik672XyaBmUhv1S5uKFh
	TrWeiWayq5J+tlz6e2xaNw/Jgj1ub6w9j4NsCfb8L6Ia8xhs8MHAkcd07zBvNpDHPfXjZKs4vTq
	hxUnl7kOKJQH20TLoaLbhTnMHbQ/odh0uM0Yig55OQRPBs9VT9I4belFkoOkLYEN9Jqxdhne7ov
	sxGAddFEy8WOiwZ4h3R+z6KOsLNaXpcQWt2ikz6i2KoW1o6pd2qIbuqLp5paMvGqPl4oZurmHKT
	5GQxPJNRAOIvhqNm52T1xTb2Uyg75ZrpUMxRf8VRJ2HR3dErhgvGhOt3QPwcOQCpJB/JKltO0L2
	A2o4saSnG2IE346MtoJuAR+P/5aksHhcEln+wQdbM6NE7irfMfSsDiNhP7ZfU7fD9kbckw3Vb34
	iiBlJDPoqbproJ2BdTF0/nW1IL47t84Eu/niK2fA+Pp+kqkoC9vb8Vfpp/sHpM8uNw3w+i8JjJv
	4gnsx91hRM2gm5vI1dh2KVjYTpq42biDOdXzN+xow/2Qkebbj7sucjrPVFy1ngk/2u+p2SHzf6T
	ogpDp/Cta0o+1p0abizot4olQSpnq
X-Received: by 2002:a17:90b:3d90:b0:3b4:1926:9e9c with SMTP id 98e67ed59e1d1-3b5e06370damr11651885a91.30.1796731207166;
        Tue, 08 Dec 2026 04:00:07 -0800 (PST)
Received: from reply.eml (n11212090147.netvigator.com. [112.120.90.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c8fasm4312088a91.5.2026.12.08.04.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:00:06 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
 David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, stable@vger.kernel.org,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com,
 Mark Greer <mgreer@animalcreek.com>, Uwe =?utf-8?q?Kleine-K=C3=B6nig?=
 (The Capable Hub) <u.kleine-koenig@baylibre.com>,
 Ian Ray <ian.ray@gehealthcare.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Thierry Escande <thierry.escande@linux.intel.com>,
 Samuel Ortiz <sameo@linux.intel.com>
Subject: Re: [PATCH net v3 1/1] nfc: digital: fix use-after-free in unregister
Date: Tue, 08 Dec 2026 19:59:59 +0800
Message-ID: <20261208195959.18336-reply-xuyuqiabc@gmail.com>
In-Reply-To: <20261202153135.109610-2-horms@kernel.org>
References: <20261121181620.57904-1-xuyuqiabc@gmail.com>
 <20261202153135.109610-2-horms@kernel.org>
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

Hi Simon,

Thanks for the review.

> [Severity: High]
>
> This is a pre-existing issue, but with this change, can
> trf7970a_issue_eof() leave the driver stuck with a stale cb_arg when
> trf7970a_cmd() fails?

You are right. v4 returns from trf7970a_issue_eof() immediately after
each trf7970a_send_err_upstream() call. A failed FIFO reset or EOF command
therefore completes the command once, leaves the state at IDLE, and does
not issue the next command or re-arm the timeout for a command that is
already gone.

> [Severity: Low]
>
> Does this conditional store change anything?
> ...
> So ignore_timeout ends up true whichever branch is taken here.
> ...
> Could the commit message say that the abort and shutdown hunks depend
> on the trf7970a_send_upstream() change, so a backport does not take one
> without the other? Alternatively, could the redundant
> cancel_delayed_work() and conditional store be dropped?

Agreed. v4 drops the redundant cancel_delayed_work()/conditional stores
from trf7970a_abort_cmd() and trf7970a_shutdown(). The unconditional
ignore_timeout store in trf7970a_send_upstream() is the protection point,
and the commit message now says that the abort and shutdown paths rely
on it.

v4 is now sent as a new thread.

Thanks,
Yuqi

