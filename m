Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796351138;
	b=tzTb1PjedxYpiLK6Pu5IE3t/21e1GKFNJ4riZMc1Z5MFC6vgXTbe2Kz3EqM1+HbdPLQS
	 987o9hhzqbA/jTl21MWNbeEkjbhz3dZLyHhK12J1rTiX5fdcc8WGa9odiYex/ziaFuk0F
	 GLJJnby2iQlerSKXN2r3t2ONzMvXqwtXg90fNgb1mpA/RCWdxsyv50XG9o3E9HGwPoCvk
	 KTXh9dEo5u1lMVPuZnA1hHchcFJIxX3og02Y1JPyseB2+OLPeSVO4mf6sWJgE8kCitV/O
	 Kv/92xJR611TbtbrriUBS1w685lyf1pnsMlQk2mQ8h6VApWj4mh/Lsn/JyZ8e4Wqy6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AIuSfb9hL3lQnCdNBHEdxOdjmDn0vP60MPobYDRt2K0=;
	b=nP3lZtL2GekLpF5EOpXTPte5MbLYKyxrX1qBZBsjN9oYhSIQM/HSVUzx5Bc4Gn7Es4RH
	 uWZkMoeAr6z3xHZuvGUYifcRmt+K9wciNpm1NT2f4rV0QmSERr/1LP5FYUdxFR0MozocK
	 KA5+Zy8BNwbHu/+0E/vubd0K5K3ucTcArvZa1bkOJhlQcpudGTOrxBf4HmXNdxbmB4P8d
	 7wkUW8eCDj1Wx78WqQ8EjYoWrcrl2LR1iiYTQru3xfluiYhFiWWTt5IamYBzdyUiKAt5x
	 Ti25CApOGQ8SXMLKBZqFVp9N1y63axRgfWDhDh0T1W03b5VPBdaPITuZJUD4NSf4Eyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUcxfi5c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA978606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA978606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUcxfi5c
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c102ad8420so306918e87.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 18:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796351136; cv=none;
        d=google.com; s=arc-20260327;
        b=LGCvnWAAVV3URbScrnTQoQ/X5XDcCj534eSyicIsecyKEUCLiay1U1TIM9BAFKVgWt
         wVGoxVLbq6DlZKvyRkV29SPQMQmaEM90fzTi+llzRSAK56vesjcRwPG2AXHN46VF6gCC
         rK6xHKU1ylOOP5ATBDTyua67LxZ3n4raMJOh2VFCFDlivgrhicdzCM6WlUG2hZLYAQSD
         DQ0h8pRn+YHda1LmI3lb3+PmUeKXoUPxkvK6Pd72C1MHZLTQjxEXJ1N+wTlGssem6kMQ
         F0mA7mSyyvhpN7cdQOAArzu269UUdJmpqCVKmfX401jpcTYZO5kV5aO391buDOSFpcMd
         BokA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AIuSfb9hL3lQnCdNBHEdxOdjmDn0vP60MPobYDRt2K0=;
        fh=8UtxM/LiFmzXnHMLep4apvKEs5Qs9zgnx/qw+/cY+v8=;
        b=hdwziDXiwSaB1iyu0SzlAJHGXdfgZTF/i2OE/miJg/pXT3IyQxhvaKrwRINVPx6wHU
         5122JzAPmrQs+b7DA7zrGw11EFmEFLaVu5QU91BY7WCCClO/IYFuoH5YJxMPvY2vitxV
         ZUCt4Oql8pHJ6Cr2aHHrJgjhZHX6Cp5hKXgJ+4BZzLG33sBIKqVDQvcUcIHe/AVRfkb3
         nyTS6mZ4rOEzj+V29xtkKKIAtWTAE4lCsyf5Maog3ticby4muGnoAYTfclDqWc4lHb1j
         ee/9fwvh8nUzaasl6mrV4oby61iU0q+B6sed7+CznVXHi39y6Gdpsw/rpedDwoW3qp4u
         udWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796351136; x=1796955936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AIuSfb9hL3lQnCdNBHEdxOdjmDn0vP60MPobYDRt2K0=;
        b=iUcxfi5cl7DlRc1XAYvEyZ+c/gqu+KBNHwlEVYtgsCEYhq1IONGsL7OIAkn2AFpCMf
         Drj8XdoOvYT1r+j48EmmBkQ3lY7njQ5qKqrZxv+gGh8v9j5WR4LyxsKTxugniqFYgTKn
         4oKh47T47thLWHgoqHicr0hsrQ7v8Qx6ndC8XS4XxIHqjZkNgYrfH5E2mek1ohFcAJ8f
         a73MfRnfJk+t2+PnMsH3x2UhFnEn9mP+9vKZogoKGkDDsUZ8zqNRGo6H1deZCK8kUF9G
         R5esg4PALloB+m7uE66Qs+y6s7C7icm4d2E1lwjqadNd9/hiW9Ot45JFyzzU2iAUh7ug
         /Xsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351136; x=1796955936;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIuSfb9hL3lQnCdNBHEdxOdjmDn0vP60MPobYDRt2K0=;
        b=GBf3QjMKo5qb64NjTbh4mEECytsbS71hxZT0a2Vi0w1qeoIKeKdulq8NgguUUenQEK
         T7Wia+lRbXgJpDsF1Qg1w0gF1JdqGUx6WXT5nMwZDPUEy33/JMJuA8SNNdGzJxGyu+Hb
         BML4oD4ywZTaGK1gfTSEMRyRVhp+NOX7SdghSJq9lxMWgniYg5YTpe5tV3BiEMq+/Da5
         bvPtGrGg0Mkc4DWXvY05AovpVFklGcjmSttLURP7w414Am70LeSrNKqFpXZYaDv5156J
         Cjl9404s1uu86EilAVwws+CDfqDNeEBq+UYQ+3AVYbBIHaUguQXtTrmkBMrm/5+y7E9a
         txqA==
