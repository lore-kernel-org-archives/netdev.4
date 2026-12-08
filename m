Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711868;
	b=yXeDwbC1iN7UYK3NVmGv2keQnz4+pjFK/3xkWU6E8NPsVQBIqbXZwe+e4VnVxjsTAjlj
	 rb+oUY2kzOUtmIV5iRWjsiGR3/yIFeAJoqSBT8bPExr0PCxGENskq7T3kK9WMyIRAgq/R
	 xAuvLwyb5lALdgYrsmtv1USJ4/N5Jy8N6gHvbn3KtACYFVmPIT6PkQYV6Wi3pgaaPEH41
	 hyiOERMLh60FL9AVHlorKcyHyzKL1I76cSPQ3q0Z89GnIWsTKF3hP1aHOTAEiBYMCIkyt
	 zNl0ALZLm6cOr6zuHJrTtzu0WKRIaTu5QmAEL3ha0evk7CBt974K6m/M1E71hdM6org==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JA3NG4ZQFhVFYzRdIoa208Yg7MaDu/3M3wj0H2hsNOk=;
	b=x35exuMpTHWrv8pXBJGgomkCQhW0ypDs0WTuo/Ouwp7za653vHBfhrSWc8x/vgA2XzWs
	 BJSoLqXb367bSBV0+NrXyGZPRq/0zdOvByKtF/vS9awHNCvd+YDEvQS9LxqfwmzaW7BVV
	 tHzxcIPXazfTSEvrDL1XWF+IWKeBF8YwiI7QGixGNTkkz60V5QMZTpK7WLXIMhclmRCyg
	 prR4FXxpZW6c9xGJsVjb6AnglJ83CLJroKDSseOvKyEHI1XcPjumUkYPps4juoLjyBcrl
	 MrNLJUQ4XjhBDAhwe/MEsdpXFeZo9ZL8K6LnP4cntQ4vJKKv4X4SAYNklou31Kc/b8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="auf036/9";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7655606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7655606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=auf036/9
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso7474422eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 22:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711867; x=1797316667; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JA3NG4ZQFhVFYzRdIoa208Yg7MaDu/3M3wj0H2hsNOk=;
        b=auf036/9h38YYkVL/1eDwFznZwj9k8c3ufZRboPL9AMHFfFuCxJTFz9w9SSEfr/HO/
         8912/VyfWIPFgSpGUMv50h7IV/79Xcl+UCcuT0xqUGdBspE6gPl4ImE1wq8srB0DImxt
         h7aaq4xGsDXr2WSv1ztirAwN8Y/WzvfbptPKYL3wJfEzhigHHKuhVknNKKYanc116LIg
         VpaZzUq+oyR98pfF+VYHv3aqNoBZIWdTZwb6N6j7VpMtEgFy4Vm7xk9vaUhuWEivvVag
         D2oDTci5OKD+tlVmAOndV+KhZU8a3aEiHFgWMDpUkPQtEl84tnJ5QTCc/mqtxdpQhiGd
         bJNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711867; x=1797316667;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JA3NG4ZQFhVFYzRdIoa208Yg7MaDu/3M3wj0H2hsNOk=;
        b=V4cjoA+CCAfSsTZCPizOJaAxopxZhkYgCUhV2ebOWLodgeYShQVzqRWCTxG8FFhwgD
         qPCiw8RSPY2sDPatQDH1TTHqjnWQcLs/AN9WODAOzhKi0GnN2OrcP6jbAQMsDsn5VUeQ
         z+EmAQT5VXCgHd6kkyJ1HApcAYhep7PPih3CnfO4qTfBsK+drc+5jA30uaJJXez49yFx
         K/sFDPUMGvR48OM0iPtcfATn3HGXIo7eSuHZpQG+H8GpzOri6JLuVYZlkIzOdwEfOVWT
         nBxIbLQpQ230fs/5jHzNuXlw1OAHkcXkZHnXYt6y44pYYkKlHsaw51WgRD7EO9JLmLae
         03nA==
X-Gm-Message-State: AB4q+uHMv36iSWgo8kuXrZpyQYi4yaIFq6ueGFRef6vy/GExs4AlmehI
	VFy2fnxN/pHLK8UTqF+rLnyKVS2zP50xDCgzaHHRJz0cxtOIl/LY7w0u
