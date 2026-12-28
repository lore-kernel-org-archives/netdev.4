Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798466730;
	b=X9q5SJCCn/mlZD+2z28F3oHa+t21KRpwUqpkmWPZCGbDf4hhYKPNy6LCRFB8zqk17STU
	 wBfnshtEcC7wd+CLX+VaCaoCryhuFLH0HBbsFvSyRD7Xj6tqIf25orkH3qrCAdnv1mKxi
	 EffYm2xcvPSalRCwSB+8tVDfIqg6/wTbppCutp4yhkZj/fs9ustPuz8vzDhWZaMLn5eOC
	 wK9Zyrxs4k01imCXxP3fOtsWD/MN4/ZRH/dvdl2pMpzox7xH/t53w/CdL/SAeDymEsK38
	 u650L4DRtI3AYhzPmu0k6okjHp8VKocdgSMGWtfMkiFCxMb+5pQ3oqoP5rtSEpf/rJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=81KPMkb4Xl9TKzf/39GGIGDcQYpB5nvdlIi/atawJZ0=;
	b=VqDouSHqbKdjyMDe1yVl838taS6+P6Uhw6FGZ+OkwQO4o5FlcCBF8HQlz6NEnMA7EFmK
	 tu6pov3Gtl3El0bx6q/HRoFyuNErzNedctd3FhnN9zUm8pfxvJn82flIpd2JkxdgNx7zG
	 NFNkDrjAEqcelFm+2r3sPg3ChFg6wxk4CVG8HslKQYSmz5QIvZYcj6OxGRPtEk+3KbjyB
	 iiJjvklVw/pDWl6bVCR02psi2VxLSdAQdiPbG99P0ZXh2h+D+GcH6LlA/N7TWqD+t3AXC
	 kWLerrAhlpnTqCnGA3n/5j/gaUJbYa3184qgQGl9nb4MX+aUOL3KphPi5dfiXprUEng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=H2YD0bq2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A53606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=H2YD0bq2
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-68215b119ddso3996182d50.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:05:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798466728; cv=none;
        d=google.com; s=arc-20260327;
        b=BXI1jSEJxDOKXeBAbBFWT0JgM6ZJgi9gm56Az/Tgh8KFSwRK0z7Up4cokjMwAXLxJM
         Wyix3Nr/yjJfMpu4hHpgqtwv+0XQObanq+00NTG83MsaI3vJwW0s0wTn23hznsHD5ssH
         J5I8GLvBEBQVCIdp6Al2J17gIHVTDVrB8holL+Cp3EjTVIBLaTpgrl6aLdF1Yjjnvp7C
         w4clM/3n95HYqtMrf7xMyKqo0FPiY9hUOpDwVLlvMa7whCRDf7IGu6mtO+Pd5gcnrKuf
         Xcv5ujXLweyxeeE4kF94teMn6MeFKlh4x+ndlR73hKuAJugpm6IAcixm742bMwUpNIyZ
         1EQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=81KPMkb4Xl9TKzf/39GGIGDcQYpB5nvdlIi/atawJZ0=;
        fh=Sd96eTxap4az50SzgCZ9jC7XZqFZuWCpfthIFJnVVzs=;
        b=FgUvRrfQ8KEoEUVr42yFSMp2YptTZ/0yr6/MQOaZlOMYEWrHHeMMXNye3cquo5+EMF
         7Rlwu+rDmR/vDf+IAOTpCGEH/7YBp5tiP9yX7FUk8v2LoIVgLv42BYlShcKvJMeVJW5D
         P/BG4NGEbPFOu1uYeb6eghUcKUdY95gt4HoZu4exmhTTx985fan3KocFKErqD7Rks5Xh
         ZzTvd7zuzLbII7wYVHAWlVq1xE8hm0yD2BlQJPkrG/SjPqW6hoYuB/XIWItOAVLhCGrU
         4mV8TZMs5D/Y0jV6xYx1VbE2GPpF9RGc9UNWfGZeO1xTLf4/mtInXdxGLTuGKw/RKZ8U
         gOcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1798466728; x=1799071528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=81KPMkb4Xl9TKzf/39GGIGDcQYpB5nvdlIi/atawJZ0=;
        b=H2YD0bq2wQiQFePn65MmntW1Wzl8lkw3XVa3BT1wiAoh/R5l7kHagc8c/5jqZ5zbz6
         TBeYcLmRO+CmzB0sY67PZu/UfYRA+h4hGA072pks33RgQQzhp9NtMihqB6NmgLsSzuIy
         6pjF4i4rZcvbfj/3T795PDIgL4Uyxekf34738=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466728; x=1799071528;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=81KPMkb4Xl9TKzf/39GGIGDcQYpB5nvdlIi/atawJZ0=;
        b=VBQw5TTlGk9KauNmcaeqXvZ/m2UNVY1THdnC5p699ohClFvjILwMef9iu0iU2KYYRu
         8Kk9FbnCsHhc5amGK5sL0D5tUSifd/UV1u8jqhqvnDQHlPZyf1hTd35gzolpycSfUz8n
         zNaKBK8yB2fJmdEXFZEpixfbnfGZDnsLfH3SMzHp0w8AoQ/cxjWoula5b7LJMqyEA0sB
         SVS9qjmDZJfx8jad5YqxVS14iO4G+9094LufwCVMC4QKVcjH3J9WnRimVYyJc4pPc7RU
         fEEwHIonCRpRVVjf5bHwfPm7BQbzP9G8BlqTyaeJMd+pgYI9ZyEKjnf2nDYeNdjlXXgw
         8S9A==
