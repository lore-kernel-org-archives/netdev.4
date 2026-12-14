Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288858;
	b=40NxYjyZedcFqNWWovaoVv1M+UO5JY4rJ25z19J5oFFFdwnrO6WwpYLiT2lwobZfSQM8
	 2KYeL/2QiKnYalniXKkKG1d0uoGLH+9+W8WsXEBJ60rKEFOHeWE8jQNtkDEKez7UUWqFf
	 JSViwouN+hqWrQKhL1g+NZfaTCFQOOSBu5LoWznKldTSumczAd/QlxfuTyrvcg0BIpmnl
	 /vcmECzfgQA+a7qHD0uf6i0rKHOvakTNdQ/f00WjsTqMbvgqaWxe38SX4ADfcZhO2/prJ
	 so8BYH+GouIayTX7RFfUUBc56wS48a8etyA9dBrqF41Ieekilh+aoIkgrlQ4cZ6Lx+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
	b=SpKKKWt9NvgXQS9qLGH0xsboXMgpLT8b2tcVguMhj/Jm3OdZdERuE6K7hhWVVIDooosZ
	 +qO1P+4hhsc6vAykFWxsUkRF6droejVH/CMBvwFcHXGDKoG8nlR47hq7xNKZ6+HUtjXsI
	 ivDyhP7rE+YlVZxI0lBX/4gEjmtsCrn93KxYAbw0HY5KR9R/a+u56BqldSLja4OguZ+Uu
	 NZzWTgzAF1hx9eQSf16jBR8FjLltvmo2WMGL0aKFXyFxPB8nGtfh0N5YlqNuxIkWP5Lq0
	 TVxU/Ml8LovcqCCVno0jgCi8KTeC0bO9TiXaSSossXNPSYp8tHBX9JKJSyetgmV+yoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvG6g6GC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BCA606A31F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 22:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvG6g6GC
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso50931f8f.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288855; cv=none;
        d=google.com; s=arc-20260327;
        b=AIV/0jiL7EQ3pD7EH6C1eec7PcDTu9AXXqL95YGTK7yVxunnjtyCGZy/s6eoG2O5BA
         cf7QqbbkCacPsAPDQJZhbXZm5RGPctMXUX95HMhFbk5RrY9lQjtw2Z9DSM34uQjcjxcc
         io3linjqIRymK5JMCCm6iEr1e2Mmy4YD5LDXy+iecJD4od0AtNMtqFlDHDNVziRcoiiU
         wbLg+Rf7W1E3sOKZ2OkIzuvXXw/5nE5ftO24Z+eo67L+MLs0w2dhs2KtCZtcRKNjUOxS
         sGJeK6I6XOAjL9I25HuEP5Bks9AKuf6VJiAVA/g+0/JaAuE9rA1eSjG6DsgddocrqFWD
         UoWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
        fh=aFCS9tS3FFGC8IY1h05aXLqzYF0AcLOAHLmWj8p148Y=;
        b=eAR3FcgwCXW38B2+967FbAMPmUo880lSF8yew3sdAY63x5a9c9ZjWAOIF41xuqO0uJ
         8NBJ4BRmmFB9Ylt5QsC7+PkdmjZs92+pNIqA3wVLCPf4rerEBipAirXBG91PmLxwjZR/
         fzhJIbXkEXBHTo+KrmUooAcaIG9nqnAQ6S3RZHh1MZaN0rL8pO3OegNrUHUR57kH2Sr1
         bYlZqq9noP9vEREfne/HfQ/jto1FXstZ3GABJERoaLTYUp7PzHIDRV/odFJ2wwWlEzRe
         vWaA850ha7TF9+1HluUxBfw81HzHYfFYwyvdr4JLsLP+8KAYFNlC7ARG/3T0d6rhFFXs
         kKXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288855; x=1797893655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
        b=JvG6g6GCEC8kp5cxd3Kz/ikcVzSkBtb9oF2pmu5AErgk19TfUiwD7GI200S8k5FDgh
         PtTRfdp7WXdD/C+YpQkHx1BYhsQjN5eCb5ApEA7bnqQIKhcHrAcluMP9YTUWO7UBw46a
         lC9VuXzpmoOV6WMLNHxQSz8+0Tt0fZgVra88bpfzWSUqO2AsNxSuviwiF2tfqNAEsojr
         fEjwZewQloW0k6GJfrCVz56TzmCLF6S7olFPSRvpQUBbkPZWaxDoreD2UgeKfSBzhM1u
         dCQAz0kX7IfZHs5mEzXCIIjA1qW6Uqu/Q7aIWmAQ8Mg5qUtwTvy3JwaNPLYAGJa7GdKZ
         BjJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288855; x=1797893655;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
        b=ze28NCxYW/n6P8YV1l+nAhTusu7jZ1DDIQUghXLU09Hsh8SV1I/Qf5OMjZ8BdZu+U6
         uOMxi4SOypPkROk+hzNYe3i0BPDUFPFW7U99dkpazoJD+PsxgIvk0fWGYLFGXczG8faB
         6OA3/G7q3ayr3CagEfs8yQSQMhk4A3iodNln7J9itFLAE0KjNkM/X2xkLTEchQRaNpgY
         S51iQJfQa14Fd14nWGisZURHXVYHcpneC0AZ0osmyHnnlU8S9UcYM5m3Ee2bI/wASURy
         AP4XHUjH09G4IPa2sZQ6gHJhG4B14scB7AFr6zvOpmCY0dGwqCbqCJRAd/qvKCaSQh//
         RPmg==
