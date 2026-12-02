Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219062;
	b=uGH0kYukGDPhRvgqqz3yAl+xZWwX+cdrKe3wkCJs9sIqV8J1qQa4B3m9fZuxjp4bFF6I
	 m6bjwrYuU8mzbL9NznEnPzn+gMFZ7BPiBYJYzfRzePg9wL76Nb+gDAtkRVY/bFHvrqD+b
	 WMZyccNVfndUreEVehVEes0S0ucxlHpy7cUOR7XSlIM2dE8piNXsRvgFupEWlJT8wUGk+
	 BNJojU8H+8AKmz5PCvMuRt02auGJxE8nuZwWv0LXEx1os84ai9ZUizdG95nEscd02cAit
	 OUovO6SBMczr3yBq5dr3Q5AYXCM+aTP9XIAGHIuEVKk7JABfQspi/ZrvweIZ5vNFa8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=jKFmJ3udBkw0P8PGM4QfPetDdiO/Jy050iwP0wook3upVSLmFcLVA4+NgIJ9bHDOyK2S
	 UhN5cmlC4UPKAR8AnHYVwKVb6Dku5+SjeLndttdjRI5yJfE5SqvKOJ0Pq5yqvc+Qi6ab9
	 F6/vAYbmEffhMSBcTpJm/vuu9kiGHbJj0//eI5y6PCiziyH6mEYkVhyzqkpLf8aatOHJF
	 AGyhLJ/MxdyIUl375aAWOi7myhbG7GoJws6nYyJZkFwU5qixu4JgxdSgAClgqxydzx0lP
	 YWjDKQGmj0kkH7HfNQBKePTMyBHTRKJJIzkWpcSGwLnuqJeHLNutOEKQpK7em+uNPDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=seC+HROm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1140606A32E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1140606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=seC+HROm
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9496577d4c4so1463570985a.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219061; cv=none;
        d=google.com; s=arc-20260327;
        b=avYLoob9jZWDNnOUai+SBGyHIaqj3zaGjmXoXNjAuS41W4glauGGLnKyGjlOSs2W7d
         8voAG3drLaX1yawHIoZ0atphnsVmm673TVMH5Z+hBgSKdCJFemfXKIZCVz9GmOpEpsfe
         bodON0jcqcGx5WDWLIkh8Te+Ec2dAKIqm0M3KZbM+7BZvqQGEifape4B1Gkxu1lQJY1N
         Z6AQcMP5N3VxmAek1yuJy44/e0nN+vBkj2febS5Q6+Eh8QXqBz/BgidU35UW00DlL6Cf
         bs9NNZJA6PuwsKtFQLK8hZo2tmx92nb67joHtlsNhx4KULX3zA5/MB/vnddJ+eqOo0do
         xs4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=OcCS5lhi7n5G7/9PgLfJ4lDqsTnZenyqCbfcRgF0Dzs=;
        b=cQjI39/+MOZaOoRVVPbF3URtVJ51WIWs/HoZ6UKGE9Wn/I5qILui2zVdcNNXYYrPLR
         ltwdfzbIbnytXZIXznwNz8Ncx/zyi4igWNT5uGDwDcqdwWh1HaPjI0sY6nESeXkATrNT
         SO9l3DjkOXBMJDNWe4K9JSGZ1C1AtoFUwsTyXNzCntBzAsHbNxo0QZs/EyiIKSR7b5NP
         L++vbOECEl6bUgxk1U4FtVcEif1MW2W29zyMIs4PIS3AVau683TKOzh7D6y/QKLOTHMo
         jRhNZ3lXDkwLSvbdgNR1jXrx1tSBML3KGQGjZ4VEmg6gQXaj/WL5soPPsmTqER9Dpi7Y
         eMnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219060; x=1796823860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=seC+HROm0IX7hzVZlPRwzR3Q3b2K2TCU4/BYKt2uvEUxo6qSziV2PFn8WHUsAWyO66
         mRM1CNy382mAtKivDGMaIKsYUeg/8h2tmD2E1TYccIEwyEnqwXrbo7ILce/JUyh7ZqSQ
         30lURA6xJyhHtpRk5Ze8YausoQyP70uIxA4ng1mRxNHe8HVdFmFLqN1TC8SGKaopH1Av
         h5B/HZSIxA4s8yTIK9rQam3UfBUTjezEOJEunE+b5rUs5uxNovo6INp6J6J1S4Pwj5XY
         ZJrU4Ph5JHRaiB5usxQCsNIgN2HW9Ulw72cuItSc7Uz4dlWNd5My9hMQKx2GkbTGEnUJ
         0EKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219060; x=1796823860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=k4urLuZWj6C/vGfI5AilgGjt+cPpFQZL1QYdwBuz8wrzThxf6ZJvhpZvO0l2EIl39G
         jys9o0xfvXT2SRkR9f9Aj4XwjbPJPV3MralU+dlThkbS/1D5FVIoktwXDTNsxsI0iE/P
         cTyqs5bYA+tvY1XHldR5dC6QUlRK4uTHyvzI8woyfzIwX85gAzd06nG1zCXq0D2nGEQV
         4FEq4N/L7W2OZ0nk0lV2UY0PsUPBAk0fCnOdZip0M+7dK21HbPQGF88VVrjiVIcYlgHZ
         kOTkv3JtWZpq2dHvM5MfBpuqfV8F+DpjSMbcQ/OjOPMecNocwh3EihJbd1Ytc+TlbSt5
         QH8g==
X-Forwarded-Encrypted: i=1; AL+hErF6gCFQzgpV1Fv8lSmpaHY+4h5NWqfKeAWyrGTiy47w5W9DuKc8H3T4pP0VAYUEBL9N4LaOI+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bn4sCjm0gTlvbUkv0bZOWPvMHirpwer/3oe4sWmWcqJ4S9cjg
	zxeAjuTgU0CyocaFVj5tcTlh4QInK0UslgOA/Hyz/yye1m4NEWTfZTRo9w6i69ApMgR1GruzVur
	aen5M15w99nzI9+MXNVYpQoriE8/rhKimkiJaYKS+Jw==
X-Gm-Gg: AZFdTZdMLiaSVa9hKPjdNWlq/m+h2ZeBOD1yGIXu/+D0wcFfl0l9hjzjWj155n1IT4t
	kA04uuzkCC9OHosFlvD2dgjV+V0ogL9m1tgRoSxN03mKk6NDsN+l4i//W5ZXZcm61qokI6Tvdud
	idr1DzhfcrhTqIxxME2nzGTqSCFNEwdKm0v6aFSbifaemrugrmsvV04o9z+fo59jUxjPqvalQOE
	GaqlMqyqu4Y5E+YOyEGujgaIV2PV7xEqpPoTv5LZuSmyoP7u65pmnMmXY53AwJ0M1/0pM418vzD
	cIpLxUKhzqsiuZ61iwM6fF0XLcrJko55/OFUdTHxrupOVh3QTRbsZjl5hlcSs3rEy9oiV1Tw4Ui
	eCI2iS2ZShRvgJQg/JKfJejHL8BUjXTgEARTd6BjB/P04SDUcrhj+244h3Y50VKi1xVv7SA==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo
