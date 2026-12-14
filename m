Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275219;
	b=Ilyhypb6dSR5IpiLq7kfzsWXWFEizgsdfyW5kWkVnKl+CSb22PSbMv4JB42Rq6/vksTM
	 ntQL0qXrL8PinxkFFoJafaTGIUofzU6mnDixxNdgbw1HlWutORiIlCwtOnY0VAtb5snTv
	 JY4qxwcnbcKlP9ZnapMaQoO4Wfm6YzYoqKiKEJdQGLbnZqgfuOl1NqJyAUK0kNnIoZS0c
	 7GneZU6IoOAQFDLxsHquMzoY6koTr+nn3Dblh2sMRziNlJgnNNsXF4RYwwwCaybl2xfUx
	 szoXYyQiUSLa/7rvllrrCIyPVtQGLKdc0CruTcc9HZDoePrbzVVwQHVOw11xPspeFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gqjHEQo+Xk200wQsy5aLXFS1nGQhpXfzNi2Lt83tCJQ=;
	b=zqL4YfcYeuJoSvpGF1nfapuPdCdiyhBfY/20/Nv/tWh8r5oMuZxKDFcheGh6aFPM8SVr
	 7D9G5fB8d1dAGmJihGlchyBfaOVyd5+orcn/eFlgZpd1WM7RCfVlyZuZhoLMgSYzIXYFZ
	 Cf+ziEBeYjtWKEfJijHa74CqidKGu6S0AdWzBaS0ylCWsgyvbCWnl7aohgdZsvMTi8wIe
	 8PK7EDqQ6M4ajphAf/lEqLB0G/G7AzMM7ch/SCxEEPVWAMW9oo/MbjkCEBYcT+CWP7HUi
	 YNaVFRQezf5fKOLGevPRD6kEtNayXVma+FYUCO8cPFB+WCIUmUN8bWGWg6iu/jNR3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpDKq9Sd;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60956606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60956606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpDKq9Sd
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1676838a91.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275219; x=1797880019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqjHEQo+Xk200wQsy5aLXFS1nGQhpXfzNi2Lt83tCJQ=;
        b=zpDKq9SdBWGXgThmqJ3MgwKwvOU2C4zrYdwsTaBl4Cxhh3dj7PQYxG4zho95Bnxv1L
         D7KQ6ylwm2U8yF0a2M+X3m6pf7q2jyKNavUM6FV7cTzExcZ9yAiC3c6psD1Yvk22wQUA
         stCmD4YV+a/hj28NtF+6HOkszgBb4LWa+Yn9kN2w1yU1R1nSC6OERgCctTWVOz7kTvRl
         9LqlUwzwR7DYTwsozm8GS5DXaKo8l4t3RXvWaYxbi1Fjs1fWY/0VAY8/Eb9+xG9itVMG
         wRlpFAMF+LNOocOe1qGEbLbGV4zFE35VJBj9ieAxSwy5GWC2r6AonJ7Q9amVCtg6ccT0
         Wx1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275219; x=1797880019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gqjHEQo+Xk200wQsy5aLXFS1nGQhpXfzNi2Lt83tCJQ=;
        b=0+fJBsMxiI78FxHDXXPMjkqAO+QSiY2Shzddg8MsUmfAbimbHpBOchs9asUyBDnJPC
         QUFEvWAFJQA6YPsByDYlF3GlesCV4Wk0WQ/G1shOQTByqDoBzJSi5HfifVHRl1tfD4SM
         Oy6KKgdJzT4ubFtV9JpPjEyYrMXv04i5pmH/+VqC/9j7sjsL2mmvDuzjYH3e7FkVJC7Q
         1nR2vTy+/2znwog60jLFvjZodY5X5XxpK2ITzG7wk9FaUXWpV+o+537VJeCARmyjdGFc
         R8ETCiZkjmNaHdbpD4tOHcPGvXa2rltEQY8VmQhDW1+EKPSIQfhJwB+vgo3GrV4KBnJu
         w+ag==
