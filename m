Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906252;
	b=zJIkOkoB7FkJnGjncm8Vv5YgpxVCQVCbWxijcv+e91W/N3p6S3Zw1//68A2bmiAV6DQB
	 eHzs0lmxYJ/gCrDjO/4TxcvYXcYDa4A0M6hTlt2UBnwf8mJ4TrBtlB9fu/Lveq9bZKNNh
	 JouStXL7um2r8Y9dUPkWtzEtVGPnkbixFltFrxV2Q/VjL4V9v03zaCYQXkQOGUvDetxJW
	 eh4SnOfsaE19b4cfAxTS1nUHEO6vouA1+TNKipczdviDhSc9Ji9O+0o0VichAH1hHMYbg
	 89u+Gv41Ci3B9ZXF5D8040uyKlh0L8b907brl3eIs7dFbIY0di5xs34l0f4bxDE+d3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906252;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H7+tmRsly+t9/3rDbBBWBERILMIVmVJONN2PKyaXqCI=;
	b=jX0Xkn7G5VQmCrUjVdo3GSypvlZFWyzUgfcSBnA8KNy23T7iCFrzHi7vyDqoeNtl1+i9
	 I6IYQcxOL+QV7rM3tGGCoRnLVit+cM6S8YVKoOHy2t/19Fmz/FebsB7GGcFcxFxmcV+4j
	 bsmPPManMiMooFNddgUSqER+ZqAfxbUzxU5XGWaobwjOZIcR6HTM/SaAaq6arl0J0Krft
	 df6GJv3uJauZ1uXCDLku1rrEwXjVr4ObiQlJ7FC+r1dGa+y5MzrtIiZXBE4cItNaywu/Q
	 bn2FDMsh8HxI75Kw8jJioDx2t99Fyys3JR8v9CAfIbYW52rCHPEVEUt57rePd/49lMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnlBsRA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E49606A31A;
	Thu, 10 Dec 2026 12:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnlBsRA6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2C951F0092B;
	Thu, 10 Dec 2026 12:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906252;
	bh=H7+tmRsly+t9/3rDbBBWBERILMIVmVJONN2PKyaXqCI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VnlBsRA6d1wu8dd6wMsb1RdluU/GfpUXPcaId1INZgxhpshIEINHRLY1j7tuatD3j
	 5LBbZos5PXKlqwbuM35pOrWlwEInYWWd1S+CExFgWVYPq5gbuyYWnq50b4KtGbvI4X
	 aC+5yq/Meju7wkMYvUHP2XVpN/8lykgK7T14w8a8OaclSLcK2fYaCsioPOstmmUudl
	 F+4hdmfm5BN15X/WZxOUVtvHOhHCVZEdYSyZClfiDbrnP0qYCkln7UHKNCXfkcn/9c
	 BNeeQqIQKogMwXRYX0uix+k6WNibsPqZIXzf8iMM2E9FkulpWBzr9HVP3VM+h7tYBT
	 0nIyLMcYxfeRA==
Subject: Re: [PATCH] net: qrtr: tun: honor IOCB_NOWAIT on read
From: netdev-bot+sashiko@kernel.org
To: axboe@kernel.dk
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 12:37:31 +0000
Message-ID: <179690625141.3148.968764633799709319@kernel.org>
In-Reply-To: <20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk>
References: <20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In net/qrtr/tun.c, qrtr_tun_open() now sets FMODE_NOWAIT on
  the whole qrtr-tun file (line 46).

--

net: qrtr: tun: honor IOCB_NOWAIT on read

The patch makes qrtr_tun_read_iter() return -EAGAIN when IOCB_NOWAIT is
set, the same way it already does for O_NONBLOCK. It also sets
FMODE_NOWAIT on the qrtr-tun file in qrtr_tun_open(), so that io_uring can
try reads inline.

> diff --git a/net/qrtr/tun.c b/net/qrtr/tun.c
> index 9726db31fc7ef..b4e3b1f824bd2 100644
> --- a/net/qrtr/tun.c
> +++ b/net/qrtr/tun.c
> @@ -43,6 +43,7 @@ static int qrtr_tun_open(struct inode *inode, struct file *filp)
>  	tun->ep.xmit = qrtr_tun_send;
>  
>  	filp->private_data = tun;
> +	filp->f_mode |= FMODE_NOWAIT;

[Severity: Medium]

FMODE_NOWAIT applies to the whole file, so it covers writes as well as
reads. Only the read path was changed to honour IOCB_NOWAIT. Can writes
now block while IOCB_NOWAIT is set?

qrtr_tun_write_iter() does not check IOCB_NOWAIT and always does a
GFP_KERNEL allocation:

net/qrtr/tun.c:qrtr_tun_write_iter() {
    ...
	if (len > KMALLOC_MAX_SIZE)
		return -ENOMEM;

	kbuf = kzalloc(len, GFP_KERNEL);
	if (!kbuf)
		return -ENOMEM;
    ...
}

len is only capped at KMALLOC_MAX_SIZE, so this can be a high-order
allocation that sleeps in direct reclaim or compaction.

Before this patch, io_file_supports_nowait(req, EPOLLOUT) in io_write()
fell back to vfs_poll() for this file. qrtr_tun_poll() never reports
EPOLLOUT, so every io_uring write went to io-wq. pwritev2() with
RWF_NOWAIT was also rejected with -EOPNOTSUPP in kiocb_set_rw_flags():

	if (flags & RWF_NOWAIT) {
		if (!(ki->ki_filp->f_mode & FMODE_NOWAIT))
			return -EOPNOTSUPP;
	}

With FMODE_NOWAIT set, the write path now looks like this:

io_write()
  io_file_supports_nowait()   <- true via REQ_F_SUPPORT_NOWAIT
  kiocb->ki_flags |= IOCB_NOWAIT
  qrtr_tun_write_iter()
    kzalloc(len, GFP_KERNEL)  <- can sleep

That runs inline in the submitting task or the SQPOLL thread. RWF_NOWAIT
writes are also accepted now, even though they can still block.

Documentation/filesystems/iomap/design.rst says NOWAIT paths "need to
avoid blocking memory allocations". drivers/net/tun.c and
drivers/thunderbolt/stream.c both check IOCB_NOWAIT in their write_iter
handlers.

The commit message only covers reads ("honor IOCB_NOWAIT on read", "so
io_uring can attempt reads inline"). It does not mention the change on
the write side.

Should qrtr_tun_write_iter() also honour IOCB_NOWAIT? It could use
GFP_NOWAIT, or return -EAGAIN when the allocation would block. If blocking
writes are acceptable here, could the commit message say so?

>  
>  	ret = qrtr_endpoint_register(&tun->ep, QRTR_EP_NID_AUTO);
>  	if (ret)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-nowait-qrtr-v1-1-47f9704c33a2%40kernel.dk
