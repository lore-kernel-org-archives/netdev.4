Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200133;
	b=dsmk9k8cF7NIjbabPE6w7dpWLYb+VsJqbhWROnakeGlpijeqKM6W+8hSIlGHZ8WtSlGA
	 BPAQaE3TIAakrJi3RKvVEPX5k7n4o0wVgfGjxSFkYa8PmUZOwbzcSHxsagRfsD9XfKfLm
	 uk7LA+T5AJwePDiZ5nrob/MREd2vOg8MW5KRjldheeS8vU4SfsEj7TjRVDU2KBBGE4WTm
	 CHNPStCJYJwMoayuJN0lRLs6otG8nkjDJypMEvdA/jrB7qHPPpNL2ScECzDMezjvNZd/T
	 zDL+teCufDEn/6usVSJ8rlg03b9jVY7JdZ1apUMmWYS3TRKvOhczHA4Zp1p/AEP+Hsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=poEPzwL/i93O3nU8S0usT6ZrP3Z2r7ggZAQkYleXpv4=;
	b=MNkIFbEpnBPph7OZ15VqlDgo4VUASRAfFbsKMenXKdeQSIbrQxtPUgTIMtE10Aa3dqyp
	 1DCALjR9XqsC2MfiowA4rHYR79lcbKtFUpQNZHjN7N56dA8qSKLr4odRzEoNjjIjimIyE
	 CSpNfbvZO/XLH/y/R6rW2/nrnb5AZepijTzC5kvjEGTJJWnOHFjH7RzD9dT3UUP0bpdXl
	 Fu3iUCOWdoCwWUgU1ZFNmleWX8lD3BsxDdTHPCQqx+xMAAqYGSGf4HtPKyKMyon8OBf1d
	 356L/noNDNLgrlYeydFNl8Di5pALQmyps0cAuNtiTeWr59FFuvKRQYz1SR1jOo/ACnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7ZfHXyM;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269DB606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 08:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7ZfHXyM
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94961ed97bcso1243325785a.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 00:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200132; x=1796804932; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=poEPzwL/i93O3nU8S0usT6ZrP3Z2r7ggZAQkYleXpv4=;
        b=z7ZfHXyMeRaJ0LdO4VpVv4kjRE5swV28xxszhRjFvRdqPWaMe73kBp57GkGGXpykkW
         yX/PrupB0ruIRelYUhEhzUzzflrgNZcg1FOT2lhfMIQ2CPPZg+nofP04KxmcaHVXfKDm
         hCXLNpTYucQvEmpHNe0WvWwea9enkbRp7V+/JvJbORln6Zz1+v6qw/PyTHSq2RGJL2Wd
         X4h8vDjxBbboX0S7zeJkAvnAdtbYCfeqNCGhdA19QZSszj4vqIrV0qiY/XvbrHdWnUbG
         4/IH9ua1sklI0vh/bNg0WuzvQIlOHjE7KwwQTe9BFi1nrW1ZPsyljbnJPCHTEAc+uPUq
         B1sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200132; x=1796804932;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=poEPzwL/i93O3nU8S0usT6ZrP3Z2r7ggZAQkYleXpv4=;
        b=cG1lekwtBueqwdnHljkgKb7aq0x07xM7ZKEChrQ/Ny9vQqIdrcyc46z0S5O0UwXaI4
         xu6DxqywwZDT3lWZA4enTLM6AFiyDA15uPejmRDlDbCDgPew5n1utHLxIPMAgReyb0M/
         DikNRHqDgAkWuWckqvmSzxHs/c72zP0J+tzEM4rGefw7tPbiejkUgVJd+b4FJPjAF/0W
         ms0wt+dHMaTTcGsWxSIzvvKvemDN/8UZUd2aSTP9hcCSnHWxC7qeiFRb1lFtcAyvfwEf
         qKu0PtlOmNB6GH1wAH8TvE5xzhzU/43ODY5EtPANWxn5K97kiohF0AV7RAklg1Htj2s6
         anUg==
