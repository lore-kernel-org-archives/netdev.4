Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890664;
	b=YhUPJ9E8k6Mht0LWYremEzUkmLCq7neeRbAoWqani6y7bDN1Ar+VBs/QC4ehN8Up40IS
	 09CEKMjF/vGeecHw8MX8WEoGRT+N3+kB7PmKAAG5g58FfnPyMzUCuNM3hbR0H6i/9O0bJ
	 IFrsdVIy4fwgHmdjwPSVQuMchaSHwEGCTQ3yy8Tb5DNIJL5taNv86/BeMiKhM8176ABtg
	 mGQa415O/Rj/r125L43LL/X+YwHNd6W/VKHzJXUjqRnZkjK+ykyiYm3s4AAypQ4ftA2We
	 nn6T3ZE4kwVk/OmlI+iAvSed8HGHVl3/zqiwSQuWCHaMN9K3DQW7Gw34fHqx6PGjZ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RmuIDIKHJeeMK4pAaViNOAVlyuJidx/+JtHPouvohbo=;
	b=ucdaurXX4PerJAqtXvwFIVvn8+WBa0R2PWFwYMZudiJYOdosw1rWXSopVSCsTVgPGQnL
	 aM8Z1+Bn+G1ztHBSaznjQHgCDKDQpbqLRA690dLX7ub3hEantGCsn6XrHXSIiRLJxAW2+
	 YCXlkavXNg90GMkUHkTOkXaEsA5Qs8D2E/s1vfPjIi8JyDerwRv9b3zqnKMuyQs9G/6Rr
	 Xgt038xp1obSo7wXrs1xx1Rac3Olq+CNYfTc1pYbBtjeczvXKN/vBrPguxBGt1KK5iYof
	 UYZQAgEco8fRalgObWhQm00nVng95pZDSf2jd2UpN/4ZjMG6/Sza/Z2HH1daS7srqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp0URLjp;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A213A606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A213A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp0URLjp
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso1412745e9.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890662; x=1798495462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RmuIDIKHJeeMK4pAaViNOAVlyuJidx/+JtHPouvohbo=;
        b=Kp0URLjpth8bso0mepDHmXlXQ3IbkyXuVsdjStfm9e3cQJnKGTMnVrfxZi/WIbvKi7
         jPSkEmESFDH193gyzw1h9blqDxKqvdqpyw7daT2mAg1QAbh7cMR8pvpqCRalg6UAslmn
         LwMb9wnhxKwqxf8oycvbibGC3lthaicQ9N/F9WwVf0ApccuarCrCD0FPcagBD8LK8zBl
         EQ14Ih8g2WI/EL6IouFmNI0jKHDyGizJkujM+HEhxtnZrz174EmKxNi2GPw9KZCtNEMw
         zzd90iVhcExt+TFINMVPq9cjvsZMHNoppFAjWtrqyl3JYZL0CA0fZaEWGjtmfcR2EwuX
         qclg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890662; x=1798495462;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RmuIDIKHJeeMK4pAaViNOAVlyuJidx/+JtHPouvohbo=;
        b=RV2Qf1dHsdjODEWLOJmmbWdXoj8V0Bj/nw2wzcprs3jiowlZYQ+rjJ197bnOkBuodt
         2MObIAFSm5aYy4SDjL4e+Mz8P8VvJz0D4LDIGTzFCXiUHQBvZLZKb4DvQjyMIWQH8Kdk
         JJGx+Iw2qLViCxYGKB1UK1jqVtg7vY7GELVevJOZiBSjZf2byT1UIqbeu3+fNAeV+xGG
         X0rSToXNdHtbFw3laDy53hBzunjQcBpfblqnqd0JROGQAvuYc7O1ywCTsjBVuwGFYGnc
         cSvySFtl4Ny18zKPuTgtUFYtUSo/Uaoh4MuZEUiAFnr4OvNscMJEgJXFJHt2NHaKtt0b
         XvDQ==
X-Forwarded-Encrypted: i=1; AL+hErHgvSaKCCQT6DAfzh2LYUvdxmUZwpqJmxAft3vt6v5ypH/RdRwoTh/6SkJprGq2uMHfSKbaiuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNIPPkdSkMdOQbPeXnzZqLDbsnl6DZagmNtTkNhx8Z0+SLuAfm
	qRgAnVkJR87PRr+v6sLRm45jY9lyZ6ab5+XzqPLZDvpNjS25djzDsNxO
X-Gm-Gg: AZFdTZcxzKuNL0dpU669Crv+nuPuUAI0aUxHvfLRl1CG43X7/1g+wONi1w1CTH/+1xr
	ne3ZQ+VH7fpos6j/r4IZFjBpbmDcTcf+C9+jIJmJSa2AcB0aQYoTr1DfHKjSzPJom8MR3yF4LNW
	P+xw0La74dWOxEJHE33+zIFIYbiEXWgEWxnEvjNLYZneYjKdFLVXj4LPAyVt1QCO976Cix05iGL
	Ex8BSJ3ZUmwiq32xfZ1NHXQIU7WBO3IfqYscvry3CaL9rCbjknZvs4oNgBLXMS9c6oOG9hacWXQ
	8H66EmN12JJNAetA6GAE1ZIr3USgHHiHlpXGlaucV05Y9dub2WtIcnayNWq3pwGFltv62myhxgw
	sMnYVddbuDT1GIyB8f9/YC3q0hprr7iiQKpywFMHhvVCKOragVfIbKjAkb8QXPjP0NiKq2JRhWv
	1o7UUOJ6BN7QGTb64qOyyzvm5OOhs0Fr3cmYIrNr3Oai1X8P5oWinZpg6MzbomzZ4ZgAdszu2Cz
	ULhS4wvgyC6356qme659r3oMXoe3dsWsvv8Fmz6+BVeWe4uuQRFa9zdp5f6ZfrqDqQUYEXnX5UJ
	UwiL2+uIT9TGjzUMPBWa0WFuZkqyszAbqlp73QKPQsbIFApaAPoIPvG+/5rviDTF/fczd/I9tBv
	03k0vyyxvuelVm3lUW70iodo1u1eEjm3ixItbBFAB6r7gOczO7GChMg0SCWyG6xscDf89v/0fb6
	mH4KOOJjyUhaf3h2hgXn05XAh9
