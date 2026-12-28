Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798474082;
	b=RRPq3wSy5KulIStuJka/zO2hRaRT4F2mSmKNb66P993s8h6lSu4WuP5ww4zyOrLDzRec
	 HUHphAPCgRDEalUZXdp3s/qmU27rZYxzPp74hV28jdTEQOfXp+jasn0o2jbeaOrf6ir76
	 4xG/p87X8jIpchpZIbAy9t227rEoMzzQsz1cW6C+fPqtyfwLbaiN+T3KRjTbroQD8cm0i
	 jUIeqBm+X7BZ4GmLBJUgN9iawMU0PDwQMLbuiFKhsWb+IY9W5hG1h9M2zgKsEUL+RzTKS
	 JsB4qVXvVInlLLebVCAYMsFJ216VrK1Jh89MglGtzFDp3OLlfTzfXT7qduieRQpI1QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=kmiNkh1H40bApaOqY461SXywRi9MnaLTRwZEW5IiZkk=;
	b=oyEeLt9CE/3A/oe4hBageVH22Q9+SVBy+a1DH4QEmMJczXuEsvbO0lo9g5UIc24V2FQv
	 Om/bGXal3G+FtGP/qcIA0d6173LKp1TAcalceU8JYV9GLLi4XoCay4TcJU7mkaAZKQmya
	 DBCmCvUjEKGdf2Czq6FzjC/iRBgeD7bPct06YOJbczrG/ACLl+CdZBmv+lUzSB/C1XK+k
	 LPmqcux9hEYgS6F0eXP0nReTELLiifgmMyTXa/zM4ecElsTkJL+ymi9RL/y+X9nDdAWnu
	 h2qKibxSsRCvKCRYMprN4cIxNAC3QltuAGuwrfp2DAp+nOWPvJ0I78x/W1cIP/p4/VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/dX/toz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443B5606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/dX/toz
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681fc99628bso3702139d50.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:08:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798474081; cv=none;
        d=google.com; s=arc-20260327;
        b=Cg5Yq1RiGWUWJ6ADXzzx0zdjL32ToikXGm7Z0YKZoZHSSOJ4cr5wecraYRhQKD7TsN
         o709ginXZ1KtKgd78bNjCVhPyfGg55DLRMD1mm59Colo80EHrHGu9ISG0nW9yvqWnDZO
         honLW97PsVHpgMeXt0gZE3qO0WI4wy47Uunt5F14prZa0fPqp1NKw3T7PfssG/Dd4wwZ
         ffikn8uh+WXKV6KCbWI10wkfh9ktSffZpCav6ZX3hUNieZSw/7Zfh9wmNgJdMEpgS57x
         rvgsNE5AUfrDodN2ZI19zRVO/PURhLWky2lo1r6bvyIjZyhqbiHQY+xtSCV/D5DTJV2l
         veXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=kmiNkh1H40bApaOqY461SXywRi9MnaLTRwZEW5IiZkk=;
        fh=C3RjX26cY6sdQnm6m0anv5YvWVQVYNGHYmYTmL1icTQ=;
        b=ZRlPJ1IrQqA3HB1DZKZhpZP0Ill059H3fgOYAx+rMIYZayjeKZOB7nOUN+Ac9OlEII
         JhLRB/GdM8lSbqqM/vdd3SRjxh/vwFQidxrmeUD1cK2p1WA9hYR/CGDE9oAMZSXpINpA
         NAb4c9SBx8qoT7vk5En17A9kWtJle6YPnPq4ezX05oD5OTbruRh6uWaJJLlPSzGuHXxN
         1ygCLzUfLOEuoz6ahS4/cTKm4WJqeJjxVRwssaS0bSeztlV+LEuvlVcuOcjpkNPMm1F1
         NFuOktun8LwONnlsOzG51yGok+ESJDjK1wPw1QifY9snfiZ8sFwOHLw09GjdUrecsH5f
         Px+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798474081; x=1799078881; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kmiNkh1H40bApaOqY461SXywRi9MnaLTRwZEW5IiZkk=;
        b=Q/dX/toz2TAy9AtPxEGGhiuBR1ZKujlrkLhJiaTiV3RRstO3zrC8CEJM1RqJanA5tk
         dR7QyQBh2N1csdtMHrTx5urxmuab3rUIMZ4/dnN6ENXPOGaTAAySAv9k587I45LqH3WN
         7wMylWUaNOUCfP4ErL42IUDweL+MyyJoCt55qZD9jwzFE/7hM1ePDe7mCFqqUIFDKNNJ
         3/QSJnW1Ej5qrPtpIuk5F/E631W1ZcllBmugaJDpseokUTQceN0gYtP4mIV/v8NEdeot
         vCBquiCYYWmG5wKlAcn8A2qOfRWR9HNhnpb8VlBKzBYtMc1yMhe4XUjhwRCKyRG1Namn
         eWYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474081; x=1799078881;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kmiNkh1H40bApaOqY461SXywRi9MnaLTRwZEW5IiZkk=;
        b=vuQzT3ixmQIhKFUaqyKhJsyKOOYoJG9gb5RCZqPXeWiYqM3xTvizIwnu0Dw/fB3i2V
         qD4SWdeZ9NG5GUhBrlAaA0ajRVavNuPYSnn/htpqeW+V5Ojj1Hd2FfYNDwiLZTM1Hse3
         KRJ6ppx7ezaZFm31m4pBHZd/uOLTxczFr2qkCgUT3SDQlL/Z/rBngJQEN6ps+32EBAhW
         3uJD++BJic2truWmX/ZgF0X8mxVUQge7P4OtyMQZi1N9FGg41UBe32IFk5TdxGDajiD6
         QPf6cp+53cjYFGqtZlzaRqNcSuQkAfu9YX31Juj7jpNgAEJogPDTfIDp0qD8Av7FJ5em
         h4zg==
