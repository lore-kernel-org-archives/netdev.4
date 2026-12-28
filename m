Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798483351;
	b=YQBB1an+QKg9DWyA1KP/VgRMI6hsgXbn5+LDQT6P5dqkqAQbBnZDG3asDljJQCpL74QT
	 0Es5ydj4szucmqPD3dho/IFIplwVTaQtrs2KNcwS/Ttk5IGG4MhHQvK6FiKyDUJ8fNzh6
	 848t+7KXIKS1SRyaYMe5ng4KW7m9SkNC9aGXqGWvPByG+ljKwA6PBgxm/USdc7yQB1HtN
	 cSEMqJI8tfVdUwk+qFvcHN2F+BzJq3bM4NlutNr4H1DlOPO2oj9gFHnvq55lf2Ppvm0Ue
	 RW+XU3j+YCmEZYQjCbHQnP5JqT3LUrX2QReMgbttVgKrtRTsDNW4AzCe0heI4+wGyjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1RWcFja0jHk3+M7BcggUTlxvp36wjNa3L5jOjzLmsD4=;
	b=LLA+Fu2qSPnqVESivJNDM4DQDdAOJONUcGClxxptH9ez0QD4xcBuzsgzGaUDYSgjlLDy
	 DPc2c5ybn1ujtbWtgXoDvSCR804l2kFt9oXQMYiT5NojX7c44N9X/W4Sb71m9DbU+7ncv
	 D/259y6REjdhwSFuZSV5ARLiLWu7fKRgiKRRZpBORjX7+2l1AJcG4nRL0Y05TWEF8dGBM
	 +8XmRcM2L9okC4fikzj7xZigy/c614hMuq7A0CQFhs2BH+/2C7UoVaHGBZmy+3y0pf9dp
	 CmQE7wsJTwQdc3KjdRcwkQnhz7ftU17+doeHu8xT4X+j7zxXOA/WeZ0KMsUJdPbbXpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=BZdr7b6U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2201606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 18:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2201606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=BZdr7b6U
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680956596cbso3652611d50.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 10:42:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798483350; cv=none;
        d=google.com; s=arc-20260327;
        b=i0kBYBwoG1MaJqqmmCSjYJqp+VWrqnIeijM4WoIIKsl2bhcRfXbRSmkou0dXb1cerw
         pIYsUmiPtwyZtzQq/ZyA+/h5DMjsiNihxvaX7Mb/ln3T0KG5c76K3RiOFlYYSziwitqQ
         C94rEk+w03dM85vwwLbqTRQXGnSv7qCkb2TSISJV5Zn4UDsgHo7rIg3Ho+Gq/E+X3J5X
         4k7pis7OgLJRgFo2Vs3OMxd6sVsZFtGKBqWr9T4WW/HAPrlFvcF0uf3e6qKnXEk4aQv6
         FuThNrWkGLsaegkpx7VlgCaueMenG/P5mtJqIaIWBLQZDit7B3teEHNl50iKAF/2bayB
         nXQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1RWcFja0jHk3+M7BcggUTlxvp36wjNa3L5jOjzLmsD4=;
        fh=87IjYPhkdV8EbB7F3SKEItNEsZ5oZtid+hHx5HINfrE=;
        b=HxxYCqgf/l1tAxMJ4FL30ysM2M5A+Q45/U5l+S5lIVDdS4X/DVEH8lpgrt7LqR1BuW
         C+JGPDJSeldi0MHWvbWLr7TR2LJpmqpw7F//ipQcz/6ITLNXBEBs1pH6rShvjO/zRgEC
         3f43ivC39QierlpuvuoBoE9Peup+rnVVftXJVCatVKEjK1/gc5wtxKVtqx6nY+7P62e/
         Ex+COqyaeICdfAoFy/yG6zIGNJvVj7y5HX3Kbs5JAieTYSAgATro/F0m6u7x35spwVtD
         zQ4VEdH8q9VVc0bqywBoy+H4hg1ng1Me0PACa+E8HGeAEVEVnNbWx2isPt3TZ7wUriSP
         hEZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798483350; x=1799088150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1RWcFja0jHk3+M7BcggUTlxvp36wjNa3L5jOjzLmsD4=;
        b=BZdr7b6UJJhpeBWKyTt/ZLH9bg2C5C2Yf0YZ1txzbSeEFSJ8Iwoc5R1wut+K/khEm1
         dfJeCZu5EoyHKmYgQNMjMLzQpE0yWpkbbR1854q/Nb49k9NzhMQmjFW3ZKsKnmNeRCPp
         esVWqi0jIeWdWNTuRifd+Klds87RCoHK51PT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483350; x=1799088150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RWcFja0jHk3+M7BcggUTlxvp36wjNa3L5jOjzLmsD4=;
        b=jPGjRlBdDOp6bsr3oskU64Mt6PSXs6QdjuVBtHkruC1J+XLB7ZRFNW4fdRo4eYlVsS
         B2n81JkIWLS9u2WYwOh+MjurSNQzyQ67Y+MnQTmdZCpgXnCxn28NN5MiB2zGem1c06Zf
         URcpjWrATpyTiLvDOI4oJqJC2ZfPXbcJQ2M5RgSw0F8Cjjbn5quThrv56fbtRBxB0HVg
         W2QUd3gJkFCZAmKMFexmVS5pKGOfQ0JSHnRLT8pHp+C4i+FQIGy7DR7eSO1TBe4pb5K1
         9Jww6hY0zcixNKTux08j4Qbdc4gaze7uSm3xWqyTEjH8uEDfoZlnHsJBZ2bVRP3t2fUY
         VXhg==
