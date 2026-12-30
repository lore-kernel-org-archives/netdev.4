Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589846;
	b=3+AVuDiA+ybIJWMDWWuOJ5NweD7quw/8v5BHBBJVREmF8HZRDLnIYw3vGADkEodXT3xA
	 OoC80eniG7AXi7LEsVJwMV/Helyz8Q0gWG46FuPvE5cbAW8cBaRICtGJvakiK73jUhHxu
	 QpS0LJulOFd7bKbjOGRZt5HBKLNmAtoHiXmKbq3UBeHvYzcoCmjp4wqC57Y7pmt/hf3y8
	 wLrvJKArqWmXYp9sI/4tWwZbTT1jC64AAxs++3Fv52MUPrRCIRLV68cWu3xIpi8Qnbkmk
	 5ZZ+q8HR5Ps6xjb5Edy9oXOj09rFQV7Shw0NgyuC54lv6vh70KoPymTh9bs/PkMHLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ywO9oPZIw0BKZIJh4PG9PnEHY7QEH69rP8Dar8LEkh8=;
	b=ehVFYNHVQC7DWA92zYvCKTrTakkrLw8F5ZNsy9eR9H2Lokow9FWGLzm6tT35Bw0/zQ0f
	 7jk6djrUROCfbCpjD2jtXfgmdaOW7QlSR0NRXWQD9ztLvB8VPXIVEYW+LjY+IlUecCnQQ
	 bn1lgHANYrb2MMiahKWFe6YuqZydI/0Ealquw3XL0liJ+QTtT3zbOuuW3RSma1hf26ywZ
	 c7RUJtVfqNnl7ktT2QqkzDNln0YESww3sFrppP4RXsWmF4f3u1t4K6DnaJ27GWjpY7Rc9
	 PvbfgkVG9ipWqvOD2I16RVSKRcE/mCEuVYyZfAjGw4sxTeEEa046UoyzTsdWCUPc2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCgYAhcQ;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D898B606A682
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D898B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCgYAhcQ
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so8186809a12.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798589844; x=1799194644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ywO9oPZIw0BKZIJh4PG9PnEHY7QEH69rP8Dar8LEkh8=;
        b=JCgYAhcQd6iOnVnKsZt4msvCBDjHQ+uoO1Zb6EWOXMnBRDq7kROY/rCCfKHNuJD+/I
         cgYirXsJn0K5idYsMJq2x/Go8zwr04m9Z4ib7KlnBEwuw62QxBaCoAQQfdY7jm3TMFT0
         kt3gY7GxLyvnsiEykkQrnDsEvCQw5ToBrVpL9jXOuEnZpbWmBhmKOJDscgHGkTpj9dCq
         it/nv9WBD/9Od2kxDUdx7UU4ZFIqrwTuZ8GnVDNuTjKv/FlaEUChxyA76vpwdZvUz9EX
         5XCR0ypVOOhQjf7ou6FX8bELcTac/7Niq8M2fzziToM2VN/t5WPLYAjL1hrzn34IH5Ef
         JAYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798589844; x=1799194644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ywO9oPZIw0BKZIJh4PG9PnEHY7QEH69rP8Dar8LEkh8=;
        b=F5zz+wPwFjARK9kIwrHK48IyFgmPXMlGCDj4/lYNKW5kSlQjirE2REjfRGuN3TipeV
         3BAVu1W/el4mdV5J8ZpLX9D6gNuxOXjeo0CBChZDehoOJ8SkccpDD3vBKA5KXdt57cB/
         FeNpdKSQ3MY66agq3EMCVDQi7L3o0v6Ebn3F6PrW73cKtSaLHUIPe0qBkqT+UNFc6qUi
         bMKgAxwL6V+t1XJY1srUDZTE2LlNJzdPs1N2rK7bAxR4OQCe2+4EdMnGsRWjsxUYHW5N
         4Rk/VuY+FCSutsy55lYqZnjlC1Pj4I4htHsyxgheB5pnwDEe7KaIjQno0uXzWMxf8q+Y
         EMrw==
X-Forwarded-Encrypted: i=1; AL+hErEQJLtfCwwl+kat2nyojUJAHpcWT94y3VG40NVHv8dt3uEneVTriXBr7vRStYJPEYx4W49DnMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSbmxMk3XRZCVhqojNbfG6lCtUkCtkRCkLn178Z7sEAYv5lkSi
	18jjdUG+2zvaHwCk7xd03RZ5uXXOhcfjONY4h1otcl4C2ipPCSC3+eVXurN3JYvdR8Y=
