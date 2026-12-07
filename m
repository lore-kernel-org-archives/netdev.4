Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796608277;
	b=gHoC1N1flf+9O7z5zUuFnr3iBaEa8gkL/b7wMAkd1EnucaBPvzaeTGYcmD6UwuuXyj1D
	 4EL0ivRTZd+SGdtFiCqs9zgWnTsHgiQA0iiOeeQFzJ4ZHKn1qb6oIjk4Cy4l+1FnCb1XN
	 RGwG8nCt7RoeNCPvU/7qnZswI0837Cn7NTUeoIjMkc7IoQ6eX86ILGNVm5pPy0UDwaT6e
	 SPU44W799yednzUxqLpHwebertA1PV3ZgYUuntYK3XvDZtZ21jJjpl11mGGNrBP+j32iG
	 DQSdiYixqtQjL02i8u5F9GjyQNmNFbFZUxBOMUpIUmjcqGBEc2/rqo/Et4+ANawj8kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
	b=3383otYKrcwvzyLV4qCdj5KF/1JX7x5ZVpSsghcxy9vJx/wzW+FD8jwV6QkigodSrxuz
	 tfId19VpaZ1WRvP8IYwBn5OVRcG7PqycPntoaZrOrQdBV2iNZHFlKd5wS4LPlcd2uQsFn
	 ruW/IBb8pjuW3l3ZI9omDs1q1I7VWJ05HyHHzStoPlRWBRlSAoJjGYP0vVIT4owEOWmBu
	 vsLq/1v0l+R301tqwhMccvxQBfvBt64JRdS+CAr36aWJzD3sLmwYbqEu1nfI+2oEwu3SP
	 n7lqcGlYMG5XxKVxdjW+RbzvZCPKNOUa5QeBbs3kzm5EqLgqCexEPDBzh2Gr11Cb67Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYTrTIea;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A51606A326
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 01:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A51606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYTrTIea
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b32daac9d7so18315667b3.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 17:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796608276; cv=none;
        d=google.com; s=arc-20260327;
        b=jZDBK+WDrB+AIk0WKHKcQ8CoeCEqlN3dwzSsb9v9Tf5RexeUxm5PeNFBO2dBXHh4K/
         OjV8aCmrPned/6w6w0HMahSA+PnJwYQ331M4bVxAtlN6nhtHNJ7idRg+6XcXagiwXkIL
         EQ83pSvRqu2aWEfuSAJmI9OdwdEovcfSWbGPhz1KOfIOdfy+5DaLbwUN1VeuYKZCCX94
         BTj4zMbWwGvLLtZ4oB1YMO3QaO1KtJGMsCqoMh4wPoRRz9DpkDY8x10IkO6608lpUrPl
         EPBwEhDPI6OOgEKT/wEm9IDD7ilORCTjtmBM5jU9JOWnf5mp7Qo+4c1Lb6u0WmYDkXlx
         KSxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        fh=F1sN0KIGIy+aD87vRpA6wFFkbF83UcKyOLnG+ve8GiI=;
        b=asM4O1DWTM+gHQxXmtJ3bcDdDb0aQhSUq5hNGWlXu1PyAjh02QNhz7Tdk8RuabyBxJ
         Q8RRp/ztbegb3bixFRL8sAh0Y3zqAptzmYLUdME7AEgGMCsCqcRWiiDhlign8lOBKMVr
         cHNlbfBvZKryRnW4ne3pWP/pH9eGC0IJt6nVOI+sGVfgQKEDKF94z1iCF97X8mYgZfWz
         4gbectajm0h8QzSLmRm7o8HOthEfkemTbspAzXmiXV8b5n1L/dC96YypRGilG0+1WkL2
         2UJ2DD7to2c1rwaxu2f6n2/BPxofoSPo5fZ8JHHzLd/T/XIfySXW+Y/FkWNnXpziiA19
         GuOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796608276; x=1797213076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        b=mYTrTIea51BzRS/oq9zVydvF6L/0XqsghMW8n6Qci/u+K9D4gv3gjs3Zf3KZaSE1II
         iS7RzN/T9GO/3xuNgnd00cdKMvz68tkbzE1SjyyDYWKmZCvLo8kAcd9jXDFfTDlmiAzL
         twQZwr0UB+VC9mgfdPQESNO/hqBCuBtWVspm+jkzCn6QVCERXMyKkMLQmKDx/TZ/Z+Tm
         Qbk9EqWthcZsUmmMq0JUhtvwi16vJ2P0Mv8ezWVjJqpBQWUhyMl5EZMiTzgyHMIVPfc+
         Il+nVUv+n237UfwzUv3hRj/Dcgq1tXwk4vcM+NQ2QUQhZjNPoQAaNoTvGL2NGb4J4l7r
         yfDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608276; x=1797213076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        b=zRATJPJcn73mZe3ZAICyCP2rjMsGNYrTt7xz6i4i3rnRM3nm4SzqEiLFX0ks9PUXPN
         8KHKlNGrBGDJdIRozt07dp4gTo/iGKRn5uQH1aCOdaSU5SSsDwSTG5KaU457gqYJgdjD
         jL0GEBGmdGjEoBcGjvZ2WmX030x42STnxgWHb7OqbzOgSJNAV8sq3Z7T0RQO464PIZ+C
         cbP7TlvGApR4ypdOFVLpeX9+KHxx+LPgJ5xCM4hJyEvsvJExQnX7qFdSK0wHwnEr2XJC
         Xnz0NYwm3Q5UzZSMkmdztCkCBPm1A+PStnv24w2lZ+FUvQxIYy/PB+8troZt/dBYZfz0
         BqYg==
