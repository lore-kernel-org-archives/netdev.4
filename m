Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879735;
	b=LI+0OvIcvTwMgf/wlpsGDr6Pd7d9uSOP1V8B2i8UGGFYxl131PbwPEWB7kASievl8vNY
	 OdjQXxzQtYTy0sL6kcu9OqNPL8bdoAGaJ46z/4xZAqNgevjf3oVwq1PA2YhrkRZpOBye6
	 ck61p6ZY4l7sZjrHjA5UElkiPkESWKzSqakz8m73tcmluuvOts36MJ/XfDji/gvLxXRmZ
	 Ksl1Z64KX4Kd0mfbQxP6C30cV+Cb2Hd6CdhaGUyx1Md7xbIqyLYvhEKZ0Bs85nAQwBtNF
	 +bjrHpJdKw1NayO6xCYVDHUQJDC04PO+Jd66DInBzbDc9vePnRHQcGFv045neOoZUlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O2ygErNXOIXwMDXgc9IiqzW4lMJako9KxY0HOtXKXnA=;
	b=GCrD8saC6qtnWgt7GP4gfsVDJB6grhkUoMfRo5JVzd3WwwuJKssbDdxZ46AIAte3ekJG
	 dcVx3tCxfDlbBQFZNR94yY1EkYFA6UwUZv1tnPFE7k3rovsKAun9kSMF2DeQQ8gI/IEtC
	 az5J9PJTCT2ifIX2T8yeV6VOjUvfStYLiBUqMpykPbHgKz2Y59PtM7qC64/bU4Hn1ZyDM
	 PeBdyRX94wr3vJU3avyORnaoPoLcKaSySAHCIvApnAF9OlP8D6W+FqnAF818kx1cGySJv
	 pceZSOjfRNOPtJ73PcOXgJAzZhF4ioOyT/WzYdVXKB3P9ELDEMojv7NHVLGUoVsA5fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K1ahiEk6;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC0B606BA5B
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 19:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC0B606BA5B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K1ahiEk6
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so157803a91.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 11:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797879734; x=1798484534; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O2ygErNXOIXwMDXgc9IiqzW4lMJako9KxY0HOtXKXnA=;
        b=K1ahiEk6rgoVorxDtrx5URu0e9gaMLlDHqcY3hMgOpoidjCgr1tQkn5iZVkKG3WMzJ
         p+pGX86Q3DGCTBcU/jyQIMcMN/FDX1gxwot128CR59lZSrOhsBDdnPqWQb+OETT9sR8I
         4PiTxh5xzW1wi65a/oRPWSgqSyh1whmirhH+L2XZ92fbjmmLnSbvIVeCFhWxwweN5NR0
         Lxr2zJuXPo8u2kbxiGIeuhxl5OoDM8Xmj0usrVZvpyVgKYA+fM+xI+3WGTDiht+WSJLX
         a6OC73nI5IRnbhqNEn5gK1dyxVJKq0EGpm5fjb6jT0DC92hp0bznVxam4RZKQSA6Jnr2
         9EoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879734; x=1798484534;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O2ygErNXOIXwMDXgc9IiqzW4lMJako9KxY0HOtXKXnA=;
        b=MNSgc7yMBvtnxnjRABEzp5bss8e2WtJSDL7XkqoqMRVAvOOJDx2MsPRJY0a9rqnSBz
         UQxm6Tn+SjU5V3g80X0ak4azqpzbwtZ3LljP866oanopx7MaEkjHoQK7uKplE6Mtmqlg
         2HQamwLWVqsmPdzRW6oVT3don6jws6kQcw9nnaPSV2SBXevJodI3fYZopt0r7TMLvfIO
         9HJ9pazg32qlV88YMxpSvMJGj/geUwDhSJmvk8SfN3g+S8WcjJgTF/3sh+DaV8Ck+LKh
         oCIW0zap8nWj6Go9VqMs6U8XBo2pNXHU8payadvem0MbzfhBfpGggSzOSZFhBsjFIlqt
         r5Zw==
X-Forwarded-Encrypted: i=1; AL+hErG0WNlv2YoBIbdoKnf9v4nV1CMRyH+ednS+vgaFjIEroRaFMC3AelEIOhFZ7iZgU5lzbD0zAXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG48q5aJXiH9B8rwKLi+zyPRjPi8xbtBLbGMdukNFYmVkeJjLWm
	bpZceVGrIe3qUbcV5YZMuDOeq0ELpm9lUyFiEKO2rU4rO9JkvQTL74qqXVuNXWK0Rog=
