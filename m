Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798093388;
	b=ET/lac/YpYiL5XcWRq1YgHfK3RPykMgY+DoBDZ9FfSYfw+Bl30/+lX/EEMBn9cLGfkIm
	 l4oAkjR0MEt0ZaGnI1n+Jeq8k9dYOKtUgzOpLwgsA9aiwBbPOqETkVqWVpvWjOmVyznB6
	 RcnhbfE8zbPyq8s8DzFL0r6LS40md3Q7yBEuF+4/i2bLIXMA7F4tVa9WKjMyceiDSpUHK
	 10YPKmHX1Jc30JqCRhw4OMCww/n//J/xpGFvdeygjXy0L2DkmQuhXw9tvW1dK3+I7RpJk
	 Zrt2ByQPq/NFiUGly02HKt66Zxl48Y8eFS33+DaU0Nj5LsYCeqQ8XWQbTpU1Z/lntmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
	b=Shw+eJwr0tHp59bpvE5IsM6YWDGvtt3HUH4Ow/KQCxAs7YsYmPust+5/xLTM1FaOtZEf
	 YRl1dqcFhFCXtCbFhFrdT2yqH+k9bjjmYr6lInvIGXuIASIrao7ggriqBjo4xX0JoKO1j
	 dA8b0oYUxtEQNg+iWVjSrWZS4F0wzg4qGQdLZ5UXqL8mXFkEYVez9fBOOGRMKGjBizfk5
	 o98s0NP2Va5Bl3kyhYa0MyNFR1cJHo89WR9KeC7zySpn5Emc9qM5oKBM7Q2S0sILEypTd
	 8Z5dQjXyEzm16jKyKi9x+SegBenh65z/D7Z6yDOv/rK5OCUheAkGad4Bvoqph7QbGnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYht+zHo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68369606A333
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68369606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYht+zHo
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so2782832a12.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:23:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798093387; cv=none;
        d=google.com; s=arc-20260327;
        b=DSxYqd9+5jkWA6hDeijvwDl1i2rYNF5nLLVe12z8RjRAugnav5d3g0tip9B80nD0AT
         B60//7YfOmmhg8DwEMq365A0jI0Fu4ttt7Tsz9HGMgTTJRq1Huxi9RB6x3H5VUvrVNw3
         /knsFJ7uvU+CD+zhm9jApRFC4uO12jBy8EEuAEhjygOS1wCMezdoTRfVDMTQ1S5w8FA9
         P7Xj6Fdvd4FV0X0uLCGorWKKPC5iXnfJa14yZTP2zTemW+/qJm3vBWOGG2jjynj8KMGX
         Dm9xpxARYu3nJObQMtN5uDXRa1yMv5l/lJSLBBltD3wswrDeZfBVjQ/zQJfQcomypMqD
         X7+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
        fh=8l+eXHOESpMZZArIrkMPu6L2YtBKCcGqpGZmdKcbDzM=;
        b=kuLTLrZIyVwcY2YqQxLccpjmG8Cvet1oRSe5WeUwtw1Hzc9M4/kHpKm/9ezIExLBgh
         Y2ZXVy5/OD8MNqtG0TWzIWEHN6r3FFBNmM/lvT5CExWor7UXPpnbsHgADxA/y0NRRo+P
         Q7bwYR3QVmy5psgAYhNcqHh35Zvj1oSh+GYw+dQjWFJb05lRa0Q+f6Qy1hg1ZqhaNxji
         Dsap6RBBiygLouMVrROcSAZHXLtNTB7IdhuMoCbLMoFU+pzM55UxMNhJ3Xmuay2LkObL
         0YhT8hGLT6jk+u1D4dINgM7VsrI/iooT13ENKNwRSyba05cuQIn4njrFlz2uKY5XJSK5
         BLAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093387; x=1798698187; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
        b=lYht+zHoQElEl/3LnkllGelCfanwc5+EbBRh0lHdwJeonF5nfIfqo0FHXp/vGSAoUs
         NqSKh1sJYQGle/Xahjqyzin7V8NfBt8G+N7xHKt6fPclb3mQ69Fu/y9Jz2B776v93hey
         SClRh1uHhctxszyPJT0ldTgppNftrvpCdJkVNDgZCO/SSfXr2FV9kGWknM1GoSYu71KI
         9ZyS8wIE9bfKv5iOt0vJA7ElhYwAOxti/bOFAeSo/WEBh5uC7OrCz3ucel8vYWIAJldU
         TpAu+Jy/WIF+VbaMDZ270CSWpciJuqKi/pb9p4RPG5+zhTdI+qy23XnSHTgUrKEKF6Mf
         M6LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093387; x=1798698187;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
        b=A9cQWFLMvgmKc+1nhgSNtMFboRpj2Z76XY/dgC7pKcP+WVhu4GSGRGdqO3tli5oh2L
         of0VuWzyNxPkU5Kh1l8svuuKFytCH2grfev/MHw6i0pRnJ0cuonaVBCHOoQYZQdqVjZS
         CYdc7zHdTYS4sAgIGjkwNl0R5clfu5TO0gjMf5vSBvVmD9PD3uBErWUi3Og+8sB9SyS5
         4aQU3aT+jLoHJJ43+zLZQjVSLcIMwpBeWkjCXOWc6ow5GN5gaRo+KuWn0aZfIXvR71sd
         Oh47HoG0aRGuV3meO9e7oJSXtPfQtsnp9dKCgPsKe7tvf/SCmMauXQ+8bZ7VnjGXI/Sj
         t/2A==