X-Forwarded-Encrypted: i=1; AL+hErH1Qua4kAneujcgkklRsBv+wx8m6HfgnZZVXlb0y0etPNjvrs4FqC6qTegIRDLqeB8hxbzNk78=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9r5Umf5lPeFWXgufRthlKvjqDjO6d5AZTaAIZUaKMDRsCWpvG
	tclvMnyfgtQ3Oz5N9xnsHwP9WT3GMIQvxSXqjtSLxQTaGBnJvK6H0DLQRJr3JZo6gAibzWLSqj5
	hXoEzsy2cxGPb40uhnvwm8sSOEOxBVQM=
X-Gm-Gg: AZFdTZerXjK1Jaf6ciUZ8P9PEPX5iGzUqmDcptw6DRIW9iwCdTlAbBXmYDjXvK4IAS1
	aJi4UcRFiCnwUHtyaTUPq10WG68taNNsvq9lVz/JM4RUxSKJ+t+t34eWn8LpzvP5cuCGQ64cyzc
	KkLArMkHlr3XHzrBcvncQ+UBrMBL9ACzVLa+yeBxi+SzlhfMAQrvCtax3ufwvsaarBjJvtnY02D
	m9GH/CIvSSQ83rdJnXSCHCEYHxfgMcEhnjlnLUHdD2tqQ2XImks89yAM8FzcLf6F3wNux5H2fRI
	qN/ar5E7J4o59zy8sUUH9xjFUwd7bJvajD/JIwODoQdG/QjGbf1xQ8sEmAK8lMWNrWhRmvmqCXX
	RwPd8fKrOnp8fs3TT3ZqipGU4GjnV1F2XSA48x0lS3qBx8vATFLpMDIGJ5LvN8lrz6ug1EU/naE
	Cwi5TiCVViYyHA
X-Received: by 2002:a05:690c:112:b0:8b5:d95:da05 with SMTP id
 00721157ae682-8b5f596eefdmr54566397b3.5.1796608276088; Sun, 06 Dec 2026
 17:51:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <20261207013537.329845-8-ansuelsmth@gmail.com>
In-Reply-To: <20261207013537.329845-8-ansuelsmth@gmail.com>
From: Qingfang Deng <dqfext@gmail.com>
Date: Mon, 7 Dec 2026 09:51:03 +0800
X-Gm-Features: Aa3M54qTdo4VX9G1yxyL8SZ5EmtFXzKfR63isrjyw9G35MQfbjo2MR6SjifJZpY
Message-ID: <CALW65ja+=fk1hcEQn3fqdoywNNGJu5etAYzj5cAu30N2FC6+oQ@mail.gmail.com>
Subject: Re: [PATCH net-next v7 7/7] net: phy: mediatek: add calibration logic
 for AN7583
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, SkyLake Huang <SkyLake.Huang@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 9:36=E2=80=AFAM Christian Marangi <ansuelsmth@gmail.=
com> wrote:
>
> Similar to Airoha AN7581 Switch PHY also the Airoha AN7583 SoC
> requires dedicated calibration and tuneup to make EEE correctly work.
>
> Airoha AN7583 differ from AN7581 by having a dedicated table for
> calibration and additional EEE logic tuneup.
>
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  drivers/net/phy/mediatek/airoha-ge-soc.c | 231 ++++++++++++++++++++++-
>  drivers/net/phy/mediatek/mtk.h           |   1 +
>  2 files changed, 229 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/phy/mediatek/airoha-ge-soc.c b/drivers/net/phy/m=
ediatek/airoha-ge-soc.c
> index 86d675cf80bd..e50eb2957a17 100644
> --- a/drivers/net/phy/mediatek/airoha-ge-soc.c
> +++ b/drivers/net/phy/mediatek/airoha-ge-soc.c
> @@ -160,6 +160,106 @@ static u8 an7581_zcal_to_r45ohm[64] =3D {
>          52,  50,  48,  46,  44,  42,  40,  39,  36,  35,  32,  32,  30, =
 28,  27,  25
>  };
>
> +/*
> + * 2 chip revision
> + * TXMR or discrete
> + * 2 MDI type
> + * TX AMP test/TX AMP 1G/TX AMP 100M/TX AMP 10M/R50
> + * 4 PHY
> + */
> +static int an7583_tx_amp_compensation_tbl[TRANSFORMER_TYPE_MAX][MDI_TYPE=
_MAX][CALIB_CONST_TYPE_MAX][4] =3D {

Nit: You can constify all the arrays, if they are not modified at runtime.

Kind regards,
Qingfang
