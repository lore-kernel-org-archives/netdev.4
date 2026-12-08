Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711715;
	b=IPmYuev4JGQxNyJkhIpBhxAgiQXAJ2zY6GOGoJzyDYUmjP060rjWy3CNbTXuxEZ4ic1h
	 N/QBA3cTisESfZJhCDZtA90ungRIea2o4VstYb9YSOyxyfy9ihCU8A4eTxKQFCbzb3g2o
	 fHAIvqOghWh0tlbdVHCVG0e3EXir9ui9DpfnVQ4+7onesDCF4D47gCQyfNSZd/EpZWMQH
	 Gb0l5GCSiNmZTB1jdspgzU9KBkIsKEXmzjPL8Ze6W3J5grB8ztRRCEHsBS+eGiiiGWF3n
	 4Y0rS6fC/Mqwkit0At1Qzj1fpR40l+3V5umuEyVkiU9kuJTFITdcXP+8Wa7GCKFCKrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rxAWtmpKigzeJLCH9gkRqssVOqiWC/CbSowS7agftTo=;
	b=bguce4C5eDU3grfSZ6iR7OLoNgBrbdHrOtMd7FunJuHf0o6cQ8uivPjzaVTrqXgRAjVH
	 tRrromEkuGFtoWLRwzVhlWR/nl0yAeVqHgQXd1v5kwqKQzMLMlfJi+aWU8CEHJB4XNPo3
	 5TRwM+D3G0r2eYgYbD3q6hSK+zr5v7EfXvBcyecf2Ais0gV2aWwe7nTdmeOba4iHufWf4
	 pN6k6WLeTD3CpmQ86mr+oqqVG/Jk+GKYgV9pcuSCu0N9KQW/4bz5tVZhQ2IMR/I5fERsA
	 c+bwko4oUQfupOgpehfI0Z5lE/1qXOWb6/lz92d+n1Z+YA+uKdosFPbxB77lBcOzVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbZd9Lih;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBD2606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBD2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbZd9Lih
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4943935c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 22:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711714; x=1797316514; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rxAWtmpKigzeJLCH9gkRqssVOqiWC/CbSowS7agftTo=;
        b=FbZd9LihI43VSfOM15HE8jZpk+Q6SlYfAFcLZVM/ASE2l7LZ5YYl2y6YLBT3nX32Zd
         WswQRg0ys7OjOvNKIX2Ig1TI5FQnwJLzISuHeGwmox0F+L7rREY/h4x5p/GjkGkxQnSf
         i4tHekd9zgVGwndaP5AagcJyWSrhKlHzafbXieVnDluvRxSZVzJFF24sjzpWJCXRWyts
         aCuShHmrMIF0QurH4ePUT26ovaUv11iIqTjM+imqZocV2vnOsC3mfnHu595iRU1N4TKP
         BtBSevoxQDta9kGDbt0mEu0LGVgIl7gUzc50xs4QCT9GbvyGBmOo/J8McncZLwA7ufKs
         AG6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711715; x=1797316515;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rxAWtmpKigzeJLCH9gkRqssVOqiWC/CbSowS7agftTo=;
        b=MlwN76TiCYZFGHuMSAh0X2OeIzytsyW8x/edOL/SS2nHLA/KGOvFd0yvy7KK4fMFMB
         FxV6d47nmTxDJ7CF7eq2/eCw+BJCLixweaP4lJ3JZI8ou0DNOrgiDon7ApWOjq7krYhC
         dmKnyed5EHWipuEfk2HM2bBUvTngqaCIpxsiCjU+dDKJ6hg3JnmkXDTBf2xRDi4CDoJQ
         xNxJz+UYZMQ6BU7HHYIGV6/wfzfS7qmjwxm2gURxtnH4gqLPPPkjjD7IsDUTXBjYmAvm
         apJTN+fR3dX9GHc7liQmAnXUnmZdG388GYqwoHa7VoxuyQcznx9SGnv3CpkFPcHxqEvY
         UPBg==