X-Received: by 2002:a05:600c:3ba1:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdcf8c956cmr2272675e9.14.1797890661826;
        Mon, 21 Dec 2026 14:04:21 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm251536695e9.12.2026.12.21.14.04.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:04:21 -0800 (PST)
Message-ID: <8d905487-3c5b-48f6-af7c-f29695f35011@gmail.com>
Date: Mon, 21 Dec 2026 22:04:18 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] io_uring/zcrx: fix mmap offset collision for large
 ifq ids
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218181023.118-1-ndokutovich@gmail.com>
 <20261220172759.35316-1-ndokutovich@gmail.com>
 <20261220172759.35316-2-ndokutovich@gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261220172759.35316-2-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 17:27, Nikolai Dokutovich wrote:
> io_mmap_get_region() identifies the region type with IORING_OFF_MMAP_MASK
> (0xf8000000).  zcrx ifq ids are encoded from bit 16, and ids whose bits
> 11..15 are non-zero ((id & 0xf800) != 0) overlap that type mask, so
> mmap() of the returned rd.mmap_offset fails with -EINVAL or decodes as
> another region type (for example id 0x5000 yields offset 0x80000000,
> classified as IORING_OFF_PBUF_RING).
> 
> Only kernel-allocated refill regions need a usable mmap offset;
> IORING_MEM_REGION_TYPE_USER regions are pinned user memory and are
> rejected by io_region_validate_mmap() anyway.  Limit the xa_alloc() range
> to IORING_ZCRX_MMAP_MAX_ID, the largest id whose encoded offset fits
> below IORING_OFF_MMAP_MASK, for kernel-allocated regions and for imported
> kernel-backed regions (io_region_is_user_provided()), and keep the full
> 31-bit range for user-backed regions.
> 
> Reproduced on x86-64 with ZCRX_REG_NODEV: registering 2050 ifqs succeeds;
> ids 0, 1, 2046 and 2047 mmap their refill regions, while id 2048 returns
> 0x38000000 and id 2049 returns 0x38010000, both failing mmap with
> -EINVAL.  With this fix kernel-allocated ids stop at 2047, so the
> allocator fails cleanly instead of handing out an unmappable id.
> 
> Fixes: 76f1cc98b23c ("io_uring/zcrx: add support for multiple ifqs")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>   io_uring/memmap.c |  5 +++++
>   io_uring/memmap.h |  4 ++++
>   io_uring/zcrx.c   | 15 +++++++++++++--
>   3 files changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/io_uring/memmap.c b/io_uring/memmap.c
> index 8d88fc7221af..bee95ae8d401 100644
> --- a/io_uring/memmap.c
> +++ b/io_uring/memmap.c
> @@ -299,6 +299,11 @@ static void *io_region_validate_mmap(struct io_ring_ctx *ctx,
>   	return io_region_get_ptr(mr);
>   }
>   
> +bool io_region_is_user_provided(const struct io_mapped_region *mr)
> +{
> +	return mr->flags & IO_REGION_F_USER_PROVIDED;
> +}
> +
>   static void *io_uring_validate_mmap_request(struct file *file, loff_t pgoff)
>   {
>   	struct io_ring_ctx *ctx = file->private_data;
> diff --git a/io_uring/memmap.h b/io_uring/memmap.h
> index 0714bb5a9616..6c90cabb1a3a 100644
> --- a/io_uring/memmap.h
> +++ b/io_uring/memmap.h
> @@ -6,6 +6,9 @@
>   #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
>   
>   #define IORING_OFF_ZCRX_SHIFT		16
> +/* The id sits between IORING_OFF_ZCRX_SHIFT and IORING_OFF_MMAP_MASK. */
> +#define IORING_ZCRX_MMAP_MAX_ID		\
> +	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
>   
>   struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
>   
> @@ -18,6 +21,7 @@ unsigned long io_uring_get_unmapped_area(struct file *file, unsigned long addr,
>   int io_uring_mmap(struct file *file, struct vm_area_struct *vma);
>   
>   void io_free_region(struct user_struct *user, struct io_mapped_region *mr);
> +bool io_region_is_user_provided(const struct io_mapped_region *mr);
>   int io_create_region(struct user_struct *user, struct io_mapped_region *mr,
>   		     struct io_uring_region_desc *reg,
>   		     unsigned long mmap_offset);
> diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
> index ed5e81434bd9..218814bc4c6f 100644
> --- a/io_uring/zcrx.c
> +++ b/io_uring/zcrx.c
> @@ -863,7 +863,12 @@ static int import_zcrx(struct io_ring_ctx *ctx,
>   	refcount_inc(&ifq->user_refs);
>   
>   	scoped_guard(mutex, &ctx->mmap_lock) {
> -		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
> +		struct xa_limit limit = xa_limit_31b;
> +
> +		if (!io_region_is_user_provided(&ifq->rq_region))
> +			limit.max = IORING_ZCRX_MMAP_MAX_ID;

I'd just unconditionally limit them, otherwise looks good to me. We can also
freely move the value of IORING_MAP_OFF_ZCRX_REGION around in the space if that
helps, but would need to take a look if there is a better spot.

-- 
Pavel Begunkov

