Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623128;
	b=hXHEjXhuFBDKYTEjLgNLV4jVcqadRm4KEZwBM8xm4mW/n5q7pEJ5lK/8Q0WLem+MfBAm
	 BrhG+0AZiRKELJls3lmZSUnuGg8u3ey5DViEDYxiKoD9edpQXUal2T482KejiTBru1SVI
	 5SbY+C75pC/SqRi/82c1XiVkdMAq0JNNFDKUwCenqJyXTwk9rjhYSWa+RAXY7bcI70W/H
	 gXKZk4RMNKWVrJtpoYSjQBZyQt20aX4ppr+HNCB/fNuhJVgjF/91bNPw6296p+ZXpH+83
	 u+9YIak4r+sG2BURifwgam80NZ5C9PoNR8QBY1pV6GUYWJYxe6lKTfC7fVruvyxpN3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
	b=pQ26r766AXPiFBo9rU3uKbL+XqexncAMhE7wRkGsGjhNxq1TiPXcFPaixkvHTb6KDIdB
	 JCw4d1BaSqMeoGXPkGPF4joKUU3TqfDuHRkn+mmQDsJ6GLD7ld6tD3zXxRjP/mgD9waep
	 uVkb73nSbHFFJl3WpgVh6G2k2wJ7c5sqe9U8ETlsaeqwdTXx72MzaeIQKKtiZW63OYASa
	 ky33aYxK8vSV4I9yVuRiOE5A/YafB3rlQF92I+5EIkWA2mR6RYebG4E2Won6ATd6n05tS
	 fl9EkAntdSmYWcdYfJCj/+VhacP3UVDd/wYL2Fe4lLJs8AYVxQ/zigISqZh6BgYnj2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lB/Il5Xq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FAA606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB/Il5Xq
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c554de631e7so132391766b.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:58:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796623127; cv=none;
        d=google.com; s=arc-20260327;
        b=TI1WLYd8/FwbGQocWol3DYeZKSrRttkG5KFq8eZPwDDcFMlpWFemvEN/vVpXLumwWg
         Jvl0mNokBJTt49R1X2vs8WUCylrANmnpvw8tkZDAgynyiYfn6/8Keony1ACPG9MR4QJs
         /JZilcFDFK3U9TwwLVpUK/WyPeBag3MckY/Zk3RvHno5dX4uZVvqEMoS0Z20QfwFnqKN
         oTbEQQbBeSlgawYn2Olk+zEANZ+C8bZcWzCjDngf0h/qmw6I1hHqXoCuRhW/89X6Dh//
         xZB7fYNbvQiCzXYfq1oMJUPe9mtndQ+JoXFC7H3nCDD83P+XPuEB8JmTxoXnp5OA6ewT
         0QTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
        fh=cJa+yW9AnCLavDvBePrCDGAx0thGJB9iHjbOckBOvRg=;
        b=Nvz6SVT6EQ+oEE1QZFaX6YdmOTRD70aUTGw6li+LU27MHWhyZN5E7HGp20rO9Dqpy8
         jKLuoN1RIkLE3H8EXpzWLzKso42efG8LgSnudPV0pf9jFUPDuS8K59+X3HPmK4M4mBBR
         TtOfBXJ+Z269xqElTtnksciZWHi62tQ5dnHvGsmhYXmoS79RHHvwoVxhRQgiIlVAb7Sd
         lzU4bCDCJBiNuF3OrXE5YdjCCizQtmit5xJKHI/yApj0RLUbkey8fLS9Mj2RJtlkdPES
         cz4D1qj5usjg3X0AFzEqURxaIE4+tPHbpBpJjqo9hCVTptRu+6mZMI5fFA+BlmHERJn6
         78Wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623127; x=1797227927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
        b=lB/Il5XqvG6aXEivl9zctZnktrHll5SrORMvLcK0ylh07/fDoGitp4MR93R25ykiTS
         pg8W53czMK9/LjX/ZTJf+0rIE5vRzyJtHVDmlS89iiag/E7U8uAk0D25yhzXxB2J3jzD
         rIipO85EYSzxsx2xS4Kypgy8OgDzy8FHG5gsQ0RnHrG3CE7I9u53EveuQ5H4Y0E2CgVT
         9Qo05/jD/fpdSRsZdQ/RKlUWvl5MN87aPkB+pxqzFiaqdZKd2wAwqRQNAAwJWnBrgbt7
         faKl5HshHE3++fl95Y9JiR9/mBK2bhBdRKlfiEQ9YxWiA5ObhwUBH4QTwXh+7scrHSTZ
         vwBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623127; x=1797227927;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
        b=jJIU1fOae7aVzyaEhamq3w6XbV9c+lDvT3vY2U9C19IfKkEcJ+2xtBOZmoxeskfHoG
         SPEtSVkxgaFDxP9xhiRe7cee+AYi8n2KbimKhE15U0iG0CS9vXylluvgMDiLWNXrIk7g
         xVrPlT9FmBfB2P4nPqzrOQf67Lerhwj9bxibkIju5wjOrdUBgarKAveIMsylTHLqKNEj
         gxueAQDbbVb3J6xgDrkNvoTU2DcZoNak/vG6seFbcnzJ9LOWZ1ajOAK/5FK6lDGWGn1m
         noS08IuK+hj9ZlzoLmiMl1XHZ45e6wykZwtX4EjwuuOh2CYWG1ZelV7H0sdQPjSgqB7N
         ZvjA==
