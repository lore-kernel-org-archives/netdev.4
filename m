Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796427959;
	b=BZ7TnQGP/0ZbQUb697r3ItpNT7klnrxPbjP5uB99hMESXdoUmfeWbaiz/zW4zzKEVQNK
	 WPzOeePxM+pCjaO2hkC0nMo3aHT0ZA4QF98khqdC8AlDP3UgwmRC9e5rqlzUxGvPFrj3E
	 PbN0s/gX41BESJfebngbd0WBthUWngfdbvsYfZFH4Uy3827UVb9qTjh6MUg27LC3luUNh
	 bIMD6Ky4clqGCvSWkY0VG5WKRvEMq7Nf08s6Cb/34YHaq4lJCTJtVv7vlgbWM5Z/3VGTX
	 q0N5kkGYwrr31uC5sTifgJQYcx4QgOFoUxtrL9fSNXjRVky6i4tfIQHuakKqntCngPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
	b=YVx7xy3g2mKH80uAwClle5dVWvLc4Uhj/r+3YYIEQvemC1ifppiTt3xn2+RsUDKd2CKO
	 IRDKvrFjWrMSfti+mpl/gEo4vuiseTw2Cy/bn9lcgxyZw+SpSBHWJBWqtMDxjAjA0XbHI
	 uy+0RElF0nQ9rspkHvzWTQC1qWEISV0XBziE4a9y2977ElMoLHkjLVK8BveHt/C2+fiV1
	 H3ySo3dPvUxOvDjnSJnD2pVGklCVa7fqmlNRZ0BrHmCnd8Iwkd2MCfs8pcy1kVFak3Gvd
	 9CqmnWBNqYiTebcu1ZrCzgaxOcropyoVgNLrCTULwgHmMrOZnxMMKIzjCPA01CxG/3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA61606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA61606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4NAk7o2801230
	for <netdev@vger.kernel.org>; Fri, 4 Dec 2026 15:45:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=AUXe1Kkief6
	3E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=; b=HAKYsxLmOJM79jNzRy4Wwb1Wwyf
	XVCVFh+ntKq9dqbNKtrZEEZqv3YWo2uA1dhPt5UchFWXxYnmmxnAvRHnlE8ugitC
	9FQY1llVjSLqN1n9Yd7ezWQhkTc+f+z8bgVfeSKxa68NlaTHBqQ/qi5eF/6d9zvw
	Swd+IkuktCSQBoNlKA5rDYDChFvj/PYjTW4g4G0JSGviDrBYd4FeG4bXtjmScAjQ
	NDC9mRb99DmAuzJoAe88whiCNHTUfFUEVlNJTFur2nPAwaeKWQyIglXafRWC9UQd
	Z7lVo59Drl/8S8F2uYz5jYUkg9m6EmUzScICCMb0PI2VQJuHgvvnRpkNTaw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tn1my1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1366088a91.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796427958; cv=none;
        d=google.com; s=arc-20260327;
        b=XSV46+kDxK5E/Xs0kcOtjr3GeBYRJxruZVlt0k3h9Aws7AcGISXFXFJtkxTxtjhqAI
         /Cycdk6CDCTJc+lVgCNenEj3S5lx3Hw1r3nfL8yPkWgyzMZLqKW2uhudXc4aArPUMqNO
         LcQEz4RGUEFbfWItdyRWi7fhuyvbaNbCamDkZj7EIozU+ds/xxmZcfVda/w63qQDpzes
         ycI+s4hzLfVI6K/Dj/MiJzXb7qJ4DzVyDrIdr8u+RpXDj3LHgIwRJVgeqJSUWgweh+ui
         duXGeMn5wAoABe2WwU7bM1WTA+jHsVn14A1wV7b+N8VnwN1JkapTGMLlSvMjBbYP1cnc
         Sw0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        fh=0x/+WaaLas9d7uDB3MTp5wJuWIsnpwoXrRVouqVZ5MQ=;
        b=mvcQnEQn3ButpBlbjnX29UwkuUPFjLPPwTIY+bqm5Q3VJq2kelF2jb+Mp3twqFfWhH
         7gpB7imwlWmdwgOyXbL+GDjDXK7XAjB9MNkg9h+iT7EyH5M7ZR5aR052Wtr+bgkJ0+5p
         4shBnB4d9tbKxxOaIQ2wEP5Ckls8eNqBTh6IoqrLYEhGAjcN5l1x2KoQmPvTx5qAt25d
         y3GoYvYKdtHwL1sc3UpQKks7DTDwytw9xb5K3pMYCOapHzQdSAks5knUg8NR9fc16yLN
         i/SdRvhE2DIshTt2YVA6Fb4Gbjj7T2PnAcI4gjtvawv/pZUtG5LgaYBJ7aMp57jHxECe
         KCDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427958; x=1797032758;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        b=YOLRSJt+wXP7+xg/qkN1WTiNyzr8Fv97pblNJ5RjAGcndFdHsZ3QkwrSGrkBluZuBV
         Eq83PywuIwylOLoPEyP7P29qH5mQYKJ6sSOKSlwF9aMWQkAy4wrB0RLbp7RoLkCGHt64
         eFdBj6FpMQQABdydzJszJVDE45G3JXKawRXfTLq/CbjdOrLa2MIDO/J+jmY3haSu2Anr
         BOsYq3GuT85Qtq6utrHFtl7Vg9vLEzuydgc4Twp6c5G2bhsoQ8lioY9gojJHc2hrl4rO
         hAQ9himY3yhW/24qa3izntP9aY6Y8umsmRl4CNigh8oNxlovR0v8lB6/CPy01bFmRvuv
         L67A==
