Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732513;
	b=Uor5C/n41F9kGekFzkbQX8oGStc0lJ0NPx9EJqo4F59MvIH3Nn8ComfdxCe5P5GTmoqK
	 wEfhXsZdxt65T76iqisxE1i+uMxDTynFyw7B7U6wotDvEVQHidhnxignuumYqWo+gtQBw
	 HUMpiHx4EmhR4BrMBn6eu6jJ4YsfuKqVafY0AA9CKA0ASghdICL+K0gscbqQ69sI6AKLA
	 hEDjqwbBs6NmQ4/J5AfM8ysZy3MmJU0nshxh9VKzFSCidhH8kvSnhdOA6v72UkNoXvMUb
	 hbXXuKclM2448ksAr+68z5u1N3Zgu8UJ6CJyGqBfXZQlDM9a4j5pQdUPBjMeEJctyoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=qFqLLXxnFCqEQm2NY/LO8ciPe30SFsRD0bAiTJ4pqIw=;
	b=1qthx/6oo4h03PwSiluccsusc/+ZuysLzdP1GPegVhUE+8rr6r3e2PsLeHc98UdjkLPQ
	 8PzEp0E/bO/pb/kd6Pi4IAJ+gT6vCkX2VK7Cn1jbi3c++9XlkLx4WO9lyw6H/ThyemGJC
	 D5ubiN2M2pl9H06JVQ6eiye2hL9krhNPbr+I4DTFOAbkX0+9Cfk469XIyS3Iu4wrJ2I/g
	 aruWJVg9iuD1MAyogZ8PsCm5SPPBO0ca9E85WZO4j6mYTiIVVoOhnpxVhy5NgVeQq4pUs
	 26XrKwvHLyqwYKEq2dm376gpWk1eDVHzX7Hnd1CdLDcGH40TaTRIjUpkxYSNQOJ8h4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="dHpws/m8";
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D29B606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D29B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dHpws/m8
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so1089976685a.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797732511; x=1798337311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qFqLLXxnFCqEQm2NY/LO8ciPe30SFsRD0bAiTJ4pqIw=;
        b=dHpws/m8DvLRsmMEk4Z/qN/u22wGSj13eGiU+AMZzjhXLVXfPgmhDFf8y9QeyUtQvx
         iQeeikGbbVGd+1xVtZCkoT43edvJF33YgUfcQate4RB0ItPG0EYC0tLPduGgd/QtgPHA
         AFp0cYuihs5LzD5csHiLVw+z41v2g8qjzSmBGnDu96vhct95pfGIgSsBHmL6hU42/7eV
         eiPZtKnCuOVY+k+U98k4f86qT+e0bSMtEiye64hJHXp8NAN4Jz9R4uAJZ/ciI3SyQEdY
         /O/tDn+llNTCmd7l242fbAxccjHYq3153XTtul8jGA889tv+70AWON7+/VD/AhuyhHnZ
         7PiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797732511; x=1798337311;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qFqLLXxnFCqEQm2NY/LO8ciPe30SFsRD0bAiTJ4pqIw=;
        b=aH8Cm3jtMJGVcLExSnt9sjATx9nxYsL76O6G9oopppoFt0NE9KUNAK8v6Wp8CeT11J
         kyA+jmkY3excGLJSF0mcK4nZze11NSZl7n3Vst9OnyMcpNs5th6WSDH8gtyoqFg6Bx4b
         Kw+JjD6niWSVLBGBf17StluWDYN11sruRe8CrDq8rqQSCgDgZu6jC+MwFRJhJaRlXueL
         zepgtv9iwWgyxc+orY/MYQO7Q28TYSSI7okRU+mgONnlIh+5il6LsaY7S6ix/w6j0AXW
         h6NazauIzRvMe8+fwJBXOorSQMvl/XLKzbbh16BmX4Zhy3/Kj++6yYXios/Xhc3WdYQ+
         yUBg==