X-Forwarded-Encrypted: i=1; AL+hErHxzVMiLSTTqUqHtef9QqfGP0pXKjc2akzuXJTdWqa5ALxDktl8xQH1OXCEtuylgmy5UdDnqr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ0lW9ojWaO0XOktXSVEUMPWu9vP9pgjSCccotpRNnJ9YeGYNj
	Jqi7MdHzOqp2AKfnPH1oR3dPA7vbWp8x+jOXmFXPhqhq3B7isqTIobvjRq0E+DreJNtmpdKg7q2
	mqZoBuqkbpFSY7DeVH7zmPZRfK8pEZ7+g28T8fCwl
X-Gm-Gg: AZFdTZc9tduoxMVQmVrw90FKX0rLmilP1xlPIxTkLluVgUPV5P5Xny72jqJdBcfy6z9
	JtKAJ4yPKVT6WibvY3zhvFSIszvjansZDAnfog3lHDsrUnjDNowyk6jI3u8yBG+9p5QMBADvPGY
	QjrvRGuQWtY14zRVkWRS50Zee+o6x03ilpk96ngEzuqNU3KGJiSAOABwUCm1Fnoq3f2Abe6EtTC
	g0jjeTPT2m+/6Bzzpe80XiXibfjlm3DHEfLf4ArTR8kZl3c+mNt/8/5SajgPLK2Ui6o8nN6hHIB
	1OihvFCDIpM0mWSPxHT8voVp59hT00qZbwQLaydUgM47Ff1+oubQ+88WFcBFLp67NHQlV2nU795
	+7J+VvEPFQmHvI5PNnqNHph8yNV5BsjdUQSJuf5TBB0I58Hbeuig/CUuyRx7aRH4J3EVS5Wei7j
	zvA4lTXPMX9i/Mo5ExX+qOkAqtdeIdrs6bH7rWO51mjGzyfrPa7+u7wJ8=
X-Received: by 2002:a05:6000:22c9:b0:4a6:4f35:336b with SMTP id
 ffacd0b85a97d-4e921f24cdfmr247047f8f.5.1797288855131; Mon, 14 Dec 2026
 14:54:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213001621.353-1-kylesonfon@gmail.com> <8f21e385-6aef-4177-8020-e69844b992f1@lunn.ch>
In-Reply-To: <8f21e385-6aef-4177-8020-e69844b992f1@lunn.ch>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 14 Dec 2026 23:54:02 +0100
X-Gm-Features: Aa3M54rvMzv1pgliM-Kxt0O4k6_uc16LOvma5HKOXOjMhK1Xsi0OCk3Ip2qEyJQ
Message-ID: <CAH5fLgh4KLsRCXBZmgQbfbuJtStThjVDag3fFyi6oLOProrF3w@mail.gmail.com>
Subject: Re: [PATCH net-next] rust: net: phy: mark trivial C wrappers as inline
To: Andrew Lunn <andrew@lunn.ch>
Cc: Kyle Stanfield <kylesonfon@gmail.com>, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
	netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	Trevor Gross <tmgross@umich.edu>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:04=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote=
:
>
> On Sat, Dec 12, 2026 at 04:16:21PM -0800, Kyle Stanfield wrote:
> > When building with CONFIG_RUST_PHYLIB_ABSTRACTIONS=3Dy, the following
> > trivial C wrapper functions in phy.rs and phy/reg.rs are emitted in
> > vmlinux:
> >
> >   T <kernel::net::phy::Device>::read_paged
> >   T <kernel::net::phy::Device>::resolve_aneg_linkmode
> >   T <kernel::net::phy::Device>::genphy_soft_reset
> >   T <kernel::net::phy::Device>::init_hw
> >   T <kernel::net::phy::Device>::start_aneg
> >   T <kernel::net::phy::Device>::genphy_resume
> >   T <kernel::net::phy::Device>::genphy_suspend
> >   T <kernel::net::phy::Device>::genphy_update_link
> >   T <kernel::net::phy::Device>::genphy_read_lpa
> >   T <kernel::net::phy::Device>::genphy_read_abilities
> >   T <kernel::net::phy::Registration as core::ops::drop::Drop>::drop
> >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::re=
ad
> >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::wr=
ite
> >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::re=
ad_status
> >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::re=
ad
> >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::wr=
ite
> >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::re=
ad_status
> >
> > These methods are simple wrappers around C phylib / mdiobus functions.
> > Mark them #[inline] so callers invoke the C function directly.
> >
> > After this change, none of these symbols are emitted when running
> > `nm vmlinux | grep ' _R' | rustfilt | grep 'net::phy'`.
> >
> > Suggested-by: Alice Ryhl <aliceryhl@google.com>
> > Link: https://github.com/Rust-for-Linux/linux/issues/1145
> > Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
>
> I don't know much about the Rust compiler, but for a C compiler, it is
> considered bad practice to mark functions as inline, since it takes
> the choice away from the compiler, and the compiler is generally
> better at deciding than a human.
>
> Could this cause us problems in the future when the Rust compiler gets
> better at inlining?

The reason it matters here is because the symbol's user is in another
compilation unit.

The symbols absolutely can and do get inlined without #[inline], but
without the annotation, Rust creates the symbols *just in case* a
downstream kernel module wants to call it without inlining.

As an analogy to C, this is more like choosing whether the function
should be a `static inline` function in a header file, or whether it
should have a forward declaration and be defined in a .c file.

Alice
