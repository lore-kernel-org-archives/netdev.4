Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409872;
	b=q0s7io4WTlPg1p3aiOYH0wZxRLEikJGiYuOf5qpCeOo37lz7UmySubcFEbVis06OX8Dx
	 uuzmALCIArX2zpyvE0Qx20vbzVBR3g9aZNZEnqxGeRnazYNktWNU+B493coqDOw5cYhVq
	 UJChj30Ii/xofDGUruYxr7W6d1TwgLfkLuMq0I34n5dUkrs6BaEbEQN9iwhzMIjH5t0Cq
	 vf2eVFuBRfxYiLnjpWef+ea/Zc966fi1LD5pXfpBlVVs2ZibWMhvb9mbLo8bORVEgqwG1
	 vhovXOT77FvhPpdfXu5dOPxN9hFoy6CKwPgTrbRgyY0tKb5ztVbAdU265l9rQb7TQUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
	b=M4bWHX9PdKc/YiL2/dpRqo0mJ64d6xOHPkNxtQ2HHjDOj76RoQK+1eYVz05cDLkx2fBW
	 XEsSog+bACt1sD9uWtaOmGTUtJuoB0iIWkU56NjpZMd2ADUvkNG7JURJ82uzfLRiZD9Ou
	 QlX9YfTBUTeYOkAiVY9u+bYP5xb/79LaiZExHuxj34VTcFDR6BrHnoIAz2UUZgx7dJDUP
	 ION8nav3ML+gzuz+CYHPD6vvHyCjqKUmUYZauzOuYnDFRTL2+TiSvjISnBLBh8AEXwa/i
	 AfBXNta4wyWubm5sp1SXpMCzH6RDbK1+SRckqYbUOcCei5aTM1AMSf03qTPLgFEr4QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dw5KeOah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53939606A332
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53939606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dw5KeOah
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so766a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409871; cv=none;
        d=google.com; s=arc-20260327;
        b=p6IkRbLbU9XyAI0jhyFSMG7j8rfpafxJ482d+DF/kCB2qJQ5azY7dXof7aRikglbuP
         ZrhbuCNKdp+W9UMjW3ercr+Dc6sMI4NghbY+A1mgOBNA9enGHPK4Weg4WYqV7R2LbGHd
         32TH9Kzo1C8k5QzD1dMNEFp3DCXWc5o5jM0l+gKMNetIb0Kf3NEDO8vsQcDokSytL50k
         MsogKAnXNfLL80X/u96hATDgHk+pfMFOXxSTgL2npErGNIjRedB/jl3/ogaqQvxjFeLT
         jLIEyreo6gK3W6UKgxdtziJ2C6MsptoLzWGAivX7qfFIKc4U6qYiq+eM/6ooEiFC5Ayo
         lDWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
        fh=11bw4lRRNZ9t72EeX5ACafCpgbysXkIgLqkBoNJtylc=;
        b=WggP8RV/uL6eGd1tk5YSpYToXeY0A/nW8mkqXli61zGTMDPpKnr3zK6xIigxy+S6j3
         0StN35FcMiiNReoFgq+WKg8ZqzFi2VBqj9JzwKPTaZnP1m8cH8BOZRnDlJjtxEsmt0fw
         qbApBcrisvFGDUQIEliHCyzzRVmEmM/8rChcRz+xB5aRA8AYdhkX0xKT5lB0ojG92KRN
         idQmSaPXaUYnlN1qFHQXcCfs/odou5ecoAkymqCinsx1kRpi9LxPCR4L83OyK7hMsfZU
         skUIdFYdsQcmlx9u0V/mvUrm0loRrYt4Wx7hKhrU8/OMr8t8taIfHrtMxYqmvqYS4UQM
         xOiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409871; x=1797014671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
        b=Dw5KeOahmnGi+Wz1EJICH1Tx+3BuEPg4q3MuxZY0YkM6/Kb0tueLpn1KcEbhuq8e9K
         riazOCfyYGwTGWca++QFw7WSfWJr0sTOlLj6h+vk7Bn/onzU9TE0NslEvzICue6mId2f
         Lwcyd7buOJyr6cpnrWVXH2RnVI6puY+CF76jRMqAdJV4msW+cm3D+X6N+jHkpqQH9XqW
         HquXwqngrqDZj0GTndubnjYxToSUYWADCTh82HUqI5fKxGkByx7P7yiw7Y00vEOjK34B
         vWX0CruCk1hnENqO4HLQoIQ4ZmoG0MNvpCDewfEOr8b+JOS0nJrJCi9fHInhLGYWFshT
         Vsug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409871; x=1797014671;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
        b=j5W2ZToNGws1FfENG36xxp/GGyiUcRJDM2MkSMTUSeMX2zV/+rvvL7k4uVzy1HkLm8
         NbK55m6gFUX/1Lp5FyH+xQAhspZ2U17V5Ldhs9nctK+BUp+NnHccB4sk0s0PQfBme+gz
         nfgVrTYnA7fLv8YxdrKktidQu99dDViO+ajX8LHJb1NOT96iUI6ZD8/J+AZtl0HmstWO
         xR+PsCq59xYE73cEFbPZusKTPs1gBnxA19aK0lFvDIbxm144VTYrQiND2zTf/h8WmnzC
         yYKlj4CBZURqgGKWUggbYvrJeYdcqnMX0ph0QaXml5vpKRBl1H1Hf1eMeHOQY7T2XUGw
         nKhA==