X-Gm-Message-State: APuU4Z8UrOb3oOP4mE63lZvEJvtOszGTpcoY4vFv/9Yqf8DMcfVFg7Sj
	w/k+2/X+sE5Wl/Kok9gSMtbzw78JUs8MJNpUU35F+0kl7AMwF+6ppYL3
X-Gm-Gg: AZFdTZc58PlGvyY54sp1O+u5cJKROt/r+QYe5V9lcMLfESsqV+qNaHRXVzLHEieB8Ld
	YVxyjYOfq7zYieGd4m2k8OQFP+Sk331XHLlLa6A68i2C13htq5c/EjXhS0x5olKE3THqLrP097w
	nNP56Rb8DIehmDJjgB7CFRSpsPiS22O0hupjGnraMLtAMWZAjmm8X9otz3vBdiRxIJCc/HNndYB
	9DsqH6SMplltvFNhsilx4lIYGVVzLvgexvzoJ/0gzFwMmJBWGRBYhOx44V+FPXIo0YXxjDZ4D56
	C8wh2EdFvho2f6W7JkILUnqXdsncNS77zye40vwcVbmW/EofQRZKOTVhx2XtEARyaJ2n/snA71M
	kSvRdbeQpvkUN2mMcAlDJgVbM3PnnbVX+IsMCJAirOmn+C0lcHmTHyWyQtqIHeTJJhczjSOQ/sQ
	67TF6pO+2S5+KFKL27B95JtYmqiX1fudcnMniQsR1Aw6uTXY45jvr4ApYU/G+RjsWsxU8WxlzzQ
	Vimz7J7idoSqUHhufbcn6AWu9Lfi/oBAuma6mJW7wukRelMmD1sUfUR80ORWPslR1DYHrgZL3+U
	Ad/j9rllQNXMVmRsLnKDD4lurB/CC7tKEII4/wq8NVjhvmyuxKc=
X-Received: by 2002:a05:7022:b151:20b0:195:76af:b810 with SMTP id a92af1059eb24-1b5d72339ddmr11920799c88.25.1796711714569;
        Mon, 07 Dec 2026 22:35:14 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:61::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm37302605c88.11.2026.12.07.22.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:35:14 -0800 (PST)
Date: Mon, 7 Dec 2026 22:35:12 -0800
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
Subject: Re: [PATCH net v2 1/8] net: gro: free skb on napi_frags_skb() header
 pull failure
Message-ID: <axelIO6M8C7PQa5y@gmail.com>
References: <cover.1796673102.git.tavip@google.com>
 <76a7f6f628d3deb77380244fc3a4ad7c939c7b0a.1796673102.git.tavip@google.com>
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
In-Reply-To: <76a7f6f628d3deb77380244fc3a4ad7c939c7b0a.1796673102.git.tavip@google.com>

On Mon, Dec 07, 2026 at 08:08:37PM +0000, Octavian Purdila wrote:
> When skb_gro_header_slow() fails to pull the Ethernet header in
> napi_frags_skb() (for instance on an unreadable net_iov fragment without
> a linear header, or a short/malformed packet), the skb still has its
> attached fragments (nr_frags > 0, data_len > 0). Calling napi_reuse_skb()
> on this error path caches the dirty skb back onto napi->skb without
> releasing or clearing its fragments, leaking attached fragments and
> corrupting length metadata for the next napi_get_frags() call. In
> addition, napi_gro_frags() passes the resulting NULL skb straight into
> trace_napi_gro_frags_entry() and dev_gro_receive(), dereferencing a NULL
> pointer.
> 
> Free the skb with kfree_skb() in napi_frags_skb() on header-pull failure
> so attached fragments are released cleanly with their original recycling
> state intact, and return GRO_CONSUMED in napi_gro_frags() when
> napi_frags_skb() returns NULL.
> 
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
> 
> Fixes: f55720680080 ("gro: Fix page ref count for skbs freed normally")
> Fixes: 1d11fa696733 ("net-gro: remove GRO_DROP")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> Reviewed-by: Mina Almasry <almasrymina@google.com>
> ---
>  net/core/gro.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Thanks for the fixes!
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