X-Forwarded-Encrypted: i=1; AL+hErG7w9Y7Vg18FZK1isrE/FbjkzMLQ0N3MfLsD4eBCwQsoCYdnKDvlLEF24pyq0wehYpQ5qPKh/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiC23TvD57q2JhjrlJUnUrYw/JCTtUqOU+MVDydmIDSf7VUu3j
	PlQk3txwZhDSbfoHeOtwPR8+v9ATJx67bEZHR9ABXXziDPGMvgrpng1AdsHVnmLxgz0K8inqwg3
	5DdNvT6I1vboOnHrlmC8zyFikIEFqIVBP/L8UO/tcBQ==
X-Gm-Gg: AZFdTZdJUgKv0Y1cyLfSNOiwO2X+M3/oN8yBimHHJEjs5Gm4Yak/JqZS3aASK/IVp4y
	HQ9J6PpRK+YN0u3/0EtijhaZxLG1Kf1a8yBwyOjNB3Ki4qKpoqF9DVCD7zzjXedcPBsM4d5KqZZ
	B8mJUdS+S1QVI4/su3TbEF+PKKsi/8nuzRM2Y61wuDmw2wbK3gH7gHwGxmKWWRlB7N4k4e7MZlp
	9c3ZKw0h+GW98yJ6wv1JD0Ect02hSyljwOOByduwZEQDwHv/AKnP+bPqFpTAfFggmKudnTvTIVz
	2V7wxvwIOnbPT3pMZ2l3lRJPbqIQ2yp8AIFpYRnQ5UJ06IMksj6DELFmWw9rm2I3PqBRL+jF6tB
	DRN0y2rbATzA94FIRJlGv7bMbHdz99zJaHZ6B0nxTdqQioyJs/Lg3K0vyjQ==
X-Received: by 2002:a05:690e:b89:b0:682:5676:52c2 with SMTP id
 956f58d0204a3-6825676623amr1737151d50.102.1798466728357; Mon, 28 Dec 2026
 06:05:28 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228083532.666909-1-kanishk25249@iiitd.ac.in>
In-Reply-To: <20261228083532.666909-1-kanishk25249@iiitd.ac.in>
From: Kanishk IIITD <kanishk25249@iiitd.ac.in>
Date: Mon, 28 Dec 2026 19:35:17 +0530
X-Gm-Features: Aa3M54odWdfOMLpJdhBZIoEIjwBgstBPwCceLPK5L-e9MjyGQsWFFfnye4aGnUs
Message-ID: <CAA1i00Cj_XEhiz7veaBuMVzwGT+P0b5sXmScmavR1cBcv6djbQ@mail.gmail.com>
Subject: Re: [PATCH net] page_pool: fix wrong KMSAN warning for new pages
To: Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, Alexander Potapenko <glider@google.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, 
	syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com, dtatulea@nvidia.com, 
	sdf@fomichev.me
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

adding Dragos and Stanislav, whom I missed on the original posting.

Patch: https://lore.kernel.org/netdev/20261228083532.666909-1-kanishk25249@=
iiitd.ac.in/

Thanks,
Kanishk


On Mon, Dec 28, 2026 at 2:06=E2=80=AFPM Kanishk Rathoria
<kanishk25249@iiitd.ac.in> wrote:
>
> page_pool maps new pages while they are still blank. For
> DMA_BIDIRECTIONAL mappings, KMSAN checks them and warns, although
> their contents are not being sent to the device.
>
> Mark the pages initialized before mapping them. KMSAN already does
> this after its check, so only the warning goes away.
>
> Tested with netdevsim pp_hold on a KMSAN kernel.
>
> This change was developed with help from an AI assistant (Claude).
>
> Reported-by: syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D0be490756ab5ac6cbbb2
> Fixes: c153da399354 ("netdevsim: support devmem RX and TX bindings")
> Signed-off-by: Kanishk Rathoria <kanishk25249@iiitd.ac.in>
> ---
>  net/core/page_pool.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/net/core/page_pool.c b/net/core/page_pool.c
> index 1d97e1028..8827a4ca6 100644
> --- a/net/core/page_pool.c
> +++ b/net/core/page_pool.c
> @@ -19,6 +19,7 @@
>
>  #include <linux/dma-direction.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/kmsan-checks.h>
>  #include <linux/page-flags.h>
>  #include <linux/mm.h> /* for put_page() */
>  #include <linux/poison.h>
> @@ -553,6 +554,11 @@ static bool page_pool_dma_map(struct page_pool *pool=
, netmem_ref netmem, gfp_t g
>          * into page private data (i.e 32bit cpu with 64bit DMA caps)
>          * This mapping is kept for lifetime of page, until leaving pool.
>          */
> +
> +       /* New pages are blank on purpose: the device fills them later. *=
/
> +       kmsan_unpoison_memory(page_address(netmem_to_page(netmem)),
> +                             PAGE_SIZE << pool->p.order);
> +
>         dma =3D dma_map_page_attrs(pool->p.dev, netmem_to_page(netmem), 0=
,
>                                  (PAGE_SIZE << pool->p.order), pool->p.dm=
a_dir,
>                                  DMA_ATTR_SKIP_CPU_SYNC |
> --
> 2.56.1
>