X-Gm-Gg: AZFdTZciXx/vJK+e8YlY0hjvJQnyVCSesWVmDUmDSMeeu9Lrr/Ih6P4MuDQOsC0lQQn
	WJonOvpIwOjpsEqu+wAHn3iZyk2TrDGmh2sBQA73UfK+KBKDzkm3tZfzZ5MZ/xRzbhhmgAScXWd
	GN6bsod79Mtwt3M+jdPpWGmeF/cQ60y8Dj/VYGXXBA1QKLAwkWpZjYJwGNxhVO/1S0+qxPnma6F
	htQzzACSf8CWEfST/DcNMaHfEMC35sqeVTa8bsUd4Ssm8XB3Ih7HNSlXJ4BZCJdTrYj7Ou2yrbr
	tsH/z5MwPggUE6OVoNnRls1aJUrsnoyEx6H05c5+rkpEUWacV5s3y4cXoUuhp7dmlE5dMYOSzOC
	sIHbuqNqDPu6XUOwrtZpymSSToZq71VMcdKDKW/dgDjrd04lQJ72DCwVWnqK/jxbzt7ZZcx+gQH
	oD/JWENxkQUFrn+8rlkivKEMaFt+d8rjkLbTNwj7jsEVy8b3wrE3fUDB5iB2L2SdKDwLvUhVRa8
	Qzvck49FnQq0Whr7BHe4xuFuMImjGR+WDB4QOa/OFaDwJ2u2GC9+iPDUswh9tCEsZrSt38cPa4Z
	qCKratSeXIoxq9XwFHc4O/NhozaajQsc+fCxe0TuvLr2gdUQOQ==
X-Received: by 2002:a05:7301:c88:b0:387:3f07:4869 with SMTP id 5a478bee46e88-3875221b1fdmr12010436eec.37.1796711866629;
        Mon, 07 Dec 2026 22:37:46 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:6b::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm54694972eec.2.2026.12.07.22.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:46 -0800 (PST)
Date: Mon, 7 Dec 2026 22:37:44 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kaiyuan Zhang <kaiyuanz@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH net v2 6/8] tls: handle skb_copy_bits() errors in tls_strp
Message-ID: <axeluFAxLz14y8XS@gmail.com>
References: <cover.1796673102.git.tavip@google.com>
 <27e1ce48dfbdf09cb07d47546ca697f15de2098d.1796673102.git.tavip@google.com>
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
In-Reply-To: <27e1ce48dfbdf09cb07d47546ca697f15de2098d.1796673102.git.tavip@google.com>

On Mon, Dec 07, 2026 at 08:08:42PM +0000, Octavian Purdila wrote:
> tls_strp_skb_copy() and tls_strp_copyin_frag() wrap skb_copy_bits() in
> WARN_ON_ONCE() and ignore its return value. When skb_copy_bits() fails
> (for instance with -EFAULT on unreadable net_iov fragments in the
> receive queue), tls_strp triggers kernel warnings and advances skb->len,
> skb->data_len, and fragment sizes over uninitialized pages allocated by
> alloc_page() or alloc_skb_with_frags().
> 
> Handle skb_copy_bits() failures generically across tls_strp:
> 
> - Return ERR_PTR(err) from tls_strp_skb_copy(), tls_strp_msg_make_copy(),
>   and tls_strp_msg_detach() so callers distinguish permanent copy errors
>   such as -EFAULT from -ENOMEM instead of misreporting them or
>   scheduling tls_strp_wq retries, and clear skb->unreadable on the
>   freshly allocated readable copy in tls_strp_skb_copy() after
>   skb_copy_header().
> - Abort the strparser and return the error in tls_strp_copyin_frag()
>   (before advancing skb/frag lengths) and in tls_strp_copyin_skb() for
>   non-ENOMEM failures, and propagate tls_strp_read_copyin() errors from
>   tls_strp_read_copy().
> 
> Together with the existing skb_copy_bits() check in tls_rx_msg_size()
> and the skb_to_sgvec() check in tls_decrypt_sg(), this handles
> unreadable skbs cleanly without adding explicit readability checks in
> TLS.
> 
> This issue was found by code inspection while developing per-socket
> devmem RX.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/tls/tls_strp.c | 64 +++++++++++++++++++++++++++++-----------------
>  net/tls/tls_sw.c   |  9 ++++---
>  2 files changed, 46 insertions(+), 27 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
