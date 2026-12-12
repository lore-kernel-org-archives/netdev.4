Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039111;
	b=zOntcEhgt+Vfhql+d62AYf+VUN2w5Zn+k4WZXq8nwlG09/OcbON1I9Y9RxpCukWbw9tm
	 kEYUSmfnDBJxTfsMH3xxhR3Wrv/mrWF2UjfU0Cv0E83cssvlobYc8cDYsi4MeiFCGZ1Iz
	 EOJKRukqDehYyX+XRsM381RizTCQNRaVxGLhWINBSgZnhTV4ktPsZt5095B8uyzps7WLY
	 00pndCPMw2x+JKduIfF/OanhXhA4D5fcjhq0RuDsO/9RXCfhNuLMKOr/TKJceECzYDcNZ
	 u23NvrmWOpylXr2TGu8xSCkm5AK2Xf31fjnH3deOO4CDPDVehO6z/c9/VxijLr2sF8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039111;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4FajXdb67QedUXEWzjYppZqyo3ne0Z7cJTW2FI4FpFo=;
	b=UIXuhvAD0G20TGVc9ov3DZ1kWfyzOnaMq6ukLoe/nZp6hG6XjEL0RUVCcpfwMlIx4DyB
	 dXTTK955Vdb1HmoFJpoX447j48saEY45dUECj/LhxF6C+NvrMlSvHFKpw/PO6wzIWVFCA
	 SKm3eQYrS1MJZ54tZN9e+6WpdJqts1BrboqeDDEIPG1rDy+lxnkhWEZFVVqPWjxDikKao
	 5WBinbu9AvX55F3a6dvxGmAgB1BYhcdVf/Ft/7UN5dc9oy4FHOz1YiH6UIQNGPMSCmQOd
	 5YTknQth6VsHXCUDWv3f6HyEw5r+2Fkj3KcwRObF830Wg7mj7aqs2zqYI80WmY/kH8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyoJj9+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9938606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyoJj9+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06C7A1F00936;
	Sat, 12 Dec 2026 01:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039111;
	bh=4FajXdb67QedUXEWzjYppZqyo3ne0Z7cJTW2FI4FpFo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OyoJj9+UamTMR1mO7Sp8g6c4uNOMemSYZUC3khr4QcG2t2kHW2Bbqg3nQeVavYoZW
	 1iTauawJFikC/bCA9V+CllBSHF2ROhVQLspLomMC8YmEcVIrnaw1/FlL0cwsVLw0Vu
	 vAXt2Y8NBCPQ79Qvg/mqhe4cC0dOwViXEya3O5Y93Pf+0yk5ja3dSg2ZtkRBIFpIpN
	 U4jECbRAvleUXrSpJU9AKv4ZtMG/CDppqGwa6jxRw6tsanq4szHvJLgC1vM3tR5EJ+
	 H/WLUP6qeS+gllIawM8lSF8M+dFZv+vamwGxQz29nyPzNYm+yJm1VyQgjzsY9f7ZcC
	 QdXG17Gip/3kA==
Subject:
 Re: [PATCH net-next v2] selftests: net: make iou-zcrx area size configurable
From: netdev-bot+sashiko@kernel.org
To: juanlu@fastmail.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 asml.silence@gmail.com
Date: Sat, 12 Dec 2026 01:31:50 +0000
Message-ID: <179703911051.3148.13575348854573676148@kernel.org>
In-Reply-To: <20261208-iou-zcrx-area-v2-v2-1-09bc714cdd00@fastmail.com>
References: <20261208-iou-zcrx-area-v2-v2-1-09bc714cdd00@fastmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new -a option makes zcrx registration fail with -EINVAL
  for many area page counts that are not powers of two.
- [Low] The commit message leaves out several behaviour changes.

--

selftests: net: make iou-zcrx area size configurable

This adds an -a option to the iou-zcrx selftest that sets the zcrx area
size in pages. The default stays at 8192. The patch also sizes the CQ from
the area page count, sets IORING_SETUP_CLAMP, checks the ring init result,
and makes unknown options fatal.

> diff --git a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
> index 91b025a8771e1..06a9bf8581ad6 100644
> --- a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
> +++ b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c

[ ... ]

> @@ -336,9 +339,12 @@ static void *server_worker(void *arg)
>  	params.flags |= IORING_SETUP_SUBMIT_ALL;
>  	params.flags |= IORING_SETUP_CQE32;
>  	params.flags |= IORING_SETUP_CQSIZE;
> -	params.cq_entries = AREA_SIZE / page_size;
> +	params.flags |= IORING_SETUP_CLAMP;
> +	params.cq_entries = cfg_area_pages < 512 ? 512 : cfg_area_pages;
>  
> -	io_uring_queue_init_params(512, &ctx->ring, &params);
> +	ret = io_uring_queue_init_params(512, &ctx->ring, &params);
> +	if (ret)
> +		error(1, -ret, "io_uring_queue_init_params()");
>  	setup_zcrx(ctx);