X-Forwarded-Encrypted: i=1; AL+hErGiUVvHuRZxF52fQjT97b6ishfRWie0aW9ZyfFGEmgwilcVeIKqp0ePNZDVZ6IkQYqGbji2dtc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/YAdUi5NWjthvddR93oRCF8rYkzUf5d9WkOnllM96tSNbgIow
	bIxcpdIO2eNy3WOPoc7StH3W9NKfxMcHhsits8/e08ma975DN/e4EmLHAuXC4wAiZHBir4ZFNqj
	M/skWlhy4/kgwTBgt9B/ZVrxMk7Imv+MZGQivS1Je
X-Gm-Gg: AZFdTZeDHfQ+sJ0Xd2gnGu9yih9VzJzU11Od11HjcqKva+t7kqVB8wU8p4/Kgleu6Q9
	uhRoXluslIh3OPtCmFc9zENeV6cQuAo/9bUIekxqr9kYUOGVLInceGhwt+uoYGaZuSTeZWX4BqH
	bpk2QnBrjm7bGbBpjvw4q/RhEXwoZKtP4gTQ6qEbF/QFuLtjFtfAvw0O9fdSsepBhdHHexip1IO
	g0KLqZYzQ0tWn4UstItZpouy6wiASQxEeiF0MDdU5tBZWRu35q8FVFrV2ir/uAIfC8BnauoiJcZ
	E6Hun3DsE43IivoQ2Yw+309VMjkXdKUvG8jX5lIgQ7qp8XS5L0GNCSkzjQ71fumULOqqDIk7nXg
	fORSbgcv0/+OjsWdp4O2p9Ezkv/Ui+pnoFksyEw+p3Ftu6kqPlO6Uo/riFh44d0Id6E5mWo7CK+
	Bv5m0Mk/zfTYUNxA6JKu9imt8Q6Ca/FT4SS5uJ3PVo+L/cTi07sue7nvxUiyQn1V94YK8fi/rgy
	P8+Dn4RUtgsEvuyAj6ToRqDTyZHkfwJOC6k7A==
X-Received: by 2002:a05:6512:3e03:b0:5c1:4793:bf31 with SMTP id
 2adb3069b0e04-5c3861d4d13mr99408e87.58.1796351135623; Thu, 03 Dec 2026
 18:25:35 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126061756.1856-1-chenaibing@cmss.chinamobile.com>
