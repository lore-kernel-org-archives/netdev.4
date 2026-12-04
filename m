Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421851;
	b=WyH1bahlGLSYTMyEGrNk+76u1Keko303L515iQSR+gjg8hUl6zdFDI8rAXN/F00hTAGZ
	 5FlJYCNAS9pyIk1ErwaI3BFBKz/faDSUDV4i+ldfF3IXJ1mI0tAXonEC75PzGrhq6+HaD
	 h3q/1gzEBQPSMJciWHEDC7FftPS2HiMS7IIzOVmrSgg/MgYCvsqxSmTmogzx7Jq8QpuJs
	 u+JtHiHXfRaOgLI8V/esxwexMKzs2QhFO7nxshqbyrEwFJ7yjRTu+knHiPMRx9hPGXDRY
	 2YDiglewTxpfo/kxgugmlyZyjvU3Vzr8FKCf+Q1jDfHQUfWDDjwoUXkTUjU/KRgCvrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zqjVZmlmb/zyyapAk3LTzBmzs+Fl49+O7QPGkHX9l+I=;
	b=btbyAvu6LBVEtxvfhQkjJnbAflPyIuf9VUkgVEcS58UnHGBYcBZGa+HZDb0nHoLshh/U
	 vN5wWDde1GEUrZWa8bMr2jYlEbqGIpQYDS2q8Ad8Rl6oLzc0oW5N95PRkvj9jNrzVVEhM
	 /6xhr8NA9xtJ3YVYK2y1MGjQPqc4972KLjq4LCLv5smosr0EaxLGCfYzWUtG0+WmSs2Im
	 IwEWm+S9rGA05CVeCbjyRPQ/Yz2c+BQpZb9FXsElCOLwzqMWktgftkCln9Rmj8AV2VmUW
	 03QcjAQ8ZIvQJxtJN6Av33ycjDwndKkSqKoFeIoj8aL1B+Xw3PN206jl0pUwNTe44bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QhhhZmL0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDC4606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDC4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QhhhZmL0
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1050a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:04:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796421850; cv=none;
        d=google.com; s=arc-20260327;
        b=GbucManWLhtYf76NU2e440Sx9y5Mjwii33w08nemAkYo007TIVLtJtMdX4A7ZzweXB
         ZqW6xKf80gGhinq51boW2+uAu76kvwkdYYSd8+Js8pBrt7/e38YqFUq/rnNdLH8mUcOt
         +AvnSR4Er5Bin2h8N6nU4BfG3hRz4CTQjl5EqwzEp06lPmupwW5bTZdUMbAjJxqIlYDZ
         LUF1wks2/sGYM5e34YjuerfRUUZRqT7ERD93o7uZEG4Sn+CM2oPQZGqEMzTwTUTFByIP
         kd5CbBF3q54kXulCMDf+xun13ZlbLNu9OZEtjpozyRPPK1JQuiKaekWghbzzRqgKzgd5
         vy6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zqjVZmlmb/zyyapAk3LTzBmzs+Fl49+O7QPGkHX9l+I=;
        fh=Q/WwU4e6N1q7A5lmuI9jfTqCWJ+hYgPuP9c97fnIIUU=;
        b=oCvPJ18gqw62oLMCvcYveU7jwQMvSr+Jv2+9z2VZWavRwHGE50j4MgGewoJgKgdlP/
         q1HwdacGfRcBRFlWeB6QAGaOMa2Sr+UB8BOp41SRXsk48HGnejpKH5OyR60hG6uXjZdb
         Dk3SW6S+v9HCY46+m7s/FMjW9rKQ+RHYZfqKnVmSBsCgHbE7Np1X10Ygle4lvG4njjyG
         L8agfCkdWvHqdNmGWc07Q+G++vVgXkZA2DSBGFM2My4a1daTDx+aCyx+7Ng4jWOTnYy8
         RPUU2OO/mbh2P/ycSwu5voD0z4hTpqpz0yPfFhsS1QuNec6zlQzWhUXQn0exdwdRHlGI
         q6dg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796421850; x=1797026650; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqjVZmlmb/zyyapAk3LTzBmzs+Fl49+O7QPGkHX9l+I=;
        b=QhhhZmL0ERY9UH6eLb3AlHF6YAVD2NMq7KoRQvKt88edCeX0zsr8naGRLH9YDa3Agj
         nJmcF4F/cTeezFYQwL+08vp3dwsNIH6LNVQUDmPaCHwYmXTygHP5I1FlzPJxPWrE0ziM
         ySmwahTs3A1xulTBfjET0k6j71vqoEX+3/mqllXl8nE+669m1y78yCFt9ohyBHwrVwwT
         +P2zC2E8+9dzo6AWgpo5FUMXbbigdor+E+Us9Vfq8vbdNVZpgpc74/SaE3uhXivXfJMH
         ++n5U0GYPb6arVeoFlQlesO4ZKeFyBqWkjSUlgJC0INoRbnUwKX8PRSEqM6E+lw+6QYo
         uDoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421850; x=1797026650;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zqjVZmlmb/zyyapAk3LTzBmzs+Fl49+O7QPGkHX9l+I=;
        b=FXDrNsXagkIfIvNYwH5DbKgHrUSPzQ/8AKVlEtuMmhoRhv2pqvoB2uVt2NGrInP4Cj
         S2wQin4t5ZOYE+0R0xzeZl3EaNSSwDpK0a2DPUnvu//DuEhZS0PresKhOzxP+0liZYny
         6hXTTSkhptLQYK6rzAjQDzF/gvENy16hbq+ax+YOZucHYEyHFBFHmodchOjL4ihPNMkz
         sgbTwh0ZfF7W/JoUoocj2ORPv933jHiDPQA5D4y6unTTgHwHYESc+yLcSxuPwsb9wbQK
         uhaP6SRx6sUKBjKZo/u7Eb28S1yUzOsjVwNWAZiPvjNB9MPcH7kua8riWxtjv08Vm7kA
         oEWQ==
