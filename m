Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936046;
	b=IAkvY26EnxWiL3wl6Xm5SYf7s/Txh6GSk1ruAxuOW4hkS3CPzs+XW2Dgj1R2/fszLUfM
	 1RKNUnpCP5my8Dzoz63Qz5GEt1kf5ARTE48pQXluuvaPEBhd1a7uw48H268fb/PxdvAT6
	 7wWdV2EOBnTmCEl6g6CHKx6gBcGzMrPEkah6DgbzVKkPuYrtZjlRQyBaA18IsPJIscD9k
	 qX89Se3lZvjcScGW1b8yHClThdFB880Vd8iV2CazCj1gtk0gPc56lvsdCSBPcP+NBO8iO
	 aDfYZdOFrDKtNrBdWv8Hu5EArU165pE6mFXJtvLSPM8/Mh6tTb/NjMLnDaPX2Fu9IVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9e4k/ZhEc+wPhzxd+x6ZYdKD66UGjnJ20c9f+cM+MRs=;
	b=w8/d7P5i48yy/W78ewryDfXB8TeTliQ6tXV8bs2BYeG6Vksb2izE702Yz9THy6mbBoG5
	 aZXXhgZ0qjOJJftck3fvXRJ95fAPH1tQGuzrmos3G43FVu7mhf6oA9q9fDl8jkK/yDs9i
	 VPhwb17O/lOJrE9pbU+ElIGjG6/qy5GGsjajNsiV5G9L+S0eSWHHbmWAhUmkve7VNbf+t
	 8XXlt6Tla4KQ5nBrH1cSHG4RC00Hz59smKkCrU17aFq4yhoTrWfDfLbOHcD+ZUPkVTnyU
	 tkS5yv4bzS5+iu2nD7CfHKdU+uAySE8EA/joD9brzBK+fBSo3psADIsAxeBsN7OQ1tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="LK/PA9z4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9DD606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LK/PA9z4
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so722a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:54:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796936045; cv=none;
        d=google.com; s=arc-20260327;
        b=ZZ8GirVzZDhxKn3dlSYuxDlCiKX/WurT1uhDQlm+trOYPiFO8M3qzwKDwHGLvy+vCB
         l3+rh7bjxER8dERHmHmJNZzXjkp3rwI025B6J1S3Q5lDR2CJmn9HDIz/x+PWzB5NfOeS
         odUsuZs5tYKoGocX+BfVIO9wLMFCJ76FTtYVr7GXF+LtAyfMDZoHL6TgU7LoAzQYG9GG
         LlbmpVBZYNXJLkuRpsKISQb6TGfjBNY+AxSZE9IJ3tAejo3EUaCmGf/AF7hgCp4+twy5
         ojTnKFs+IThtT6XV8lGFRNxT0p9bI6dI7vf0YyHa/jTLV6wO2v+Jg/GKaz7xnz65Epvv
         FBzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9e4k/ZhEc+wPhzxd+x6ZYdKD66UGjnJ20c9f+cM+MRs=;
        fh=yFCUxzMIvTkcpnw81la0sOxX9rTFivUFLVZSNrdmZ08=;
        b=JjHg95iWZTIUNHEY2OMHR7F9G5FYhIF+ckC1qGR8Vt8wg0mZpDdsC6/2Q52LJ96n5w
         rjAisCJu09PVJlPPwGLh4YdvFNoiFdMvZsAblyR8HWxLPAWp4KfuB8cCQIF8mPg95RAG
         26ALYY2I4ZIMLgUGuZmPj7aPRkEoye8pRiTgKer7gYUs15J8uxpZEzw7cIxcEKDcFWcQ
         wXkfabsXcyJZsa+EYJMWKjtSEkFQ3ZqIRO0IRH44rSG2+U0QMyt3T/POs3BxRyElvtK+
         UjRISQPT1SAojH4cJLkYdTkePVLGStuhbjiN6bRaPzNq0BbuC2Z3JyLzGFhwrtbA+ofX
         F0Og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796936045; x=1797540845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9e4k/ZhEc+wPhzxd+x6ZYdKD66UGjnJ20c9f+cM+MRs=;
        b=LK/PA9z4jyJdIkddR7pxHiHKTdF6s20DKw6DcjDSOT9yIfurluIqlXjoQBWiRNxiEI
         hZD2W7whHm+Nyh2CnNKDy0dET02SFLmxDJqub2r6dGK3Hi3ml48cgfqm8SFhVdy0GaOw
         YkWxWyCzaSbvH5982+4vuZykYEtqETIoSQbiM2MoRGgAYZ94tWBlWebxSeSxEzm/aTUe
         u5GCC9xBn4QVpm3f3nTeZpIkbx80YrV3dXEz7szSIFIdf1zTvEuenZfmn/9MjGdTg4js
         kTkX6leUYtYUMgZixJ448e5hQ8s1ZVks/ccXgeJ+mZIWb6R8eH+sECPBH1Uq9+kc3RXq
         PdgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936045; x=1797540845;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9e4k/ZhEc+wPhzxd+x6ZYdKD66UGjnJ20c9f+cM+MRs=;
        b=UD1mhuD5itz5+YFd3/d/QAFPOmYcAW8k9w3abfc/8EU9OPCvvq5H4Q90AALYLzkyfk
         Dvc45nE2CZ3BlZi8lkQQep+c44ljAIw3wiAGz5a0gcQ6UJ+nayghHjjOkaLj5V/9WX9R
         631kvyQ4TKslt7K1MHgxwTlw62rin9pr0bxhdUI6sl5MSrAGK/g+v4ZwT+GYyg2ParMv
         A9L9b1iMJREksbaVFykCRBZmyfrovtl5NGIDWCRd4X+CPYwtmFf9P73shxwdA5jDLusx
         TacUMdB+SB91M7y1dESWx/ICih6ZtiM4yUFNUaWTYGCT+wcsXlkcaMeZ4mnlYrU4sZ5z
         vSrg==