X-Forwarded-Encrypted: i=1; AL+hErEfRGoG0fuAfzPRYszjHSfRAl/vfKvW16HeGu5j8K5COWEtpXrcgm1xXI5hXZDvt6njEa4ZTMI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xiQv6k3z3nPNL/Gs5Nue7noyyVY7nYfy66AX9gv7yuJaWUD0h
	YZj4Vt4tPeD6KxLYNGnv94WwwG8jXLsEYsX9h3GRp7byhEJRNPYbQrv9
X-Gm-Gg: AZFdTZcggENJ6iggyyJ/PEoutznePUNw9nfuDVZwF6bs6L3kamnzZzC20b6gSKWgEH3
	Z6Phv9BIfV1kZB6+lOuwxQ6EUBplyyHz1PAku0vDxpRu0Ubwio0RD+wmMJS6Ys/nedeOvZ9XzZC
	P1aZU3+BJ8R2TurNXD7ncGwXAsQNlSiq1urfIW2MiySLOt5iAmuyItkkj7FG9vzSFci/gNalfIY
	xZlrlRl9lnBhZwE0ddGpje+SXgnJEI3iYItZoyPG7Ew2RC+XhuQnqeIe1ZEzFNcF/BsPTwGcZOm
	a63ylp168Qq21Dj3oJ4TF5tZW0ZZg/pzU9uXxmencRRPp8wlorC/o3qIaTPaN7pgOvOUGqFSy2v
	NpNa47fqHda84TtmzKK7VOb2Q/d8RhyT99ICuidUGHBLlLmdUFbicTc4gZwEbHMaSiU5rFFk71G
	3CUPDf3MPu8uHIK/vHO5n4bj2cgSH0hKui5eASWaKCkEaEdbxsRdjPn5cLS+HVaWgmKl25wii56
	qC9UTa3eZDoQ+2qU1Lok32traTYrZ4/s0L+mbgoBmb0AnnGxVVfjMVdAIVpD0YMr2OzzEXJxRny
	3LyAXNp9x1HQLAqT9kso2XsK6EsHapC+fg==
X-Received: by 2002:a05:620a:649a:b0:949:a690:e658 with SMTP id af79cd13be357-949bac81583mr6510062685a.77.1796200132196;
        Wed, 02 Dec 2026 00:28:52 -0800 (PST)
Received: from smtpclient.apple ([45.11.230.80])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb031601sm3022954685a.6.2026.12.02.00.28.44
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:28:51 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v4] net/sched: cbs: perform rate conversions in signed
 64-bit arithmetic
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <179611553124.3305.1063742348769175720@kernel.org>
Date: Wed, 2 Dec 2026 16:28:31 +0800
Cc: vinicius.gomes@intel.com,
 jhs@mojatatu.com,
 xiyou.wangcong@gmail.com,
 jiri@resnulli.us,
 davem@davemloft.net,
 edumazet@google.com,
 kuba@kernel.org,
 pabeni@redhat.com,
 horms@kernel.org,
 victor@mojatatu.com,
 mhm.dawod@gmail.com,
 esalomatkina@ispras.ru,
 netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <CC823E5F-D642-4C58-8476-1B4352A27B91@gmail.com>
References: <20261201085406.228-1-163wangjack@gmail.com>
 <179611553124.3305.1063742348769175720@kernel.org>
To: netdev-bot+sinfo@kernel.org
X-Mailer: Apple Mail (2.3864.600.51.1.1)


Thanks for mention this, I forget to describe the problem in my new =
version. As the version 1-3 cover, =E2=80=9Ccbs_set_port_rate() and =
cbs_change() multiply link rates and slope values by BYTES_PER_KBIT, an =
unsigned long constant.  On 32-bit architectures, the multiplications =
therefore take place in 32-bit unsigned arithmetic before the results =
are assigned to s64 fields.=E2=80=9D This is the main problem this =
series aiming to solve.

During v1-v3 the Sashikomention other problem I missed =
with.=E2=80=9Dq->idleslope=E2=80=9D and =E2=80=9Cq->sendslope=E2=80=9D =
will be tearing by 32-bit machine, I change idleslope and sendslope to =
atomic64_t type to solve this.Here is the main change reason for my =
patch.

Jamal Hadi Salim mention cbs is still have a watchdog problem. I try to =
solve in v2 and v3 and it did not work well. Considering Mohamed is do a =
patch relevant to this patch, I believe separating this is a better way. =
For watchdog issue, I will send another patch to deal with.
