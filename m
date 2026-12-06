Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565390;
	b=JEluf83NwPUW0bn/bfZOzVZOM1dyTAKK14aX+Tvq9cgUj92YqvbCpWbWrFeMuOwaci90
	 /kIFA4qXNVujZf7MAhnXz7VHUamIC5a1t5yRFUmSBC6FC+onV5UPSqjbkHXNJhkGjZuIG
	 kilZbztdzg7gqJh8hlyk4O5JqP+oQ78Z+Gfzm1KF1NrUymXbQzIuSwGoGTbU6TD7dZTzA
	 3MuBbGKJ0DMSoiRhPYlpUYmpya2n8XvW0nx7HtW0RNO599ZmpXIDR4UImeA5ICIvo/8zA
	 LqStydUlMI8As4CQ2GS/N5ow2rKByVlF45GFa7kCBaR6Ggl3kz8SMOURQeIeeEhkiSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
	b=NFPdn6DbsjcnW1JwdhqYz7k0UmAJuc8CaKL9ldvzb9WlHLOcdqcnr4d4gFEU+69ZEcmd
	 PcmHH35C6NmKDE8LrkyeUguqHa+lZfEcjxRFxG05Txjm1tXSmu/hHZiMjQNEAgWEbGanL
	 jcqp7RHw8Ahm4giQR9LEOmbG27bQy3ytJGiojMzUNj927nsX4VEoGfSiDpk2XFctBmg6S
	 TaP3BGOhczgDhHhUlIaafKpUj+2QOCIlV3ibz3svA8/EFuvZntrqTxrHXxggzHMZGlZjZ
	 RU7QiDyb1gLYVBStTaT7Qz+B+aNf9K0JdoEYNnknf8nM9aCrOItm3/E4vkMcTs0IsaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Z8JwArI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5625C606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 13:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5625C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Z8JwArI
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8629ef8613aso975011a34.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 05:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565389; cv=none;
        d=google.com; s=arc-20260327;
        b=oLlpmVB119XYs9ujTFKYN6+gb7EhIHgaMWmCu31zHZW8ntv6A6QPyX4N14ViAbWvpJ
         /XYrj2YWiUEKCUHR1QCDU4c8EkB6a1kzI5H9IQ6F0+A9j+q+UvcJDEqyKYjYWLB92YcA
         b8NN6nqh2/W1Y1q/40/sFRcTw7yURPB+Cax14l6zQ7NdrarH5x7viPZcfMZBD4gyhcsU
         ggSK7PZ3zA3V3mB9UqFFndsQscRfwUOIgG4CyZzDg+KHj7690VYiLwcpSRO6tPuzOJ0n
         3z8fT2kdvHv0o1/+Zrwqo0DIZTi3qReZDE/SBVtnuSgUD0EyJrLFjSrnHb/bvHCQyYXX
         sz8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
        fh=QQXcs2vAPSn16dpggrZRakuodC6pFFtWX5efp26wccc=;
        b=HgpamfZ5OULt3MiyQpUNzCae0SXMhHbHaV07EItbrj2iHuJA+FOCEKiqRMHUV1As6X
         8816YuFeFdmTXycyDbFI0QCqTeEfFOvPb4v8Hx4JbBzq7jo5GjQ8XjgwXx1zMEZPuvru
         HtHiNDWrcbntssH/DzWunIIr/j1m+0KhsI17UvhMXIXdXRyTBfCkSAayoRfmo0OV2BhZ
         ZdBBKP5plU48ERcwtUX9X/d+1aW2LgbpSgP2PAEm3fVlKrWrZTCq0pZ4z0ErMnOMPUFF
         Pr6st0VY6CHugFghFd8wttZswiFMCUTrJyyyL4gCcmYPYWgSpLyIIUfvqbei9xRwvmPx
         gdXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565389; x=1797170189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
        b=0Z8JwArI6UexZyRI3UiUZUD5QqnRdGD2ohXo7QgN+0vk4SGmnjopJgCs6LoynZlFzX
         iwYYF2RnbM8GevOVubCQwH2cOo6ipizpwbWNVhB4P0o7qcYYQu6MufChpEnFoLp86hFd
         EsnPZ1Pdieyf5gf9UShmKbkBwPAHyKPNrYpS3BQZN5NgMeKvxN4wwgcfV/vPAYRZip3b
         pkdVpSXgiuVzEzVAXBFPJ3Zjx1XGQCvIVyW/zhJLLpy04I+qQsJmsCpKHNXSVPaKA6F/
         fdGRMxwsNzzX0hhu/P3urT+1KTVobVk5btQ1tPPozcSX+cL+KxsGVEI3WeiNX5Ux238e
         buwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565389; x=1797170189;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
        b=aRruzGAOBL+Itq/jsDI+T+wrK5Pv3DFsHK01opOQ6grxykw7C8nvMTHnvDqr1dd3Ef
         0GaSybHMILhAw7BKy7/MV8wu93KVctnsHTN05gNxbOc1bSID47PtIVwDWGGj+4XQpSLT
         2rFsg7xD6lKTdJrKVCd0rdVMYPHb+SXf0spn0bdE+24KtjCeegcg/oC1s0TdAzNCxwul
         hz+cQOtqq1iRa3GkFmOVuCa4Y+3Zpg3W8/SfK13CK82fMEBr/QDtV4UhoXbtGwEnKMYV
         gckDgbWUnUZJwZfPHZ5Qx9ifB0KpG1UUNj2AnRuNPYWXN/QJwGSPAqdkBVwwasXJVlwV
         qjqw==