[Severity: Low]
This isn't a bug, but the commit message describes only the new -a
option:

  "Add an -a option for selecting the area size in pages while keeping
  8192 pages as the default."

Could it also mention the other behaviour changes in this hunk?

Every server run now sets IORING_SETUP_CLAMP. With that flag, the kernel
caps the CQ at IORING_MAX_CQ_ENTRIES. It also caps rq_entries in
io_register_zcrx_ifq() instead of returning -EINVAL:

io_uring/zcrx.c:io_register_zcrx_ifq() {
    ...
	if (reg.rq_entries > IO_RQ_MAX_ENTRIES) {
		if (!(ctx->flags & IORING_SETUP_CLAMP))
			return -EINVAL;
		reg.rq_entries = IO_RQ_MAX_ENTRIES;
	}
    ...
}

The "-a 131072 -d" example in the notes below the cut registers only
because of CLAMP. That run tests a 32768 entry refill ring and a clamped
CQ, not rings that grow with the area.

The patch makes three more changes:

  - the CQ size now follows the area page count, with a floor of 512
  - io_uring_queue_init_params() failures are now fatal
  - the new default: case in parse_opts() makes unknown options and
    missing arguments fatal

These changes are described only in the v2 notes below the cut. Those
notes are dropped when the patch is applied.

[ ... ]

> @@ -632,12 +639,28 @@ static void parse_opts(int argc, char **argv)
>  		case 'x':
>  			cfg_rx_buf_len = page_size * strtoul(optarg, NULL, 0);
>  			break;
> +		case 'a': {
> +			unsigned long long area_pages;
> +			char *end;
> +
> +			errno = 0;
> +			area_pages = strtoull(optarg, &end, 0);
> +			if (!isdigit((unsigned char)optarg[0]) || errno ||
> +			    end == optarg || *end || !area_pages ||
> +			    area_pages > UINT_MAX ||
> +			    area_pages > SIZE_MAX / page_size)
> +				error(1, 0, "invalid area page count: %s", optarg);
> +			cfg_area_pages = area_pages;
> +			break;
> +		}

[Severity: Medium]
Will registration fail with -EINVAL for many -a values that are not
powers of two?

setup_zcrx() sets rq_entries to AREA_SIZE / page_size, which is now
cfg_area_pages. It then sizes the refill ring region from that unrounded
count:

tools/testing/selftests/drivers/net/hw/iou-zcrx.c:get_refill_ring_size() {
	size = rq_entries * sizeof(struct io_uring_zcrx_rqe);
	/* add space for the header (head/tail/etc.) */
	size += page_size;
	return ALIGN_UP(size, page_size);
}

The kernel rounds rq_entries up to a power of two before it checks the
region size:

io_uring/zcrx.c:io_register_zcrx_ifq() {
    ...
	reg.rq_entries = roundup_pow_of_two(reg.rq_entries);
    ...
}

io_uring/zcrx.c:io_allocate_rbuf_ring() {
    ...
	off = reg->offsets.rqes;
	size = off + sizeof(struct io_uring_zcrx_rqe) * reg->rq_entries;
	if (size > rd->size)
		return -EINVAL;
    ...
}

With 4 KiB pages and 64-byte cachelines, offsets.rqes is 128. Some
examples:

  -a 600:  region is 16384 bytes, kernel needs 128 + 1024 * 16 = 16512
  -a 3000: region is 53248 bytes, kernel needs 128 + 4096 * 16 = 65664

-a 5000 and -a 8193 fail the same way. Values above 32768 work only
because the clamp leaves the user region large enough.

Without -x the test exits with "io_uring_register_ifq(): -22". With -x,
the -EINVAL takes this branch in setup_zcrx() and the test is reported
as a skip:

	if (cfg_rx_buf_len && (ret == -EINVAL || ret == -EOPNOTSUPP ||
			       ret == -ERANGE)) {
		printf("Large chunks are not supported %i\n", ret);
		exit(SKIP_CODE);

The old fixed 8192 was a power of two, so this case could not happen
before.

Should get_refill_ring_size() size the region for the rounded entry
count? The other option is for parse_opts() to accept only powers of two.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-iou-zcrx-area-v2-v2-1-09bc714cdd00%40fastmail.com