In-Reply-To: <20261126061756.1856-1-chenaibing@cmss.chinamobile.com>
From: Willem de Bruijn <willemb@google.com>
Date: Thu, 3 Dec 2026 21:24:56 -0500
X-Gm-Features: Aa3M54pmXClPGZT04b_LOKE_8Bt9FMptEuIZOWeGKeXygNm3Mc5aqDPs2lqVIXs
Message-ID: <CA+FuTSc6T06V01c0VO5hkL1VAy0Cedk2s8JV0dO6x7O_NkKrdg@mail.gmail.com>
Subject: Re: [PATCH net-next] cxgb4: avoid truncating the MSI-X interrupt names
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 1:19=E2=80=AFAM Aibing Chen
<chenaibing@cmss.chinamobile.com> wrote:
>
> The MSI-X interrupt names are assembled with snprintf() into
> adap->msix_info[].desc[IFNAMSIZ + 10], from adap->port[0]->name (up to
> IFNAMSIZ - 1 characters) plus a suffix and a queue index:
>
>   "%s-Rx%d"         needs up to 30 bytes
>   "%s-mirrorrxq%d"  needs up to 37 bytes
>   "%s-%s%d"         needs up to 43 bytes

    In cxgb4_port_mirror_alloc_queues(), i is u16 (range 0..65534, up to 5
    digits, as noted in the GCC message below), so "%s-mirrorrxq%d" needs u=
p
    to 31 bytes (15 + 10 + 5 + 1), not 37; similarly "%s-%s%d" has i in
    [0, nrxq + nciq - 1] (<=3D 131069, 38 bytes under GCC VRP, or 43 bytes =
if
    allowing full 32-bit int).

> The last one also formats the ULD queue name, which is copied from the
> ULD with memcpy(rxq_info->name, uld_info->name, IFNAMSIZ) into a
> char[IFNAMSIZ] field, so it can be up to IFNAMSIZ - 1 characters as well.
>
> Because -Wformat-truncation is enabled for W=3D1 builds and COMPILE_TEST
> configurations turn it into an error through CONFIG_WERROR, the driver
> does not build today:
>
>   cxgb4_main.c:1074:48: error: '%d' directive output may be truncated
>     writing between 1 and 11 bytes into a region of size between 8 and
>     23 [-Werror=3Dformat-truncation=3D]
>   cxgb4_main.c:1356:47: error: '%d' directive output may be truncated
>     writing between 1 and 5 bytes into a region of size between 1 and 16
>   cxgb4_uld.c:141:38: error: '%s' directive output may be truncated
>     writing up to 15 bytes into a region of size between 10 and 25
>
> Size desc[] for the worst case, 42 characters plus the terminator, which
> is IFNAMSIZ + 27 bytes.
>
> Compile tested only, with W=3D1 before and after the change; no Chelsio
> hardware was available to exercise the driver.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202604141419.a4vuNBN7-lkp@i=
ntel.com/

    This lkp report is for an unrelated thermal link error
    (devm_thermal_of_cooling_device_register) that only happened to capture
    cxgb4 W=3D1 warnings incidentally (and cxgb4_ethtool.c:209 remains open=
);
    Link: would be more accurate than Closes:.

> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
> ---
>  drivers/net/ethernet/chelsio/cxgb4/cxgb4.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h b/drivers/net/eth=
ernet/chelsio/cxgb4/cxgb4.h
> index f20f4bc58..dda787b8d 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h
> @@ -1049,7 +1049,7 @@ struct msix_bmap {
>
>  struct msix_info {
>         unsigned short vec;
> -       char desc[IFNAMSIZ + 10];
> +       char desc[IFNAMSIZ + 27];

    The + 27 silently hardcodes a second IFNAMSIZ - 1 (for rxq_info->name)
    plus '-' and 11 bytes for %d. Writing 2 * IFNAMSIZ + 11 (same 43 bytes)
    makes the bound self-documenting and tracks IFNAMSIZ automatically.

>         unsigned int idx;
>         cpumask_var_t aff_mask;
>  };
>
>
>
