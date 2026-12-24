Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122537;
	b=Ii7K05Q4i1J3NTLkxqhJPQ+rvHAg4NFp2xe/QKoiuqAt9ejHHURxkZfU9DDMNbmrv1cG
	 o8HAnKTz6hshZlCQDe4hqMemJ2cS57nWDWokv0Tu6tuxoJl7Y4Xku/J0z2pIBwAnQemaW
	 kzPx2E2KG38IZtP4duSQ/y8e2Wo8SGSYMq8qq6gJOn3TxWHfhGhEEyGAVtwX/qH9M3FDO
	 9judacT0xWAP/XF321x4K1Z5qNG7KeDjyKLvoWWRHQwZn99caPsBq+vzQMMGBEu8jQDW7
	 OVKAIA7etZQVm3tRBs2fs5pzfGjH6XHvd7tBYp1HF1Uhns2OvkVfWNIimbSoVgIjHJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122537;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XyCV2bA0ghOJ/mDkf7tS7mq74kcCUhTXhQUeGCVOB5Y=;
	b=LM+ra1sawCPky5TlkNcMj/HRyiTNtmEEbxuweVGmOfhVnTEsOdGrmBL/2bRJMUEn7doP
	 pHNrvDWqQeqZlbdwfxyTpKXRCruCcBEbSr/Yn17t6qzxkCuBETccZnfa74SAkflS2zOhn
	 OCi3lKRpV5l+bgi09mCwga3e0e2Oz05MQV5sm95ulAigCbv0laXsTle2gs+v2JUKCIF5z
	 n5gr4jRtgyuYLwxSsNAN2WPzGmOKMJqkMAcjPEqBRe5TZRchF1jgEMVulIc+1YQIWeoAp
	 ALg0BZYdPtM3mjLUAaz7vmvZIzQH9peYngcyzhI/ZdgcGRLKqXyOAUK4PsRyMIXEjnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJocA5xn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B285606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 14:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJocA5xn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804BA1F000D9;
	Thu, 24 Dec 2026 14:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798122536;
	bh=XyCV2bA0ghOJ/mDkf7tS7mq74kcCUhTXhQUeGCVOB5Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eJocA5xnsX+3T0MRh+kT8BBM185kyYwdNq/IAdecfcR0ylI4KBG7CZT6tkTcY0SFh
	 BIdKeABFeywSKfqiLini/OEdH0F4oEIykZ0TKVvidi1HBn9Qv34N/AdhjXzW92oFtY
	 lEyI/Z4BkEKMVKb2lFhhaD6ZBnmFZhC1GviZseAG1Hi2LUOiEpEU2D+uVpGfbQiMOC
	 UjBfJGEuH4D1cmF7rfhEJJmD50rWJhs43NKuXPBPeuKbLz2IWUnYNXT7rOtWnB9AIi
	 x/AokbAqyi/Nx1OdczqsHy+pqyMbAHN5J6J1KKBcHXbPDKYhWE4uZClkhhsAInmKM6
	 xP+TXb4xUN91g==
Subject:
 Re: [PATCH net-next v3] selftests: net: make iou-zcrx area size configurable
From: netdev-bot+sashiko@kernel.org
To: juanlu@fastmail.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 asml.silence@gmail.com, almasrymina@google.com
Date: Thu, 24 Dec 2026 14:28:56 +0000
Message-ID: <179812253603.179043.4236180465625445175@kernel.org>
In-Reply-To: <20261221-iou-zcrx-area-v2-v3-1-ac5ae7991a85@fastmail.com>
References: <20261221-iou-zcrx-area-v2-v3-1-ac5ae7991a85@fastmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In server_worker()
  (tools/testing/selftests/drivers/net/hw/iou-zcrx.c), refill entries…
- [Low] The commit message understates the scope of the patch.
- [Low] selftests/net: parse_opts() allows -a area misaligned with -x
  rx_buf_len

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but: the rewritten
  usage() string lists -s/-c/-h/-p/-l/-i/-q/-t/-a/-d and still omits -o,…