X-Forwarded-Encrypted: i=1; AL+hErGeoQt1e3dcddDGdalg+gWYw2gBagDrYPCWSprKC4hqhAjD3CMbCArf+zPFn1vdCc2qH9Xp1iY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFWEciLV+whgBaXln4XBQcX6it74VJg7SMwlet1jm5p/Cc5r/f
	mPVDXWs3G+tzejtEF5E/rcLwKJ+y7BDYLPI3LnLVV/B9Y/LbXSTI9OkJwKpH+41oPc6CC+bp597
	Fq8e/EoWrDOktt341Klf7eA/Vvb095e4WyETX+6Rm
X-Gm-Gg: AZFdTZeKA1F5wN5cZQ0o+n/igZZPc0UGc8qx3t1HTJZgvtfa2w6a6XRsHBrT83NcCkq
	X+mYLN4nOYTddtVMuFoRotTUlYAlm7Fx37fYwmT1TO2Y/uRYX19FEwA0vTiLBYuGox8cPgCA9GY
	EC9c2MP0NWgP2WufTWlbEGaa4tk8RGsTAO97h1wKLF3LB0RhmmRw/2dFKoRg2/Zcotm1jRroob6
	sN0hfHCBRrO/lkxRyFCdtFbiu8bJiUHfr6BhSDfo0l1o71FcKUA/9T2d2oRu4VbN0ARfZFCwbLd
	xFajWA9N7923JSXuNU5IvzSvS1TxDzHLGm7m6AbpM2yXjV1YOeeOqh5/W67ed+XYP1UrwWHCL8I
	r5/lxfZn5b5ssuPgqy6EG4yh4LlYvcVZ2sjF6QUqeQTtS17lt8AHzQvfiPh8i+PuEXLymNTDB5B
	cDCUBJ29fkR2RzvIEnjsUDlYUio5GYkJyA1eD/8dSqPYzUAsqW
X-Received: by 2002:a05:6402:51d2:b0:6bc:c225:746a with SMTP id
 4fb4d7f45d1cf-6bce096ab47mr3070a12.17.1796421849535; Fri, 04 Dec 2026
 14:04:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
In-Reply-To: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 14:03:58 -0800
X-Gm-Features: Aa3M54qf5ljnmOdk5j0IRsxwTW5yzB-Pg5xnSgjdBtSLAD-5PZX2wlI-0l-mS30
Message-ID: <CAHS8izOsFoXbjZyQ1ypMwOL7Z5fJO8-WLzCdKYG2nq-eYdudxA@mail.gmail.com>
Subject: Re: [PATCH io_uring v2 1/1] io_uring/zcrx: don't sync dma-bufs
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, axboe@kernel.dk, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 12:38:24 +0000, Pavel Begunkov wrote:
> dma-bufs follow different synchronisation rules comparing to normal
> memory, the user accessing it must use proper API like
> DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
> dma_sync_*() family of helpers.
>
> Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
> ---
>  io_uring/zcrx.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
> index 21e042b3ccb9..ed5e81434bd9 100644
> --- a/io_uring/zcrx.c
> +++ b/io_uring/zcrx.c
> @@ -354,7 +354,7 @@ static void zcrx_sync_for_device(struct page_pool *pp, struct io_zcrx_ifq *zcrx,
>       unsigned i, niov_size;
>       dma_addr_t dma_addr;
>
> -     if (!dma_dev_need_sync(dev))
> +     if (!zcrx->kern_readable || !dma_dev_need_sync(dev))
>               return;

Nit: checking `!pp->dma_sync` here instead of `!zcrx->kern_readable`
would tie this directly to the page_pool flag set in io_pp_zc_init()
(and pp->dma_sync is already in the same cacheline as pp->p.dev). Either
way works today since io_zcrx_append_area() enforces all areas on an ifq
match kern_readable, so fine as-is too.

>       niov_size = 1U << zcrx->niov_shift;
>
> @@ -1425,6 +1425,10 @@ static int io_pp_zc_init(struct page_pool *pp)
>       if (pp->p.dma_dir != DMA_FROM_DEVICE)
>               return -EOPNOTSUPP;
>
> +     if (!ifq->kern_readable) {
> +             pp->dma_sync_for_cpu = false;
> +             pp->dma_sync = false;
> +     }

Matches mp_dmabuf_devmem_init() and looks good to me.

Reviewed-by: Mina Almasry <almasrymina@google.com>