X-Gm-Message-State: AB4q+uFlg94fR8G2CgMk7BFqrMudB+sIvBZyUwbEdpEacpRfwOQUZNPX
	F9fDuv+Koi5ncvkA+WQrUnvKIeA6Fg48+NGbUOk9fppJbVaozgiCulX9D6P5bmwDg3C8daxV2ky
	aKTATReTz79EWhoQRv2bD+TpqpMEgeU0=
X-Gm-Gg: AZFdTZelc2oEpybLDH8v9clYPt8HJh7XsHd3u0152GYfALjA1cc9u8Jea6zMfb6fQ7d
	IH4Vz5WA9QtyClVqmIrk3s9TWjVTBKARDHqFA7w7x7SlsB/08yCXK/8MO+cUStEtidpNYUYBIqC
	QpnvipxeYqsKCiKuVE/8clpzIGOXSAVa9eboUNFniYeCD2n42SmYh6KX1s7ZzlD/g1M6fxbpCsS
	Zf0KNrX0Ew2h33zZBoP8+ut/KVLdGiGmSNxxQgKoGOMnb5tw6J4Fr4XCX6vRe0Lqg7sV0LwWiBh
	DGAIQtDnZdxEzPhCzWBJnUjDFWzhD+p7wMGi4HrVUoJxQOAUmgyITvXTQjMBOtW3wIu0+NojBpO
	H5l4loiaGY1a9QK2ZryINZhUl/oGBKQlUQON2MUicTB7NtiHQ6IYtEEa/jO3CLvmfrwL6tyuqbn
	YSbOIb3CfSVK5hUm/q+sDZh9Tg4DP7aBr48sDlOhE3TxuO+kdVs68Hsvnls1eQCw9tPFvy4TO11
	VFexbNo2BMqZJMIHLDiX9IT67rqetFwyr+/yw==
X-Received: by 2002:a05:690e:4008:b0:682:230e:4a72 with SMTP id
 956f58d0204a3-682230e543cmr5551831d50.46.1798474080997; Mon, 28 Dec 2026
 08:08:00 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 08:07:59 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 07:51:51 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 01:21:08 -0800
In-Reply-To: <azIdTM-2aZLPJJRw@fedora>
References: <20261225073156.968-1-goodmandqp@gmail.com> <azG8OiL4ZLm4ZtL3@fedora>
 <CABgadCtE=e8zyBrmR+kPamX=6h4eguf+dVCmm+qPBKrTJhTobA@mail.gmail.com> <azIdTM-2aZLPJJRw@fedora>
From: qipeng ding <goodmandqp@gmail.com>
Date: Mon, 28 Dec 2026 08:07:59 -0800
X-Gm-Features: Aa3M54rtQG-k8vpg3x3rd7To2VNPcK8nhCrbWZl2Jn513b7bw0oIflnR8X6dxB4
Message-ID: <CABgadCtFeUjtZSiFkTxs54A0oG-_cwEg9o_LjStVEZjQyEMJnw@mail.gmail.com>
Subject: Re: [PATCH net-next] selftests: net: fib_tests: preserve failures
 within route count groups
To: hangbin.liu@linux.dev
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, shuah@kernel.org, fmancera@suse.de, kuniyu@google.com
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 28, 2026 at 04:26:52PM +0800, Hangbin Liu wrote:
> Please do not reply as a new standalone email. The reviewer's reply may
> contains context information.

Sorry, Hangbin. I left out your comments in my last reply and made
the discussion harder to follow.

> In that case, you can add a log_test after each check_rt_num. e.g.

Agreed. A separate log_test() with a descriptive name after each
check_rt_num() would also show exactly which count failed.

> But your patch only reset RET before each check_rt_num, which doesn't resolve
> the problem.

In v1 I removed the reset on success inside check_rt_num() and reset
RET once per group. That still left several checks sharing one result.
Your approach is simpler and keeps the helper unchanged.

Ido, I was wrong to include the Fixes tags for a test improvement.
I've only run the isolated checks so far. I'll drop all three tags
and run the full fib_tests.sh on both regular and debug kernels with
ipv6toolkit installed before posting v2 after net-next reopens.

Thanks,
Qipeng Ding
