Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124787;
	b=xAZdsIJMzI2VcpryJzMaVylPFV45Z6YSMjhN7AwIzRnNtQfCPuUHTSKGPmuHmX5Z3r5r
	 DzylIg2AJAE+wjVEbxq3iR4YGA/TgaenW8fmjeXSFtd1xUAzrQgy88Y3hCa851LP2SuB5
	 wz/JjRQXkV0QGl+E5jRJIv51nFDPKwSjvJWQVk9WcNH/fVt/cR6x2EkMJlmLQycLOyd+N
	 9rzefpXNlFg2aOth0V3Zryqk0wX2MCilrh4TMQo12PykLZizMQBGDYnO5qs/cZBvBCsqM
	 ZJbWn5EpV3bX4ABSsmo+EzCiVN2S+v8TDrXdOOxPB/zizlQ7dZ0dNoP2GnXCUJZt2Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ix+9t/+mlx/4U0cvJJRWfwXt1OenGK8qO1Jem4kA0tk=;
	b=G56yp/xoXYXxlwQNAI+Z/m+q04rFjtzlBzcjtQfG2L9zhggv6o14fbFPftCgF6xgDEN0
	 hnG6ZWxoFo2hPuSS9BRko30cnh7S8i402RK0dT78d2MkyNlgTKGhE0u9Z+DTUMM7LPr1Y
	 tegYae+TNxEpmpMRnKDjYviPy4Gbd3W3eWq+ZnNLxM0iURa2mcsqHmw04y3QmIxqYm7Ky
	 c5TFJLsjRDfDFog0TFzEl97NHN/bG2qMo1uTmzDbmbI40IOOj+SNww6xd4CZwCg9tQ3Ct
	 6JuGRUcXgRlZ13GMg+F+g08tBgCSMkw3CPYCifZ2a7uGsaJyDkG3VRhl7992YApcMGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0CbXw8W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7624606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 11:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7624606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0CbXw8W
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03920c4a0so70948075ad.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 03:33:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124786; cv=none;
        d=google.com; s=arc-20260327;
        b=E8gu69tlfGDoECatm5g1Ezq/bHNFLPgNrP/HwjMudTnelpTOlt+LsYquUfPGUWoYSL
         27A+1eGhvuhs+e1lBFI9nLZNxEbpRuCxTWlIlMuoFsf6vX3HfxtkoghE2dPw9mDXiKE2
         MmY7XsBQls8vmlDOoAaGGW5UfCqEFlmh7DeSErqy9weqwt/T22225EPZfxTGKygCp8Yc
         RRcu5HhXTIJrR3J5iBnL9fJ3CIsYEqIg7KwA4fo/kIg6elg+5cRk5g/hSrWAi34YU0zf
         BTVeLmgAP4hQwNc1vJ60vmloPZi7Jk1n6x1cMv8wVK0vapgmrFA+S9EchMExwRl1cijK
         vG6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ix+9t/+mlx/4U0cvJJRWfwXt1OenGK8qO1Jem4kA0tk=;
        fh=lrbTQ8Hcmmcku+31HUjmIOMs7IgbdYc/xnGcvIT0aJs=;
        b=KGHKgdDZ9fpeoUkJgauBoQNGwNGxnGFjR2Lte3yqo2jsTXe5NTXy2gbnbhU3QqkRlp
         i/a8FdM4ftzv5jV5+pyXw70O1Om75/15Z1mRLJwoiWKOb3s1hO7Jl/RydJXWNvTaakbm
         zXXe6yz2G2owSI/8ds4Nhk0+x8zBGjOxR1ToBnqBOkbTtB+H1KWOt2dV/CaDtGlCwyWi
         jsL/J4vfr+tjYjvK1Vk3Uh+5u2AEr4W5M8U4UQ0vLcLOZ3j8FrYJpK0j0/2yHdPnUTWo
         9Aaz8rsqZmxp6zEX/NhY9tTEiaBeBkh78BX1L4xHxat91GjSpHsA+wB0k1ioI6YbztZY
         00OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124786; x=1796729586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ix+9t/+mlx/4U0cvJJRWfwXt1OenGK8qO1Jem4kA0tk=;
        b=A0CbXw8Wrdx+jxPNh2gn+IWowOeHJKIE1E0828XgAVk4OkP7MtA4NokAGRZIBszoIv
         013Zvhemk275Vf6v967j8/Z/os/qQV2rMPSC7yo/AGhHcPxHAy4VDBhiP//uAcM+U5nq
         p/SNGsSGbCjYsdgmCujx66RE3wEyuiyPp7bIXz/tYCk1RhBT6k9zVkRSeZOLRQn+tWb5
         UHCBtzDgy6BmTo4lBrHutNIQjUX+XJ/Stb1CowBJQi27At/Uid9BS4hPe27yVs7YB8H3
         40I7Uw9H5ZEoHGHcg9ZDOvMdWi7UpI2JNV/+K3GbT00ymCbAKyzcdrhNt1XZ1/Bp8u6x
         W3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124786; x=1796729586;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ix+9t/+mlx/4U0cvJJRWfwXt1OenGK8qO1Jem4kA0tk=;
        b=2TND+A2RBgUPzoi33xQQ+ka1UPcfcIRufogarhOk2dEHN1F8Wbxrj6J6RfHc7DsZCn
         6ybnaGN9CucmN8ovLunP0D7ln63ZYwDIaVrW8PY/Cwo+r8mo8un7PS9SWIvtsHz2YoUM
         BghUdhkVkKeqST7ix1CFa4rcOoAGqsqLAgPrBFHjtoPEWa3pex0geMdnjz+/TJcZp0hK
         oVRvpO0zg/mrXHXcHvV/DIIhyaMGCjF3hsxM65TQJ0mVgt7mZrNT81JaanEyH0RsjCkb
         urd9EVAr8d/YqR6eKZjJJjUC5b55sBPlPRySlt5vH+hX+KYtKOnadvkjyIpDmN1RgjIV
         MTUA==