X-Forwarded-Encrypted: i=1; AL+hErEXMGOTx/fQay8ooHScjWRPWZ58UZf6loWJ1BDKyhjRdBclolM05FOI1krTpf7gW+dMBVp9CKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzRvATppzT9YEvx8edJE2BN0DrB3ZNhhUQEXQbIWz7sErExt/2
	CgmPjDCaujLbiBFg7BCZ6SRftZQzRTKrpQaWJDQRQmdlDhCgINgsz81CNB2J4poW/YGkVxE+Fld
	whiSBKZC72ZT8h2xm3+quT28vVflLzZL2Z80BIewV
X-Gm-Gg: AZFdTZejHFPTZ1vKdV93+2hcN9od2Bh6E9GTz3gs1V7/Nla8wmy88UVK/3xKm5t8up3
	pJZnlczfAHp+Wh8aN7qpz3Zw8TjcVa+oJqo5ZJXPDl8J6sn+DVLp2wUh0UOs4w1eXM4gUt9C7s8
	YIb8GMhnjLC8hryfMMUakMaT2Q9TitrI+DtqKfE+m7y5p0j5CLfNIcPW/KBPYsnR9qqYlTrvl0X
	Q0r/P3TDsgeMCdK3wKBKBFAZ3JGA0OdwQVO3c9VHVvMUTAXBvnYHriUlaeADHoiY/ZDBArq0n1a
	HQu1mKDeQ4gpf/HreCrnJxMWHbneUfsCFPkPC/Nt7K8tdsNPU+zLgsLlR1zxtS1Q57s3Y0ciSFI
	zDalvZ2nKef3Wwj5Q/zPvrgaqK/ZYcyK6986EFzGz9qfiM1c5iXdIkmPCyKyZPPVH9uOC0bOQ
X-Received: by 2002:a05:690e:11cb:b0:680:95b2:887a with SMTP id
 956f58d0204a3-6820eb47f4amr7235090d50.53.1798483349962; Mon, 28 Dec 2026
 10:42:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228113014.252835-1-omermetekaya0@gmail.com> <20261228113014.252835-2-omermetekaya0@gmail.com>
In-Reply-To: <20261228113014.252835-2-omermetekaya0@gmail.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 15:42:17 -0300
X-Gm-Features: Aa3M54rY6jNUgBUG_I3svH00I3mSlk5XrHHp85IvFy3aty-rEDzj8TGcffOWXKc
Message-ID: <CA+NMeC_K8GZKM033_9B7461nVnyZwY0SWN=VyXBDzpeP2gtd5w@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] net/sched: fq_pie: serialize the reset with
 the timer
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>, "V. Saicharan" <vsaicharan1998@gmail.com>, 
	Gautam Ramakrishnan <gautamramk@gmail.com>, Mohit Bhasi <mohitbhasi1998@gmail.com>, 
	Leslie Monis <lesliemonis@gmail.com>, 
	syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com, 
	"Sachin D. Patil" <sdp.sachin@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 8:30=E2=80=AFAM =C3=96mer Mete Kaya <omermetekaya0@=
gmail.com> wrote:
>
> fq_pie_reset() can run without the root lock when the qdisc is destroyed,
> while the adaptation timer is only stopped later in fq_pie_destroy(). The
> timer can run during the reset and, for example, divide by a flow's
> avg_dq_rate while it is being cleared.
>
> Checking the refcount is not enough, as a child of a destroyed parent is
> reset while its refcount is still 1. Protect the flows with a private loc=
k
> instead.
>
> Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
> Reported-by: syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D35aa3f316d1a1d6b905e
> Suggested-by: Victor Nogueira <victor@mojatatu.com>
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