X-Forwarded-Encrypted: i=1; AL+hErE3cyz++KnlyU3Zm5wtnVrCcEP3JArmJvmtmow8yg2p9SJaryTMfvhaoN1AqLg04XvGTzVM53Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKKFdQG5892S5X4p+WxCXjc+WxKyVJr/SUEEV7qvyqkEmEK4Lb
	buEXmgPk2VrSOQNv9YxR0A3qgUM+eOHn1w/nw7nwy80TH0uONwpyrwgt
X-Gm-Gg: AZFdTZe2MknrcxtNWQJrDZ3hlNQ2xG6oZnad+usil0EB4/fl2U0DZr24EPyrRMc2bRS
	7I+Rpqvl+6pxX2iKWYGxI0CbU9AQLZvACxmhyABZTwW1JFHmbJ+EcQiac4eMu06i1Yg4lqsvWd2
	QBpe8vwHI5i2PBxpIe7IZyk3rJD8mRNki//1eFTP9+ifSjxcaCcbAKh5HnmiOPcU0/blHIfKZDB
	zAR7gdZglxXkuxc1nx/CPhN2a7kGxf2YI0ZH+QzeiV37P9bQZGJQeiYouwdkoxgUBCoaqpGKOy/
	zl0iVZ6oBLsfmmFKtKxWuERrsKMKLKr+3oIcTTdosq9yojzGz+MIbogDu+E2fn6gQKkJCH2e41M
	VqgCUyfoV0WndZvZEHgh46/ItyvimnL+G+Huq5kKOumVhn08eilt39qSz6zhXSDdmq3fLupuPT8
	33BFexHAhhKLLWgi6iy17Z4YPINU6N1qykSqzrfrJZNHJLtMeZ1T4MGozES/Aba57++xpTpDipE
	iXdohhAgvah0TUDljtA5myGN5qm5/rT1k1+LawQNGcxORDIbcjQ5xoGJ7YyVpZJ3vXfJRSH9jJ6
	Jf4le7NvrYbygLs9aqamcpLJ4affPvqHN68G4Gu4Co+RVm8EyOOMsf0ZLrOzOuCQBtskvtknptm
	VbzJMvIhtheVBhNrQbwBJFDfdKO9KPA==
X-Received: by 2002:a17:90b:268f:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b8e03f7823mr6296167a91.5.1797275217784;
        Mon, 14 Dec 2026 11:06:57 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:86e6:5008:374c:ddd9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8eed2ba55basm746871b3a.22.2026.12.14.11.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:06:57 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: ast@fiberby.net,
	davem@davemloft.net,
	donald.hunter@gmail.com,
	edumazet@kernel.org,
	hemendranaik@gmail.com,
	horms@kernel.org,
	j.koeppeler@tu-berlin.de,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	tahiliani@nitk.edu.in,
	toke@redhat.com,
	vishy0777@gmail.com
Subject: Re: [PATCH net-next v11 1/4] net/sched: sch_fq_pie: add per-flow statistics via class ops
Date: Tue, 15 Dec 2026 00:36:48 +0530
Message-Id: <20261214190648.9946-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179649826042.3148.1503525650306575001@kernel.org>
References: <179649826042.3148.1503525650306575001@kernel.org>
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

Hi,

Please find our reply to the review comment below.

> Would clamping with min_t(u64, READ_ONCE(flow->vars.prob), MAX_PROB)
> before the shift be enough here? Or should pie_calculate_probability()
> cap prob at MAX_PROB itself? That would also cover pie_dump_stats() in
> sch_pie.c, which appears to use the same shift.

Confirmed - pie_dump_stats() does this exact unclamped shift today, so
fixing only fq_pie's new path would diverge from pie's established,
shipped behavior for the same computation. We'd rather propose the
clamp against sch_pie.c directly and mirror it into fq_pie once that
lands, rather than fork the two apart in this series.

The rest of the comments will be addressed in v12.

Thanks,
Hemendra
