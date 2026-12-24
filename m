Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078462;
	b=QBprc90ObsFMRLFe6YIQCs8KDcSc59/P+YethCwdTDQW6rkHol5VPK/zJ5RsoOQQdjPk
	 ag0oJ7j7FJI3YXurFljf4n9GTVs508QuEr/sj1j5qi0Wez9EksySTCOD522UpmVqd4vT1
	 18WYkGDTVirlqFpeDzPoeZc61Qqd1YHke9R8xOm2GuQqEj1BDvfAfbasEMOAgkSvi8e/9
	 HQLpPp8K8tIv9Ck3Fg/QJVEbLpUHy99febcKvnwnY7v4yq6S57Lare1u1CF/t3N1lWIzC
	 3uOWj/ohfkiOR+HamWo5DezBy1VAPYrBoHwgGNF1dveQuLJpv7kOTnsqY5+3J09T/Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078462;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=stU4A+cSDLwiLXu65DgfHGfJIDlpzeczdgTmZsdIcu0=;
	b=JMiu+Ozwn05N8EUI1yD3yLDwsA0higMW3PdngRHf2chMJdKxgfZNXfJC0VPdoB0Cj7aP
	 OgAf62NEe1psRG5W1DKEmZqZxfnEt5VAG1uNv6tnbWAvOSK6/9ZRg8iFHp2MoHp/8Mj8m
	 Fp6FYRRwDgF8NFr/AxriSofsFHAq7E/ZqKflSlPhFNR+Jk6uR1wYvxgERw+M+Tb0hYKPw
	 Y43+yjZiKRgdOpWVm5KTn3/2AOhFny5m5drCJyaSPBeuuJxwVqgM9yeT8qTx65zhRu3L/
	 80Pr/24UewfYYvvvAUEtOKNPuhb1EzzfTOC83rluCQLNtcEiVNOOnLAdEJ7xDb+8sdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiRV3pMX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4EED606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiRV3pMX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259C21F000D9;
	Thu, 24 Dec 2026 02:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798078461;
	bh=stU4A+cSDLwiLXu65DgfHGfJIDlpzeczdgTmZsdIcu0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AiRV3pMXJCIshdKW+Wi187DuWTtqjRKYyH4SyjqdjBtplQuVGUnKU2oV+hXDw0rLG
	 BU1uaucQbS85WmayQN/bEOH3NU94D+5s7iNIOVjQfxH5Cw9hzXVtrd2AzdBCq8owQ9
	 CcXLR076iopTPUcf5LcOvtdLW1gVpil5LAe73hNG0JgGzMEh/xyC9SKv/SIcjQaopr
	 Z+8ukPzQBkASZbdeIkViLSgs8u1PhDyq00e+EhXovf4+J1fuQ/LZZpYzS9Hv866ZPq
	 CVKpw/MkzKO+pMOPQqcqOJy7R98wfcCB49mu/wEcIs/FhjmQqhIuW3ZBN8GNpcsTD9
	 2HJHkUND0Ufbg==
Subject: Re: [PATCH] net/tls: replace smp_mb__after_atomic() with smp_rmb() in
 tls_is_tx_sync_sched()
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: sd@queasysnail.net, kuba@kernel.org, john.fastabend@gmail.com,
 netdev@vger.kernel.org
Date: Thu, 24 Dec 2026 02:14:20 +0000
Message-ID: <179807846067.179043.16097238123120749195@kernel.org>
In-Reply-To: <179782992659.3852368.9851485838714608241@otcaix.iscas.ac.cn>
References: <179782992659.3852368.9851485838714608241@otcaix.iscas.ac.cn>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message gives no technical justification for the
  barrier change.
- [Low] The subject line names a function, tls_is_tx_sync_sched(), that
  does not exist.
- [Low] In tls_offload_tx_resync_pending() (include/net/tls.h:498-499),
  the patch replaces smp_mb__after_atomic() with a bare smp_rmb().
- [Low] The patch presents itself as fixing a memory-ordering defect but
  has no Fixes: tag and says nothing about stable.

--

net/tls: replace smp_mb__after_atomic() with smp_rmb() in tls_is_tx_sync_sched()

This patch replaces the smp_mb__after_atomic() that follows
test_bit(TLS_TX_SYNC_SCHED) in tls_offload_tx_resync_pending() with
smp_rmb(). The only reason the commit message gives is an LKMM
misbinding.

> net/tls: replace smp_mb__after_atomic() with smp_rmb() in tls_is_tx_sync_sched()