X-Forwarded-Encrypted: i=1; AL+hErG49We/6xqG90W3bmLiNW/1lvQ/5q7NGBUm84e/cEzmulWuGMwR8YOu5/a6VtAeR2+mRzks9hs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8e9n4/Lr9GqPDay1mBDf09+G6DHCujRQihvWqB40afUP3UHpoK
	5BnY261A+AsLq55B0pkQ5RhJyPtDZHNKJ2jMDdLS7VF95oDLAKvvCpNYq6/e+2DakohUsotPM+f
	Ntd0c2oaEk3Z0FCD+r3aEUVcJEzbnADzLX+rC
X-Gm-Gg: AZFdTZesyJ/vhR/32sVWF3zRJyLowR/aXL+1KeL5KxkrEkzUV8QTkzxTpiuRUZF5fqA
	3wZrstAPnH6xzaEpeCgQkSqhR76G9wGDdXYsJTt5VSzyfNwv5wBCBE4eouBM62Tu+siG412VtG3
	tvO62CeJJJ3wc8MlWaUH/tsuiNkrms3oq8NP5yOVlj9e6P/zWmodXrV6im6pDx8+47eE63enSt+
	shT1EH/q7KrGNqH6rc05UxeCEDwAyLjES4+7RqdcXIZ0iXUbKCUbdzVYqEPy0UCFi3G0ysAkQHB
	wPO3ywG0c/AHO0wU0h66GB/+qCoQZRMdADm3DssG0Lp5Lmbek3Q4wrNNHq85jck1zdp74ll2dzp
	Fpw8KeTiOsQWiko7+a6YP1LARq3w1N+XAqBdu4EFalgtOC67+VG43j9T09A9ZXl0fKTQWn6RqRC
	DfYxckZKC+aAWLwTCr4n8yDD4FqC8CU8a0k9EmcP5EYPJxOBYaOEcuTfrH
X-Received: by 2002:a05:6830:2683:b0:80b:6f52:3629 with SMTP id
 46e09a7af769-863f891c5fdmr7973021a34.1.1796565389272; Sun, 06 Dec 2026
 05:56:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-exp-phy-rs-maybelocked-v4-0-16f9a10bb579@gmail.com>
 <20261126-exp-phy-rs-maybelocked-v4-2-16f9a10bb579@gmail.com> <20261130.185431.878720321458571811.tomo@flapping.org>
In-Reply-To: <20261130.185431.878720321458571811.tomo@flapping.org>
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Sun, 6 Dec 2026 22:56:17 +0900
X-Gm-Features: Aa3M54qZMjeZuozwhmwN1Tq6p2x-by8hvN0JcOGl4Pe2WLhsaZeOjT0C5O1_H3A
Message-ID: <CAGAB6641jTt-M4tQLHweGge69kq3urAehKJwwQn2QcXUWOCxog@mail.gmail.com>
Subject: Re: [PATCH net-next v4 2/2] rust: net: phy: pass &Device to suspend,
 read_mmd and write_mmd
To: FUJITA Tomonori <tomo@flapping.org>
Cc: fujita.tomonori@gmail.com, tmgross@umich.edu, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	aliceryhl@google.com, dakr@kernel.org, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, andrew@lunn.ch, 
	hkallweit1@gmail.com, linux@armlinux.org.uk, netdev@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:54=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> On Thu, 26 Nov 2026 23:08:33 +0900
> SeungJong Ha <engineer.jjhama@gmail.com> wrote:
>
> >      /// Overrides the default MMD read function for reading a MMD regi=
ster.
> > -    fn read_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16) -> Resul=
t<u16> {
> > +    ///
> > +    /// PHYLIB calls this with the MDIO bus lock held, so calling [`De=
vice::read`] or
> > +    /// [`Device::write`] here deadlocks.
>
> As sashiko pointed out, genphy_suspend() also takes the MDIO bus lock.
> Maybe say "methods that take the MDIO bus lock" instead of listing
> them.
>
> > +    fn read_mmd(_dev: &Device, _devnum: u8, _regnum: u16) -> Result<u1=
6> {
> >          build_error!(VTABLE_DEFAULT_ERROR)
> >      }
> >
> >      /// Overrides the default MMD write function for writing a MMD reg=
ister.
> > -    fn write_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16, _val: u=
16) -> Result {
> > +    ///
> > +    /// PHYLIB calls this with the MDIO bus lock held, so calling [`De=
vice::read`] or
> > +    /// [`Device::write`] here deadlocks.
>
> Ditto.

Agreed, I'll fix everything you advised in v5.

Best Regards,
SeungJong