X-Gm-Gg: AZFdTZcB89FyeIk46YBwYaC+WdmWIpdNpRkJQk2W/SCaDEx89uzeNmaFfDmaqxweoti
	IZYgsEXk8z15S8bfWLj3tLR963Z3UBybOpVnGCkloInu92rUn8rDlyfUDXWko+EFBNJ51ePeC3V
	4P/D3umF5qmzk9qoSM/BgNGYt1yaLJNVHv+V1YQR0l+4wHqEyBf4jPOPpE0JAc4L/ng6IxGo7eV
	e1j2D8K6RCMV4fSH55appPJOkiifPcbNThjW+xDa/HO+RW5Qi2PGASrYNxzCMOs1LMY2veRcrQT
	rXTtN5pq0pggaTu+64j8CIRlc6wq96ooICW8qNANhfITT8cnQ/JpCaSLjmAXawMV1QjrkOtsrsA
	m9gdqO8DW8o02NbB/7t84ippAD7RqXpPPrpJquEbDM/06Fn3iM5Azll6NaSEST5ZvZNqnHmpwUv
	NnNck//hcXXIsD1zsmAtI/qIQvAWBpTrcNihp+UyCjzuo1rqKvwm/ryuR8/ouLze0REo6jFy1FV
	y7eb5325OZgqYjuZMV/kTg8blqp81La07m+JJCFnBFaDzykkSxxTbg6+MdtJGgSNiC+4qEY6xJa
	DCiv6j7Oc/6ItTa2UIUhua6w/0i7lS7FbtpSpMqkrrmTNAxodUZ4RdJRrhjDG9Fq
X-Received: by 2002:a17:90a:d2c6:b0:3bb:a2f5:60e9 with SMTP id 98e67ed59e1d1-3bba2f56149mr1644304a91.13.1797879732377;
        Mon, 21 Dec 2026 11:02:12 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:46::])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12c3e7sm1238826a12.4.2026.12.21.11.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:02:11 -0800 (PST)
Date: Mon, 21 Dec 2026 11:02:10 -0800
From: Joe Damato <joe@dama.to>
To: weidongw@illinois.edu
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] r8152: Initialize the read buffer in
 generic_ocp_read()
Message-ID: <ayl3stOSLVqHdcxW@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, weidongw@illinois.edu,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
References: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>

On Mon, Dec 21, 2026 at 11:18:42AM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> generic_ocp_read() returns without writing the caller's buffer when
> the device is inaccessible, the arguments are invalid or kmalloc()
> fails, and get_registers() copies uninitialized memory after a short
> transfer. Callers such as ocp_read_word() and
> rtl8152_get_ethtool_stats() ignore the result, so stack or heap
> contents reach user space, for example via ethtool -S.
> 
> Zero the buffer before reading and allocate the bounce buffer with
> kzalloc(). Zero is what kernels with INIT_STACK_ALL_ZERO see today.
> The 0xff used for failed transfers since commit f53a7ad18959 ("r8152:
> Set memory to all 0xFFs on failed reg reads") would make busy-bit
> polls time out on an inaccessible device.
> 
> Found by a static analysis tool.
> 
> Fixes: ac718b69301c ("net/usb: new driver for RTL8152")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> Changes in v2:
> - Zero the buffer in generic_ocp_read() and use kzalloc() for the
>   bounce buffer in get_registers(), instead of initializing only the
>   ethtool stats buffer, so every caller is covered (Sashiko review)
> - v1: https://lore.kernel.org/all/20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu/
> 
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1): drivers/net/usb/r8152.o;
>   no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/net/usb/r8152.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index d3bb7ee9c9bf..c2892b33b482 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -1372,7 +1372,7 @@ int get_registers(struct r8152 *tp, u16 value, u16 index, u16 size, void *data)
>  	int ret;
>  	void *tmp;
>  
> -	tmp = kmalloc(size, GFP_KERNEL);
> +	tmp = kzalloc(size, GFP_KERNEL);
>  	if (!tmp)
>  		return -ENOMEM;
>  
> @@ -1421,6 +1421,10 @@ static int generic_ocp_read(struct r8152 *tp, u16 index, u16 size,
>  	u16 limit = 64;
>  	int ret = 0;
>  
> +	/* Most callers ignore errors, so do not hand them stack contents */

Yea I dunno about this patch.

I looked and all of the callers of generic_ocp_read pass in valid data (unless
I missed something), so it seems like the failure case in the commit message
is hypothetical; a future caller could pass in an invalid argument and cause
corruption (?)

I dunno.

The patch is technically correct, but it seems like this more like making this
code path more "robust" and I'm not sure it's really worth it tbh.