X-Gm-Gg: AZFdTZcP2y7Weyp55+Xwft8fscGicVqSLSAlfE9K7+UW419Jro+ffQEHTFgVH/I/QxM
	BNBLd+aa0NGSxr9JlY8kI3Baf2ns3WkReCaNgJzoeLeO7x3A9VqEopBgw9zqIg77K/COkeHVXoL
	NCFy25TBAAEQs7EjmDuWEaeeSJgF2Ovx649/QFAHDpchBtg62J/Fzs8vss07ZZxwqCivrHoMt85
	UOVucPfhdlg6/ZJOzGlerXbkoDey3RBeGC0Kow6QtVh6CdeZ7RxE69RUEWKwLpnH2PospUQLH9+
	k7EY0Gwnd69zgq3rq4Faz4X5eZI8qsbf0VITqdrofkz60O2ay7gvThKzpbRQ4XhxbrVwjmkazkV
	yNxF90wAz5wmzlznH18XvprILrJybOiJFNKDZpF4LBwfr0XDGAsNjfwGpfC+0OpqOXXtdsLUvSP
	/4mpAVGnevJTOAh+zhIziTrP1saBMLAta121Wz0sFaYVghdrfF95+lwBHOHsNSPXVDC5bgzipf3
	12SiO56dsjW5D0sVmH7ga7CQjL2JXqO33ISkBeg41L8rNQousxkAm8o8IkpvF82Yb5JCgS32Suv
	pkCFvSAvAtwfUOjnsXZE95wczw+s1EduPlpzJeaRHJI37NT6pdyoaHhpFn7/5GLIBV/06Q45i40
	msS20kGoyjDx1t56GNstEIy0l3hfPGGLqCJZP5eIbvAop9Ju/w1VH15sMxVkiv/RlrEBLxSBX9Q
	6zRXgnXjHAdzlPVdDVm94miPTDhLuds1qXZ6NVvdij
X-Received: by 2002:a05:6402:2714:b0:6d4:8ae9:623e with SMTP id 4fb4d7f45d1cf-6d48ae963f8mr10256602a12.6.1798589843843;
        Tue, 29 Dec 2026 16:17:23 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm8602893a12.30.2026.12.29.16.17.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:17:22 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH bpf] bpf: xfrm: Fix netns reference imbalance in bpf_xdp_get_xfrm_state()
Date: Wed, 30 Dec 2026 03:17:16 +0300
Message-Id: <20261230001716.1777119-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229233225.1738174-1-utkuerol71@gmail.com>
References: <20261229233225.1738174-1-utkuerol71@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Follow-up: I have now reproduced this on a live kernel. My original post
said I had only reasoned about the defect from the source and the conntrack
precedent; here is the runtime confirmation.

Setup
-----
bpf-next at 204d9a62039b, x86_64, CONFIG_KASAN_INLINE=3Dy,
CONFIG_BUG_ON_DATA_CORRUPTION=3Dy, CONFIG_XFRM=3Dy, CONFIG_DEBUG_INFO_BTF=
=3Dy,
run in a throwaway VM.

An XDP program calls bpf_xdp_get_xfrm_state() with the opts argument
pointing at the value of a BPF_F_MMAPABLE array map. User space mmaps that
value and, from a couple of threads, flips opts->netns_id between -1 and 0
while the program is driven in a loop with BPF_PROG_TEST_RUN. The loader
first does unshare(CLONE_NEWNET) so that dev_net(xdp->rxq->dev) is a fresh
namespace with a low reference count, which makes an unmatched put_net()
observable quickly.

The dangerous interleaving is the one described in the patch: the get gate
reads netns_id < 0 and skips get_net_ns_by_id(), then the put gate reads
netns_id >=3D 0 and runs put_net() on dev_net() without a matching get.

Result (unpatched), within a few tens of thousands of iterations:

refcount_t: underflow; use-after-free.=0D
kernel BUG at lib/refcount.c:37!=0D
Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI=0D
Call Trace:=0D
 bpf_xdp_get_xfrm_state+0x3a9/0x5c0=0D
 bpf_prog_f1a3ed9161e30e83_getx+0x70/0x89=0D
 bpf_dispatcher_nop_func+0xd/0x20=0D
 bpf_dispatcher_xdp_func+0x12/0x20=0D
 bpf_test_run+0x384/0xac0

The underflow is reached straight from the kfunc: bpf_test_run -> XDP prog
-> bpf_xdp_get_xfrm_state -> put_net -> refcount_warn_saturate.

Controls
--------
- Same program and kernel, but with the flipping thread disabled (netns_id
  held at -1): runs to completion, no splat.
- With this patch applied (the READ_ONCE snapshot) and the flipping thread
  active: 2,000,000 iterations, no splat, clean exit.

So the bug appears only with the concurrent modification of the map value,
and the snapshot in the patch closes it. I am happy to share the reproducer
(a small XDP object plus the loader) off-list or on request.

Thanks,
Utku