X-Gm-Message-State: AB4q+uHB9G2tzH01eHmlYLfYEir0uP0T58BmBb0YbUIFqQlFi5a1ksWY
	no4YtCMO6If65ABzsUcyGxcNqR7aNncfAP4ZxfVqu7+EQxUcR2AtYBGAi//eMomUwp78Kvinw13
	0JJy2LSPTvQ==
X-Received: from qknsg27.prod.google.com ([2002:a05:620a:935b:b0:949:b6e4:de0e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:c42:b0:94d:713:da52
 with SMTP id af79cd13be357-9520abf4d85mr485426985a.17.1797732511185; Sat, 19
 Dec 2026 18:08:31 -0800 (PST)
Date: Sat, 19 Dec 2026 21:08:30 -0500
In-Reply-To: <20261217065700.3594950-1-wangxiaolei01@kaihong.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217065700.3594950-1-wangxiaolei01@kaihong.com>
Message-ID: <willemb.2585ae1eb5831@google.com>
Subject: Re: [PATCH net-next] net: net_test: align frag_list member buffers in gso_test
From: Willem de Bruijn <willemb@google.com>
To: Xiaolei Wang <wangxiaolei01@kaihong.com>, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	almasrymina@google.com, josef@bacik.io, arnd@arndb.de, wang.zhan@smartx.com, 
	nilayvaish@google.com, daniel@iogearbox.net, fw@strlen.de
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Xiaolei Wang wrote:
> where frag_size is the member's logical length.  The non-uniform layout

Oddly truncated first sentence? Or continuation from the subject line.
Please reword when respinning.

> uses 1 and 2 byte members, so build_skb() ends up with skb->end =3D=3D 1 =
and
> skb_shinfo() pointing at page + 1.  The skb_shared_info is then not
> naturally aligned.
>=20
> That is normally harmless, since build_skb() only does a memset() and an
> atomic_set() on it, both plain accesses.  But with SG enabled
> skb_segment() clones such a frag_list member, and __skb_clone() does
> atomic_inc(&skb_shinfo(skb)->dataref).  On arm64 the LSE atomic needs a
> 4-byte aligned address:
>=20
>     Unable to handle kernel paging request at virtual address
>     ESR =3D 0x96000021
>     FSC =3D 0x21: alignment fault
>     pc : __skb_clone+0x4f0/0x6e0
>     Call trace:
>      __skb_clone
>      skb_clone
>      skb_segment
>      gso_test_func
>=20
> Request an aligned data area, keeping the logical length unchanged:

Dangling colon after unchanged: text removed?

> Tested on arm64 and qemu x86_64: all gso_test_func
> cases pass, no oops on arm64.
>=20
> Fixes: 4688ecb1385f ("net: expand skb_segment unit test with frag_list co=
verage")

When respinning, keep in net-next and can then drop the Fixes tag, thanks.

> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> ---
>  net/core/net_test.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 80b41a2b6d7f..6985c110ef02 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c
> @@ -429,7 +429,7 @@ static void gso_test_func(struct kunit *test)
>  				page =3D alloc_page(GFP_KERNEL);
>  				KUNIT_ASSERT_NOT_NULL(test, page);
>  				frag_skb =3D build_skb(page_address(page),
> -						     frag_size + shinfo_size);
> +						     SKB_DATA_ALIGN(frag_size) + shinfo_size);

The head skb build_skb() call at line 391 has the exact same alignment bug:
sizeof(hdr) is 9 (including NUL), so sizeof(hdr) + tcase->linear_len is 9,
17, 1009, 1509, 2009, or 2010, leaving skb_shinfo(skb) misaligned on every
head skb in gso_test_func().

Please fix both in the same patch.

Because both sites allocate a full page via alloc_page(GFP_KERNEL), passing
PAGE_SIZE directly =E2=80=94 build_skb(page_address(page), PAGE_SIZE), matc=
hing the
other build_skb() calls in net/core/net_test.c =E2=80=94 aligns skb_shinfo(=
) for both
sites, reflects the real page allocation in truesize, and lets you remove t=
he
local shinfo_size variable. (Alternatively, use SKB_HEAD_ALIGN() at both
sites.)

pw-bot: cr