X-Gm-Message-State: APuU4Z+lHmwKa0j8je2tkWiK9nljsLDLAkkIxD0S4zbMY7As9zvRH8c8
	9HA6i0XUo7sW0VQbAE9XGD3ymK5o6qqLcBeCVyVykqIWVAS/Gg4mu9mjR8CRkUYmMIFfZxXVMCV
	cUiFcGmM9ULd7+6SaIAzGrA7oo1gWP6N1WcpJxqo/
X-Gm-Gg: AZFdTZfQYmIO8+h3JtdSNMwWpnoJKxFDOI/lAVkSwgAmBA7Qz2q8fEhDmn4DjmHij8F
	qZirYgO+U7muL49P3+TpP2vc1NSiAmcEld4mBeQOOw4iNkKaQDNwosSKA41V2Ha7WPmVsr0X4t1
	nalSaFhrjpWVt4sG5ejEPXxObSvdY89DvwZRdaNkiTMNbgguHuNdw5YbQxphbkYJ/tvbxesb4Tv
	80KfE7+VyBtmJcR1WJY8QUp5UfxhXfr4Dbg63+HkF40wJ5SMLNMKL96h122zmLzM5C6WDqugQLS
	B3o3pSZF3da1x5Rpj319/nIr/6otzYbgcdkLARCWOXE3Kh4lLQwZjA44KzQxHs5BqUicYqUx+h2
	T/DOdmurWwxSng+qipJGK9UkQLslS8HFrMVDYehfhYS5q75xaIN5Uu79ABn7mrQu8jJEYrGAWoZ
	4O/H25YdFXizmy5KfTyeWTAV4nr7Qv5LXOpWBuuNQII4COr2Q=
X-Received: by 2002:a05:6402:c9e5:b0:6b7:91a7:a637 with SMTP id
 4fb4d7f45d1cf-6bcd92cda85mr1446a12.6.1796409870239; Fri, 04 Dec 2026 10:44:30
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
In-Reply-To: <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:44:18 -0800
X-Gm-Features: Aa3M54qqU9hYHbRwXzCOGPR3xL6m6v6JFIFOHjLGE62Zd1q_XcWkTLonkXePz1M
Message-ID: <CAHS8izMXVVtucxWrAn5RWsV8Rw2=SNep8JWtp3b16yjqUEh=yw@mail.gmail.com>
Subject: Re: [PATCH net 05/10] tls: reject unreadable skbs in tls_strp
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Software kTLS receive parses and decrypts TLS records on the CPU,
> assuming queued fragments are readable struct pages. If TLS_RX is
> configured on a socket with unreadable net_iov data in its receive queue
> (or receiving from a devmem RX queue), tls_strp either anchors unreadable
> skbs for CPU decryption or triggers warnings and advances skb lengths
> over uninitialized memory when skb_copy_bits() fails.
>
> Reject unreadable skbs in tls_strp queue validation and abort stream
> parsing cleanly with -EFAULT if unreadable fragments are encountered.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying devmem.py
> selftests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/tls/tls_strp.c | 24 ++++++++++++++++++++++--
>  1 file changed, 22 insertions(+), 2 deletions(-)
>
> diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
> index 53d3256d0114a..a9e49384a1692 100644
> --- a/net/tls/tls_strp.c
> +++ b/net/tls/tls_strp.c
> @@ -45,6 +45,11 @@ tls_strp_skb_copy(struct tls_strparser *strp, struct s=
k_buff *in_skb,
>         struct sk_buff *skb;
>         int i, err;
>
> +       if (unlikely(!skb_frags_readable(in_skb))) {
> +               tls_strp_abort_strp(strp, -EFAULT);
> +               return NULL;
> +       }
> +

Honestly I think these explicity checks in relatively high-level
functions, I don't like.

I think in this case for example the real problem is that
skb_copy_bits is failing. Lets make this call site handle a generic
failure instead of explicitily checking readability.

Probably something similar should happen in all the other callers. I
think the call site should detect some skb helper failing, not
checking explicitly for readability.

--=20
Thanks,
Mina