X-Gm-Message-State: AB4q+uGSKjUHLF/47aBRJcFDKUenajwVLgqQshUg7Xxke9yIZYAFmCTl
	Ml4F67GJ88zitdihdF+vphJm0dmXnPSPa70v+MJM6GapS9Nbr8VCC6cQD5/x/pjz7w+mIJYj09u
	PZh98gOpYYkcnyE94IzEtAUCmjNrbonE=
X-Gm-Gg: AZFdTZfYXsa+TJ/yGdJGeMOabNhwq6NYRkrFWwcMQg8oU4Pt+BPwxwy79zu23OpavMb
	0xOjW4XL6m9plDOu9hLvdTIMWbkrlZR+OUirbYIahdv9RjN9IUsSIhAwJ3MgBntt9Q4Y2a11juY
	Qn4u6rLuQw8r6vgt7bjT4TsgwlI0loc3Ome398O/dqtV2ufyNlhdVxl0FMZMoo1Lix18L2GCl9a
	vqZQ3t3FK7YcRMh8/yyyNHHnshCmKCGxNK5Q4n7fC75jnewSFvm/ZcnbVK78nMDIm2m7yduXa+X
	k54oOYRCqlIyMAYhUeghaDVfRDvoXRD39XR49ELXrz3Gob2PgoY7iVUbOidhC8eDicYL/bPRjkE
	9u/59T3RSgH/EwloU6HD7YvRQbc66PIjDYldaNvSVaK2NRTO0W9siuzYPMiQ36vBtyR+PjY5Se3
	viZ6NJUjjj+THW26U=
X-Received: by 2002:a05:6402:444b:b0:6b7:f00e:5e56 with SMTP id
 4fb4d7f45d1cf-6d2fce4bbfamr4632684a12.1.1798093386483; Wed, 23 Dec 2026
 22:23:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223083546.248970-1-quynhanhhh75@gmail.com>
 <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
 <179807665242.3287.1563798380342894016@kernel.org>
In-Reply-To: <179807665242.3287.1563798380342894016@kernel.org>
From: Anh Quynh <quynhanhhh75@gmail.com>
Date: Thu, 24 Dec 2026 13:22:54 +0700
X-Gm-Features: Aa3M54rp0UAen9nSKoM66sAd-bum8u0hEMXTidhcBzUVG3m1qfDWQ39_ocDVasI
Message-ID: <CAOzJNUQKhFYx-za6ajororvyRUxrF9Q+yUPWb=WB4M18vodOGg@mail.gmail.com>
Subject: Re: [PATCH net 1/2] virtio_net: validate the device-stats reply
 before parsing it
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, mst@redhat.com, jasowang@redhat.com, 
	xuanzhuo@linux.alibaba.com, eperezma@redhat.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	gregkh@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the feedback. Here is the missing information regarding
this patch series:

1. Discovery: The issues were found via manual code inspection of the
virtio-net hardware stats parsing logic in drivers/net/virtio_net.c.

2. Reproduction: Yes, both issues have been verified and triggered
locally using a standalone userspace reproducer extracted from
__virtnet_get_hw_stats() / virtnet_fill_stats() compiled with
AddressSanitizer (-fsanitize=3Daddress).

Specifically, malformed device replies trigger:
- Case 1 (hdr->size =3D=3D 0): An infinite loop in the parsing loop (`for
(p =3D reply; p - reply < res_size; p +=3D hdr->size)`) because `p` never
advances.
- Case 2 (out-of-range vq_index): Out-of-bounds heap write in
`virtnet_fill_stats()` when calculating the offset for `data[]`.

Relevant ASan trace from the reproducer (e.g., vq_index =3D 0x0005 with
curr_queue_pairs =3D 2):

=3D=3D2077=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address 0x=
5160000002d8
WRITE of size 8 at 0x5160000002d8 thread T0
    #0 in virtnet_fill_stats (poc-virtio-net-stats.c:279)
    #1 in __virtnet_get_hw_stats (poc-virtio-net-stats.c:298)

0x5160000002d8 is located 32 bytes after 568-byte region
[0x516000000080,0x5160000002b8)
SUMMARY: AddressSanitizer: heap-buffer-overflow in virtnet_fill_stats

I will make sure to include these details in the commit messages if a
v2 is needed.

Best regards,
Quynh Anh

V=C3=A0o Th=E1=BB=A9 5, 24 thg 12, 2026 va=CC=80o lu=CC=81c 08:44
<netdev-bot+sinfo@kernel.org> =C4=91=C3=A3 vi=E1=BA=BFt:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