- [Low] This problem wasn't introduced by this patch, but: in
  setup_zcrx(), the mmap() that allocates the refill ring region…

--

selftests: net: make iou-zcrx area size configurable

This commit adds a -a option to iou-zcrx that sets the zcrx area size in
pages, defaulting to 8192. The refill ring is rounded up to a power of
two and capped at 32768 entries. The CQ is now sized from the area page
count.

> Cap refill entries at 32768 and round up to a power of two before sizing
> the region, so non-power-of-two areas work without oversized rings.

[Severity: Low]
The commit message covers the new -a option and the refill entry cap. The
patch also makes a few other behavioural changes that it does not mention:

  server_worker() now sets IORING_SETUP_CLAMP and sizes cq_entries as
  max(512, cfg_area_pages) instead of AREA_SIZE / page_size. Without the
  clamp, io_uring_fill_params() would reject the -a 131072 example with
  -EINVAL, because cq_entries is larger than IORING_MAX_CQ_ENTRIES.

  The return value of io_uring_queue_init_params() is now checked, and a
  failure is fatal.

  parse_opts() gains a default: usage() arm, so unknown options now exit
  instead of being silently ignored.

  The usage string no longer lists the stale (-4|-6).

Could the commit message mention these as well?

> diff --git a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
> index 91b025a8771e1..2424ff6093e83 100644
> --- a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
> +++ b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c

[ ... ]

