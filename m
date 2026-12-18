Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797618672;
	b=Qpaa5Kcl2jSrPKroRtfZKVGSVVKrvuFk/uUnMW4qnpXCbC19JBnfTeK2pBZM+jjz1kNK
	 g1xBdm7S2ossskkGtwj2/HYhCfzOvoujzlaMOPfU/U/wM95m+K0akrta2zQt4ovWTk+n8
	 NrmUk603flVhoIGT/veGJ+g7fRSsz9CG+AeDpJtP5DR3LBLyByleczHB6B6gEgdt9MH5+
	 hKcfZzbxvT8MtO+Cc4nawisoylRwFhdc7jrpcgGeQXiu5PpCGQbsbf5pDnV1tcjHEG6Eq
	 NCEFcM+v41yv/Ff5EZl9bxwgjDMmw0aGHXHDeMqsSXp4kBKH/35KhXeRuCTX3FfbZZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
	b=Z4ew16w4A19EAzWQZvrkIlVymxocuagmiNC5TC+tboyl6HCrMlA5x1rS/ZqCkvhn2aSk
	 WIqwl5iPe61jVK/VqwBL0FnSfVfXqErDcyE8ErWS++xPJGPM1czBL4lGdj9Nk2lyzn0Sy
	 BJsmQVOj3svYxCYgmePSbUuGQDixRlpLinQX2KggYgOSGdkv4YUVX8R0xaSdvAK0yOlcO
	 l+w8cBtMQxhJ52CxRIisDqVgqwB02UAN9xRlhiRf7PZtaneSW3BXrQC0/DCCydugbZx8X
	 2sIB+GvANiUdd5lYJq+JVzhIqsQPM8f2ydIHktkQaZeiKR2FoG8jZD9tNrpG7/S+CkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Agho7Fgm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EDB606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EDB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Agho7Fgm
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-50bbcd8b12fso1405451fac.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:31:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797618671; cv=none;
        d=google.com; s=arc-20260327;
        b=RiiK1lR+BkBJPu7NqohmxUGll/+i1nMURVJRSbykoU9psmm1DskFEqZ1B+ZFQW6iuK
         ZWcCXDD8su9L3OnM1gNu2XUhRe/3kGoticunoi5hZXkbCWe7w5+3a53ok5fwsqmMPtKW
         6f1KrTPp4pLuV7rsWcVJByQj5WRL8eJTXI6yVgXkf/BOJO5LY7pUjVZUVZsYVBgIqwKD
         ByRNfvAHhuv47Nlr15da4c1W5gANFgI+nAKGg+v0nWRuGrvm3KhM7zuQzhc02WGGdoOu
         XoBXEMtSThfn3mZsVMs01NNWAFhSD+EpNVkjWaxBfAhcwKO9urDVNXy89PnTM6ENbhgc
         dWFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
        fh=QGEMDBCbhWaixZAeuS6+/mKnHthtyDaPY/IY6DWQ/UY=;
        b=Z7qNDGcI7U4sNabn9yqNJsnxIERVcjjRyDwKokKw5gyj75+8mY3pn4LwWJpmAvSSRQ
         1nAiavl9CPSiBU8VO4JGzyLGZqHauqhqWYFkEkpFRHrQkBcnmce3MuDvtlOS/s9ar2yS
         39FspvwVsssaMLKvDCZNA6KAQEmvgzoemawLh08MtnIZx3Cz6YL55/Ns8+rn6T9ppdHn
         tcIOpj1bIsMOhYfTEzDTKmilXwgRy38+nhAjwZwTPvaAGDSz8J0qlHH+EKWn5GuNkkoT
         D3sfziOT6TP3tyEJ+Kh/81ww/eHDrebd2d1MOa2icZQFNQvoZczpgANt6ttXuraV1MgH
         /vew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797618671; x=1798223471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
        b=Agho7FgmvCeWDMBFEJrVYFuRxF6vfnOfki87hRho3j2zOqMU8DarmLHIianrq061Gw
         FCR8/7KWcSh/0rVa/jxjnpjbwurg+BP5eFpII+k+//9d1C1dO0ETHRezfyX8bKOq2HIN
         27XK97QsclgH+eea7QCNj66WNu+XGjAv4zFYw/WaacN9+uQZjvKjQmjgkdk8LxLK0nec
         Zdw275ouJ7DPL/nj/LYs8yWgAsmdPSQ/wm2kG33vTQAW4nA63XvQTu3vcxA6zYR3RFQq
         nJDVo/Jp33HZKEY2SbUbS8aoxrdj0z49cArKvAfhhDX+l88VyAJ96YrhiY4gF9UuMfkC
         cJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618671; x=1798223471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
        b=fpBMylnHNUVGgjiLj+gbpidu0pL9xjk62ykXKZR6/jLiWVr2Q6q8hN96nO4O9t47kP
         MNdR9kkYb+EzdhFfTZy/2b9Iigp0HB/KiipbVkx6d8pRpbGLy8mX/dzRexjeCnkHp/8i
         4JwWE7StCfgr5qkvXiJtiF8ycL83Dqflo2lQxQg/5ZoqwTswHDTXh7lwsta84E66wELT
         l7SPSp0fh1eXMAxHisxHapEtnAhisLxerrS10NzY6ByybD1+BhemTBjgHfrellr+mnNA
         GilxzwUfl6G95xdH8cDyOo/igQFj9nwDeY+zu4gXyD8RKlWyMLCIrDzw8B3QCNlFncc5
         WqhA==