X-Forwarded-Encrypted: i=1; AL+hErGyrXr5CitMi55WUgKtxp/RwJLPibq+T7zGvEN7v84wZ1vOditWRxzzjg77bWn5FxxAcogNd4I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VBISD8xo9rJDtn8/2bgqYTRQ63Pwa9wAcak/E9hMshnIvfHOw
	W0jZZ8B9qTXVu4BhiMM7sm0lz35kQxxsUVDFBeJfGj+ubsnQndV1wACV/3q/vMz42yLYAA2+vNT
	7IsdcOedHQNnPzeVUZWbLhHoxMm8N4Nc=
X-Gm-Gg: AZFdTZdN9ZTJmqoZkhq/neCRiAyx0gpA+I0lu67eNajHYXiaL0TGdIH9wNI3CavLy5F
	NgpuOIcXE9MTdtVKDxCV0SSMSDrmXlb6H6C+v2harwv/ht7dkq6Ld9qyRRA5YiH9AYGz3FNWJfn
	lucymFC1ngNVGtTsCxvVNoRih80fBDQJjw4vzMxwpE9i47hGV8W6P9HdAzq7sBe9n4/PukfeQSS
	7mCnQwlT3EJ1DOf1BllDqLAs3TrfNywXThXcbocnguYjpCEtIonYMeEugRSuphp1gZO92i+TD8O
	O48N0CMEdo3DiaA71pnejdj0F8sT/VwE0uWxt5g8HLpkJTeT8uhRidz+5GyUdwL3ZQrD9Fvm0SF
	n7p5U0iXFCRPUTavFmzbxxvT/LVAzsOE/r4GytA==
X-Received: by 2002:a17:906:d555:b0:c51:24a7:deb7 with SMTP id
 a640c23a62f3a-c52619f67b3mr577663266b.3.1796623126657; Sun, 06 Dec 2026
 21:58:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206141144.713822-1-r772577952@gmail.com> <179656663468.3307.11499309691064967391@kernel.org>
In-Reply-To: <179656663468.3307.11499309691064967391@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 13:58:09 +0800
X-Gm-Features: Aa3M54oQdyP8xEGn82c2iF8aUnCS37qFcS5Zdzb6h8meydVLUzE4ShGGuukCfMQ
Message-ID: <CANypQFYZ9o1h=cucM6On=NMk9uLRFsBoQ7SOJ1v_DPPe+xGM6A@mail.gmail.com>
Subject: Re: [PATCH] netdevsim: bound port_count and num_queues in new_device_store()
To: netdev-bot+sinfo@kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Cong Wang <cong.wang@bytedance.com>, Peilin Ye <peilin.ye@bytedance.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<netdev-bot+sinfo@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=97=A5=
=E5=91=A8=E6=97=A5 22:17=E5=86=99=E9=81=93=EF=BC=9A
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

The issue was found by fuzzing and the reproducer is created manually
with assistance of LLM.