> @@ -187,6 +190,8 @@ static void setup_zcrx(struct thread_ctx *ctx)
>  			error(1, 0, "mmap(): zero copy area");
>  	}
>  
> +	while (rq_entries < cfg_area_pages && rq_entries < RQ_MAX_ENTRIES)
> +		rq_entries <<= 1;
>  	ctx->ring_size = get_refill_ring_size(rq_entries);
>  	ctx->ring_ptr = mmap(NULL,
>  			     ctx->ring_size,

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch. The
ctx->ring_ptr mmap() result in setup_zcrx() is never checked for
MAP_FAILED, unlike the two area mmap() calls above it.

If that mmap() fails, (void *)-1 is passed as region_reg.user_addr to
io_uring_register_ifq(). The registration then fails with -EOVERFLOW, and
the test exits with the generic io_uring_register_ifq() error rather than
a clear mmap() error.

[ ... ]

> @@ -336,9 +342,12 @@ static void *server_worker(void *arg)
>  	params.flags |= IORING_SETUP_SUBMIT_ALL;
>  	params.flags |= IORING_SETUP_CQE32;
>  	params.flags |= IORING_SETUP_CQSIZE;
> -	params.cq_entries = AREA_SIZE / page_size;
> +	params.flags |= IORING_SETUP_CLAMP;
> +	params.cq_entries = cfg_area_pages < 512 ? 512 : cfg_area_pages;

[Severity: Medium]
With -a larger than 32768 (the cover letter example uses -a 131072),
setup_zcrx() caps the refill ring at RQ_MAX_ENTRIES. The CQ here, however,
is sized from cfg_area_pages and clamped to IORING_MAX_CQ_ENTRIES, which
is 65536. Before this patch both rings had 8192 entries.

process_recvzc() writes refill entries without ever looking at khead:

    rqe = &ctx->rq_ring.rqes[(ctx->rq_ring.rq_tail & rq_mask)];
    rqe->off = (rcqe->off & ~IORING_ZCRX_AREA_MASK) | ctx->area_token;
    rqe->len = cqe->res;
    io_uring_smp_store_release(ctx->rq_ring.ktail, ++ctx->rq_ring.rq_tail);

server_loop() handles every available CQE in a single
io_uring_for_each_cqe() pass. The kernel does not drain the refill ring in
the middle of that pass.

The area can also hold up to four times more niovs than the refill ring
has slots. If more than 32768 recvzc CQEs are reaped in one batch, can
process_recvzc() overwrite refill slots the kernel has not consumed yet?

On the kernel side, __zcrx_rq_entries() returns:

    min(entries, rq->nr_entries)

After a wrap, io_zcrx_ring_refill() would read the overwritten slots and
then read the same slots again. That would lose buffers from the area and
could return duplicate entries. In the test this would show up as a
payload mismatch, or as a stall that hits the 5 second timeout.

Before this patch the missing khead check was latent, because the CQ and
the refill ring were the same size.

Would it make sense to cap cq_entries at the refill ring size, or to size
the refill ring to match the CQ?

>  
> -	io_uring_queue_init_params(512, &ctx->ring, &params);
> +	ret = io_uring_queue_init_params(512, &ctx->ring, &params);
> +	if (ret)
> +		error(1, -ret, "io_uring_queue_init_params()");
>  	setup_zcrx(ctx);

[ ... ]

> @@ -574,9 +583,10 @@ static void run_client(void)
>  
>  static void usage(const char *filepath)
>  {
> -	error(1, 0, "Usage: %s (-4|-6) (-s|-c) -h<server_ip> -p<port> "
> -		    "-l<payload_size> -i<ifname> -q<rxq_id> -t<num_threads>",
> -		    filepath);
> +	error(1, 0, "Usage: %s %s %s %s", filepath,
> +	      "(-s|-c) -h<server_ip> -p<port>",
> +	      "-l<payload_size> -i<ifname> -q<rxq_id>",
> +	      "-t<num_threads> [-a<pages>] [-d]");
>  }

[Severity: Low]
This isn't a bug introduced by this patch, but the rewritten usage string
still leaves out -o, -z and -x. The old string omitted them too, along
with -d.

All three are in the getopt string "sch:p:l:i:q:o:z:x:a:dt:". In-tree
callers use them: iou-zcrx.py passes -o 4, -z 16384 and -x, and
nk_qlease.py passes -x 2.

With the new default: arm in parse_opts(), this text is now printed for
every unknown option. Could these options be added while the string is
being rewritten?

[ ... ]

> @@ -632,12 +642,28 @@ static void parse_opts(int argc, char **argv)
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
>  		case 'd':
>  			cfg_dry_run = true;
>  			break;
>  		case 't':
>  			cfg_num_threads = strtoul(optarg, NULL, 0);
>  			break;
> +		default:
> +			usage(argv[0]);
>  		}
>  	}
>  
>
> ---
>

[Severity: Low]
Before this patch AREA_SIZE was fixed at 8192 pages. That is a
multiple of any power-of-two cfg_rx_buf_len the test would use with -x.
The new -a arm accepts any positive page count, and nothing checks it
against cfg_rx_buf_len.

If AREA_SIZE ends up smaller than cfg_rx_buf_len, or is not a multiple
of it (for example -a 3 -x 2), the MAP_HUGETLB mmap() in setup_zcrx()
still succeeds. The kernel rounds the mapping length up to 2 MiB, but
area_reg.len still carries the unaligned AREA_SIZE.

On the kernel side, __zcrx_create_area() then finds buf_size_shift
larger than io_area_max_shift() and returns -ERANGE. setup_zcrx()
treats -ERANGE with cfg_rx_buf_len set as "Large chunks are not
supported" and exits with SKIP_CODE. A bad -a / -x combination is
therefore reported as a skip rather than as an invalid argument, which
could hide a real misconfiguration.

The in-tree wrappers (iou-zcrx.py, nk_qlease.py) do not pass -a, so
this only affects manual runs.

Could parse_opts() reject this case? Since -a and -x can appear in
either order, the check would have to go after the getopt loop rather
than in the case 'a' arm. Something like requiring AREA_SIZE to be a
non-zero multiple of cfg_rx_buf_len when -x is given.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-iou-zcrx-area-v2-v3-1-ac5ae7991a85%40fastmail.com