X-Forwarded-Encrypted: i=1; AL+hErF7DSd5JC6ysiKy41UGmJJB/cfEBxci8I4gXUY8sOQWGZQezmDbGgSoGBLvCd8BrX2S6DbLsUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKxTQ/7GCkgFuEz/b5ilFQ+ZSmfHVp9HEM1/QfZ0dy+UywTLts
	cLhgp+LaG5ae3O7bKInDbvKsQ8Zjulv4hmALI7SPi+9Yu1EL8W5g6NU88nrlOy02z8zFtzMVcQe
	YZBFHXqdDhmSsC3gt8JT8DaTcw9EUwUQ=
X-Gm-Gg: AZFdTZc1F+j5s8tuhNe2vROu9tIZ5LmHCUhBAkH2aR15fjA9lPoabQJT/OslLXLYRRQ
	75BAxRkR5rvKR2YKRUUqiDTD4Pg5yJy0r8W5jeb+IOtU8CljZh6NgrRMZGe2sMktOmE+DxrnUW3
	HFu0A0QErLGxSCtPL/Z3SrXE78KbMe3B6938xB4tkTrPe+zR+1lqxW6xlk9U5GQzdRZp3pKe3kI
	BSKD575ESDexfucVJ5p13Su4K+l9EKFCqDc+Lur4ZPBWtAG63tXSYAJGqd/TY67Er+dnlMyPGmC
	Fpx65EYeoDHxrvPqxGr4smyYiFLWFmH1pwnlXI/HQ2xCx61bBMkoJEmNktuLcJ+QvE8ROuLcebk
	pkpE6/fGps7oWPLyr+gyY67iYl/4R6dz9d/N+b8ihPgzkmTM3RSC2Qs2scO/ZUGbJY/1qSe7TGH
	vzbu/vOrorhkrhPzWnuAqF/y2lNXkhI8E6yuVMjb+3UCEmQ7KJ
X-Received: by 2002:a05:6808:670c:b0:539:e1c7:c04b with SMTP id
 5614622812f47-583c07c055fmr2413087b6e.51.1797618671221; Fri, 18 Dec 2026
 10:31:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com> <20261215064004.2133749-2-kyle.switch@motor-comm.com>
In-Reply-To: <20261215064004.2133749-2-kyle.switch@motor-comm.com>
From: David Yang <mmyangfl@gmail.com>
Date: Sat, 19 Dec 2026 02:30:33 +0800
X-Gm-Features: Aa3M54pKitRzdJTHmCfEJjFgqDNHcgigWNuvujPDkXNwf78GeF6qlt1GIeKbncI
Message-ID: <CAAXyoMMfu+z21JwE4UNW4NXfjgerjxfhpnhP5yRa1+cD37q4dQ@mail.gmail.com>
Subject: Re: [PATCH net-next v19 1/6] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	david.laight.linux@gmail.com, ming.xu@motor-comm.com, 
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, 
	sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:40=E2=80=AFPM Kyle Switch <kyle.switch@motor-comm=
.com> wrote:
> +static const struct yt92xx_series *yt92xx_series_lookup(u32 major)
> +{
> +       if (major =3D=3D YT9215_MAJOR || major =3D=3D YT9218_MAJOR)
> +               return &yt92xx_series_table[YT92XX_MODE_YT921X];
> +       else
> +               return NULL;
> +}

I'd rather do

struct yt921x_info {
...
    u8 extmode;
    u8 series;
...
};

so you don't need to embed the lookup table in the code and eliminate
series_lookup().

> @@ -18,6 +18,7 @@
>  #define  YT921X_SMI_READ                       YT921X_SMI_RW
>
>  #define YT921X_SWITCHID_NUM            4
> +#define YT921X_AGEING_TIME_UNIT        5000U

Is AGEING_TIME_UNIT related to SWITCHID_NUM? Better to group it with
other constant macros.