[Severity: Low]
This isn't a bug, but tls_is_tx_sync_sched() doesn't seem to exist anywhere
in the tree. The patch changes tls_offload_tx_resync_pending(), and the body
names that function correctly.

Should the subject say tls_offload_tx_resync_pending() instead?

> Verification:
> Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

[Severity: Medium]
Could the commit message explain what this barrier orders and what it pairs
with? Apart from the quoted pre-patch code, the only reason given is
"LKMM combinator misbinding". The message also says the patch was not build
tested.

The writer seems to be tls_device_resync_tx(). It updates the driver's
next_seq through ->tls_dev_resync() (nfp_net_tls_resync() and
fun_ktls_resync()) and then publishes the result:

net/tls/tls_device.c:tls_device_resync_tx() {
    ...
	clear_bit_unlock(TLS_TX_SYNC_SCHED, &tls_ctx->flags);
}

The readers are the xmit paths nfp_net_tls_tx() and fun_tls_tx(). Both
load next_seq after calling tls_offload_tx_resync_pending().

It would also help to say why the old barrier is wrong:
smp_mb__after_atomic() is only defined to order after a non-value-returning
atomic RMW, and test_bit() is a plain load.

Does this change behaviour on any real hardware? On x86, s390, sparc64 and
xtensa, nothing changes: either the hardware is TSO or smp_rmb() is also
just barrier(). On MIPS with CONFIG_WEAK_ORDERING but without
CONFIG_WEAK_REORDERING_BEYOND_LLSC (for example CPU_CAVIUM_OCTEON, CPU_SB1,
CPU_BMIPS), __smp_mb__after_atomic() is smp_llsc_mb(), which is empty,
while __smp_rmb() is rmb().

Without this information, how can a maintainer tell whether this is an
LKMM cleanup for net-next or a real reordering fix for net and stable?

> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
If this is meant as a memory-ordering fix, should it have a Fixes: tag? The
test_bit() plus smp_mb__after_atomic() pattern in
tls_offload_tx_resync_pending() came in with:

Fixes: 50180074099f ("net/tls: add kernel-driven resync mechanism for TX")

On the MIPS configurations mentioned above, the old code had no hardware
load->load ordering:

arch/mips/include/asm/barrier.h:
#define __smp_mb__after_atomic()	smp_llsc_mb()

On those systems, nfp_net_tls_tx() or fun_tls_tx() could see
TLS_TX_SYNC_SCHED cleared and still read the stale next_seq from before
->tls_dev_resync() updated it. The likely result is a spurious software
fallback or another resync request, and possibly wrong seq tracking. This
patch closes that window.

xtensa is not affected, because __rmb() is barrier() there. x86, s390 and
sparc64 are TSO.

If this is a real fix, could the message add the Fixes: tag and describe
the impact? If it is only an LKMM-conformance cleanup, could the message
say that?

> diff --git a/include/net/tls.h b/include/net/tls.h
> index 660d86c9a287f..13fb6bfde4b69 100644
> --- a/include/net/tls.h
> +++ b/include/net/tls.h
> @@ -496,7 +496,7 @@ static inline bool tls_offload_tx_resync_pending(struct sock *sk)
>  	bool ret;
>  
>  	ret = test_bit(TLS_TX_SYNC_SCHED, &tls_ctx->flags);
> -	smp_mb__after_atomic();
> +	smp_rmb();

[Severity: Low]
Would test_bit_acquire() fit better here? The writer in
tls_device_resync_tx() publishes with clear_bit_unlock(), which is a
release, and test_bit_acquire() is the matching reader. It would document
the pairing in the code and order the flag load against all later
accesses, not only loads.

As written, this weakens the barrier on arm64, powerpc and riscv. Those
architectures used the generic full __smp_mb() for smp_mb__after_atomic():

  arm64:   dmb(ish)     -> dmb(ishld)
  powerpc: sync         -> lwsync
  riscv:   fence rw,rw  -> fence r,r

smp_rmb() only orders loads against later loads. The drivers store to
next_seq after the flag check:

nfp_net_tls_tx():
	ntls->next_seq += datalen;

fun_tls_tx():
	tls_ctx->next_seq += tls_len;

These stores are now ordered after the flag load only through the data
dependency on the earlier next_seq load. That works for the current
callers, but should the commit message mention the weakening?

If smp_rmb() stays, could it get a comment naming the barrier it pairs
with? checkpatch warns about memory barriers that have no comment.

>  	return ret;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179782992659.3852368.9851485838714608241%40otcaix.iscas.ac.cn