X-Forwarded-Encrypted: i=1; AL+hErHzcPdfgmZ9FuWzmEdNeRCvtOHk9mPVt3wrDb0NMQjRI+7ktzc+8VSiWj/A+eBcNHy4osSUbtk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+E4rNfkGHoU0XVfs/TMApuhdYbMroic2Qf1M0LVPcGrRoVTEvB
	x8HTU368Inrpu7U1652C3BIKWNBj4Vym1LTzXfc/AU8lGW8sQQ82/MTKZBaD7zioa/bh8owdObK
	g8CHKhi5/DWP1IZvcJ8SmxHxApe40hFU=
X-Gm-Gg: AZFdTZe63zfsenS50lsB320Uhb1bRtzD9o9w1wt6kFhq04fdJmnUFoOzplxUMdkyNJ3
	OUJi7PnoUW9DpT6nAf5OKc0NCLQH0yijv/CfH+9Z1IEOIiSyeMz/WIr8j24oZ74a0v0BxvC+tO/
	xeRDWDVkUs+rzUIa+COq00LOHl53rvO7ptdTpMETpU7txIQVxmV10409kTZiEFaVFxAClO/L1Bc
	0yM68I51d88xY8n/l1wBMMnE2woO6pyLIb5/UMzo3oR455Jq0Zgt7fRJ6Pmdi6hJaznP1r5NMNU
	4TeLb+w2VCMVqglfGhLcz167KClXTaE8exugnSLi2kCWlKjgeoCd9iUjslq69jnenwurOzAcyLI
	+JfRpWMXMOo3z96CcuIGH9kPhMK4WiUhUy27N4x0=
X-Received: by 2002:a17:90b:2cce:b0:3b0:a7b5:c046 with SMTP id
 98e67ed59e1d1-3b41c9759cbmr37614380a91.54.1796124785900; Tue, 01 Dec 2026
 03:33:05 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201112759.1235165-1-bjorn@kernel.org> <aw6wIaE0pDQdmhL7@boxer>
In-Reply-To: <aw6wIaE0pDQdmhL7@boxer>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Tue, 1 Dec 2026 12:32:52 +0100
X-Gm-Features: Aa3M54pN_1-C_pNw_sR6QYr7201tdKKK1hDo1FWfy7S8FcufhGz3qHU2ihQONck
Message-ID: <CAJ8uoz0bziJZ+9GXDNMspzXDEFypWFgCL2CMsqaCzOE4YAhH+Q@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BPATCH_net=2Dnext=5D_MAINTAINERS=3A_Add_Bj=C3=B6rn_T=C3=B6pel_?=
	=?UTF-8?Q?as_an_AF=5FXDP_reviewer?=
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Stanislav Fomichev <sdf@fomichev.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 12:32, Maciej Fijalkowski
<maciej.fijalkowski@intel.com> wrote:
>
> On Tue, Dec 01, 2026 at 12:27:58PM +0100, Bj=C3=B6rn T=C3=B6pel wrote:
> > I'm working on AF_XDP again and can help with patch review.
> > List me as a reviewer so I get copied on changes.
> >
> > Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
>
> Acked-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

And also:

Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>

> > ---
> >  MAINTAINERS | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 9336fa93ce38..bf56122fd3e1 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -30570,6 +30570,7 @@ XDP SOCKETS (AF_XDP)
> >  M:   Magnus Karlsson <magnus.karlsson@intel.com>
> >  M:   Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> >  R:   Stanislav Fomichev <sdf@fomichev.me>
> > +R:   Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> >  L:   netdev@vger.kernel.org
> >  L:   bpf@vger.kernel.org
> >  S:   Maintained
> >
> > base-commit: 02e8a63b4685a4321c60d562edabecc097f4a0d9
> >
>