X-Gm-Message-State: AB4q+uEhQvFBBbJucGum8wHxuKXhPG8fVPOTMGvLqPC91Fh+HTBP156O
	gss8phjqLIvFx2qj7M/uC+8BdjNsk4q6ESvi6M/xF2AXkAJu8aeEwG20XtC7UF20NsQ+uDeRS0o
	inZq5T65VcVdW9/2OLbuHIZtRIM0vFX8F9WZlKNB7
X-Gm-Gg: AZFdTZeI/0oWIhQwsqDH4sFf+xCFG/FLWuu4TczRK0VhjpMjua/7YTjVMzAWsaganc9
	1cJWxYiQGBONMGY9XVTni5xr9FdExdT46j7Rwjshwxnp1mzpwNcSf2/l84jKnpes4LuaFT3G68J
	yBq8ruQjPCgwDPskEEg6CWgU4Kz8Cfy5cc0rYX5FVF5VXYL/1Ua5Oh1LCJNv9ycLI7oqk0uGS5p
	gtmWyy+GLMyeP9vEGOP0ev+27EwaaoXYqN/C8mUhLFTGLzWoyRmdDHHgbW2xPBVK9IRV8lzPwg8
	G5LiI9g1vyb3Yv41jUIIV2LLsb+je5pLg18WfS+DGfDE555nB03jb9GQ8CPnVJgIwLmVuR1bhjc
	9D2e3CpfKhPSJ8vhaNDRIfhiQIwUeQmbk2T/iMVrb5Kze4B95W1Y4hCRJgITw14VmG/X4+U0yh+
	BgZ3Gl8vnUy50K5qmlbVfmFPxuFlio/OnlpEQWSVRGJ9gBsGGzCgR/fBpkW0/qJOUMJwnHqw==
X-Received: by 2002:a05:6402:20c3:10b0:6bc:ab23:6fc5 with SMTP id
 4fb4d7f45d1cf-6c17c753587mr7985a12.12.1796936044317; Thu, 10 Dec 2026
 12:54:04 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <31baf4e38865f9829479f9c3c55c83fc607e0547.1796769075.git.tavip@google.com>
In-Reply-To: <31baf4e38865f9829479f9c3c55c83fc607e0547.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:53:52 -0800
X-Gm-Features: Aa3M54pcTPm4VN_jtLzMG__eR_pes18LnE79O6CZ8B38upeyrHbVI6yXj8eLW4U
Message-ID: <CAHS8izM+vivbczGo1GPArBHJ39soM7R=c-QEzsDceazdFT-MnQ@mail.gmail.com>
Subject: Re: [PATCH net v3 6/8] tls: handle skb_copy_bits() errors in tls_strp
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed,  9 Dec 2026 03:07:01 +0000, Octavian Purdila wrote:
> @@ -425,9 +443,7 @@ static int tls_strp_read_copy(struct tls_strparser *s=
trp, bool qshort)
>       strp->anchor->data_len =3D 0;
>       strp->anchor->truesize =3D round_up(need_spc, PAGE_SIZE);
>
> -     tls_strp_read_copyin(strp);
> -
> -     return 0;
> +     return tls_strp_read_copyin(strp);
>  }

My superbot is alerting to what it thinks is a minor issue, please fix
in the next iteration, but this looks good. It's no longer adding
explicit readability checks, but handling failures from helpers.

Reviewed-by: Mina Almasry <almasrymina@google.com>

One small gap in `tls_strp_read_copy()` right above this hunk (around
line 437):

    shinfo->frag_list =3D NULL;

It replaces `strp->anchor`'s `frag_list` with freshly allocated readable
pages, but doesn't clear `strp->anchor->unreadable =3D 0;` (unlike
`tls_strp_skb_copy()` at line 69).

If `tls_strp_read_sock()` previously called `tls_strp_load_anchor_with_queu=
e()`
on an unreadable `first` skb =E2=80=94 `skb_copy_header(strp->anchor, first=
)` sets
`strp->anchor->unreadable =3D 1` =E2=80=94 and then fell back to `tls_strp_=
read_copy()`
(e.g. `inq < TLS_HEADER_SIZE`, `inq < strp->stm.full_len`, or
`!tls_strp_check_queue_ok()`), `strp->anchor` keeps that stale `unreadable =
=3D 1`.
Then `tls_rx_msg_size()` -> `skb_copy_bits()` (or `tls_decrypt_sw()` ->
`skb_to_sgvec()`) will falsely abort the connection with `-EFAULT` even
though `strp->anchor` only holds newly allocated readable pages.

Adding `strp->anchor->unreadable =3D 0;` next to `shinfo->frag_list =3D NUL=
L;`
fixes it. The rest of the `ERR_PTR` / error-propagation rework looks clean!