X-Gm-Message-State: AB4q+uEd013knAmefuuXUAiBxVhry4kCctLaTVsth3XD9RaDbhQNVTcV
	cjVhNlduhFN3Uau5bV6AYgQ/55VkIpnBUhObicxqUrmS+dTdw2vIm7xOunaBgXNL/3AtZUQuAOC
	ptT7HemGuKEKrPT0qI7dSFdK/b1rBPY96biCVKvyl9KyMj539LdKZL/cv3gKGa9kJJ4ScuZXep7
	Xt5tFWx8nqvq2WgxjEVIGhprpDZu8WcYQ=
X-Gm-Gg: AZFdTZeB3FTVhsqch8FzCdkP7z8UP5Bb9D1bRIASGaGQTwBtMd9Yut/tILTT+RLZCTC
	IzA1E50l4H0rp6W9aS3cIJT9Ndn/7yID7L21dwnq3ITNzBNEJQYLkt9B1nzD9pJAlNxHJDktA0A
	SKnmZeSYCkp6aiYHVut25iNB3P/GXU7lZxoMVsAIKu83qn8C6wOrPnLLsyWlTakHchc+tHvxe64
	Eb0Gi8XrQFLgFaD5WJzeuGXfxlUjyX1l8TMP323q2lhl6rb57I=
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b5e061c180mr2692715a91.14.1796427957696;
        Fri, 04 Dec 2026 15:45:57 -0800 (PST)
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id
 98e67ed59e1d1-3b5e061c180mr2692689a91.14.1796427957224; Fri, 04 Dec 2026
 15:45:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-7-toddfreed@meta.com>
 <871p87iojw.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <871p87iojw.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:45:46 -0800
X-Gm-Features: Aa3M54oRyg23rPAwpKjCMwP9dE8sc_ZTdz2-0zZzfTWYJ05s5tkdWn6pqkqc9zE
Message-ID: <CADh2yMzq1KdtsTUx5HczsnigZnu2ag9mLPRFp2fW80EaH5wKyw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfX3ia0jjrYtGoD
 A9WeKD7wE8GeW1/vfaa8i0uUYFxWlADJlM+IeRjsue+thIEgPP0dRGIzDxBnS+yPVPxqeNxY1bV
 wXODMydxCtTr5Ca8peZ0Pr/z39NMSpNwpo/9SnE9alHYpasQFRgp+uYUM/Qoo+SECOuSwhBSJzK
 upgIqg6V8PiGPluCs8H73mIfjbVd6WpdKBZppAyfyBR/lUZhdFMh723T5SaLxoIGzBYAKDcyRha
 sGS7N3kTxuBOKr3S0GcxgxELIToThfeMZ1ZIOcrCFqbCjukqJ8HXqIxU7FJ9XfEBMicxnFYvsxn
 7ujGvSNeOFpuxvuD9sa1FWYEzg2SLTP86EcdOriUpXe4OrwQ3ZWZs2F/uJB2lm3tzAG6tQ4gskG
 2bwys8HrO1Du0q98de2o6sWZExz/TuvzhR6DYWyMEIvMkDfWYhUefqm1474XA0u+pHkm7I5NmVV
 VlviIvzd33XQoZHXOtg==
X-Proofpoint-ORIG-GUID: _C13V4xQeUtU05Ss2lpBlT-KrZ3LXBom
X-Proofpoint-GUID: _C13V4xQeUtU05Ss2lpBlT-KrZ3LXBom
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfXwMzahput8eMM
 sBkMwzlcoPv5LKkMU7MzQLOhqYGOmRdNHJgYuUbZzhnRC/ELY7iJW1ecsZawQxPU7Fv/4Vq9GSz
 UQ40dHzbulVo8i3+XOIbzTSn/iNtWL0=
X-Authority-Analysis: v=2.4 cv=cfpHPXDM c=1 sm=1 tr=0 ts=6b1350b6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=o9-aMwXUQpbz1PAJKCMA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> > +             if (unlikely(skb_is_decrypted(skb) || tcf_psp_sk_offload(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             if (unlikely(!tcf_psp_set_transport_header(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             skb_dst_drop(skb);
> > +             skb_dst_set(skb, dst_clone(&params->md->dst));
>
> I'll continue my perf questions! dst_clone() -- potential contention
> point/cacheline ping-pong for multiple cores sharing the assoc?

Yeah, definitely.

I implemented a percpu METADATA_PSP dst, and it shows a substantial perf boost.
Measured this on x86_64 with CX7, with 32 threads sending 64 byte UDP, each
thread matched by its own flower filter:

                                       v3 (shared dst)   percpu dst
  all filters use one encap action        10.6 Mpps       14.0 Mpps
  each filter has its own encap action    14.0 Mpps

perf shows the time in the dst refcount: dst_release() at Tx completion,
and around the action call in tcf_classify().

In v4 I'll have the action keep one METADATA_PSP dst per possible CPU.

Each dst is 256 bytes, and with a lot of cores and a lot of rules, that
can eat up quite a bit of memory.

I'll note that, as is noted in the docs, PSP is primarily intended for
use with hardware offload. With hardware offload (coming in the next
series), and skip_sw, these dsts won't be allocated at all.

But for the sw use case the percpu dst's are the right trade-off.

-Todd
