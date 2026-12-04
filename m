Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350856;
	b=NFY87hjqObG0cFdH8CnvySJ4FhfNbdcF/jRkJpPDmcS4aI3jV2otZCgi8WyECrPnbsMG
	 a+34LgA8I/Ue19+yPk5fnCkWWlTzGeHhWaz9RA3sGBQ49C1hDpzDdOf0cbHXEKlyxm4zP
	 bAZT6Y/qGAGZWacOaedsmlNki0Zl7hNaIV+TudXQNVeyYnLMyvhePvMKfRDdiqPuTuV2b
	 uEe23d3TLOwrG1JBTEzPA5sqe/cAGh9d0ibL5HOAZDq3zbmw0bdlNEyxalMI+jqyD7hj/
	 Vu2xRS8paNg8Z2NUzAEBGDtQhmJrEz/ePnTDnPz2JEYZZKIvl00jrCNSsr21LcI1Sqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ny75eUgLp4niMiD+s/c/habOYMMwppQ8MqpRitLiKrM=;
	b=VTsldK4UXNoaUAVbIyWo43J2PP9ZCaLE13YRC3snMAcQUZ9qhieW7FIM1G7xGbfzC1wm
	 aZ423Uj6Y/yeZTuGPDfLrqbSfo/bSmJffHZJNbntW4Zi09pnycmXr0D5QLtNqXmoNXSmr
	 zHjcqHohnNA9RaakgKV2eFZBBukN4cFkQNEg8fnfu+hi7vGMq8ntBFmd0GULgfBmBKM9j
	 FFLoR7aVIOpzhrDe7vXOQS3hD37qLvzBSm02YGbRPf1/QMs0tLsyZqAbFBN8SVYcKdq7a
	 z1tHiM6rkzv9hoMC+cCdLElqmrH6j/jbLarPuJVhdvKoiDNuFsC/gvsH4TvnOE8EXXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMnBMbev;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F178606A335
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F178606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMnBMbev
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ccca948203aso296585a12.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 18:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350855; x=1796955655; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ny75eUgLp4niMiD+s/c/habOYMMwppQ8MqpRitLiKrM=;
        b=GMnBMbevdKi4P8vrwScLz0hvjmcUSR1kE1UCHgSQYxdIMmraHnXNID3lcx+o3rz/RI
         dJghQvceTMTY8ea58idGuQnEJZbL61yMQmQceAKGa82RjyyPhFhXglHK5xk3o8fMPmL1
         Fz8WJHbQPMryJ52JpLMimBAzLNpXsnkUw7AoLbMgE7yBX3fIguC7YqCnVCC4JGKom8Y0
         rK/dktTYFV9n/6tQ4paDHTJWyDrJ+yUZKcl9/SLKceBn/Jaq1Edwk+CTkgtsPx8TjiV0
         YMxHfTFWPNahbYxrRslAdJN12GYlpYE18Xx3ajyWb6PuQlt1w1ursnZSA0SOtNRZtj1j
         H1ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350855; x=1796955655;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ny75eUgLp4niMiD+s/c/habOYMMwppQ8MqpRitLiKrM=;
        b=B94WMu8jCwKVTw3cKryADDj6v900k9btiGs5vleSYYlcS06RJxAkqGkg+nWlMnxFqn
         z7RByctFkeA9lI8tff89xzrz0F+J1LkP5PDxZoCqEhkujU9aaj3dogdUVmdyKmwdEHrF
         AUcKpcUaN4DEjtM33ed3wbTPEL0BbwikvhOcBpG/M03QpAA/0EdIH2rEd6xR+E4Fy7FU
         nOQ+jy2/NhwEE3c2pcv88g/tE9O//+qTG/2H7C4fQooJP0p3Beud79qzpI2F1y2CWBMf
         dGaPPe136QfO1rIKrMKfEkiRfheBAeh1sxpVUhLfZxlTSeWqp7NtRAUXYg4EUMuC/XGC
         94Qw==
X-Forwarded-Encrypted: i=1; AL+hErGmQHT3w9ZOcmgTrGbcxPwxR2QsXqwnWVJZiMpGGZjj52ewJWC3QTXO04vI3zDmbzlS2nZ4CYc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Z4g+1iH74OgzLkUVjHL5rV0wivK+HUj7M68aLbBotRG+nwlsF
	UUUxvKIBj148vFCZ+ZSg5T9LGtY4g5l86ipQg4KViYecDnXRCS6A7GZ6
X-Gm-Gg: AZFdTZfgQvHJ9PBXEh0KdkCz+XaDS4iwzO7BH/WQyk5by7PMsN6sf6MPN5A0f9ZDxGb
	AXisFZdXI+joFVX3LcFwCUhOEzGAbxOFR1vKvQ1vps5odk1hsxyKqR2PEWK/QQPm4+Dy/x41rjN
	BQ+bA6i75lv9vnb3ixdvDCLh8v00TCIuZFwRMtd1Vut0OazMuzQen5GXAcJywyICtd2peWIf8dc
	p+ZQk5EDLYZCXfH91HcD6b4GfgrkjYjp3htsvmJV4F7LlJ3d7ShW8Rxl5Ciqr4teDrK9e22AlIV
	BjAcXPX4o+OAcvWkRETQCLaVqZ5eG1LEk9kzsd0vJ0b3r9c1UIFOE1fcyPDu0YCxiHN+Q5F7qkW
	K8F7+B49sv9UGyW0WIBwfTTtS9hMEndsPbgBYu4e0c+pZFoZenncEzg1CjO25oH/XFtA8oT9wVp
	ASVNTaY3FGVZilY+q9wRzjjS0DjK9/p7t6sK5S3CZcHTVIQ2ofbDXtIoOAIaCONxFzuVH5nAiDL
	dxzHPZF0WFik5CsSrEkXqtzaSap4zbKwSXfOwzKMnbCoI9ENYky3fPtxzYFE43Sk/0tmjwjsc22
	xMAxq7FlsKZQl9t481MjFOpDTj6qXQPYuqRKRY1EkGpPb/eS7bhTHwuhp1UmCYOMrhhhaub/k08
	RtIAR9msYZBFXBbU=
X-Received: by 2002:a05:6a21:9182:b0:3e2:8e5b:2a8a with SMTP id adf61e73a8af0-41561939c27mr642229637.31.1796350855299;
        Thu, 03 Dec 2026 18:20:55 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237dd9c1sm375442a12.22.2026.12.03.18.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:20:54 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: mjambigi@linux.ibm.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v3] net/smc: serialize clcsock release against CDC
 receive path
Date: Fri, 04 Dec 2026 10:20:46 +0800
Message-ID: <179635084661.26810.15769092303917006209@gmail.com>
In-Reply-To: <1bd7af43-7043-4263-9d2f-15c6d6318c9e@linux.ibm.com>
References: <179610581608.84222.8603821461741221796@gmail.com>
 <1bd7af43-7043-4263-9d2f-15c6d6318c9e@linux.ibm.com>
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

Hi Mahanta,

Thanks for the detailed review.

You are right on both counts. I verified that 46c28dbd4c23 introduced
the clcsock->sk->sk_shutdown write into the tasklet-context receive
path, while b38d732477e4 predates both halves of the race.

I have sent v4 with both issues addressed:

1. The Fixes: tag now points at 46c28dbd4c23.

2. The patch now closes the class rather than only the CDC site:
   smc_tx_is_corked() guards on conn->freed (and a NULL clcsock check)
   before dereferencing. Since both the writer in smc_conn_free() and
   this reader run under lock_sock(), the access is race-free; a dying
   connection is reported as corked so that no further RDMA writes are
   triggered while teardown is in progress.

I will also review your clcsock lifetime series; as you say it is
net-next hardening and complementary to this targeted stable fix.

Thanks,
Qican Ma
