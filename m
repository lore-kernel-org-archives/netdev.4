Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931089;
	b=ffykUvATsRqeyBlo2B8Ehlvcs304YVPo3zYN5KftZM2lXtb5tZrpyEEWIYn78BohGwpT
	 50zJD6zbDig1alQlVV4gzn0NwSEmE/v8bUejs/isMQ5JE+eLDQr9FTq10DO0r53YKH5oO
	 tKH8NmKUWvMqpqruV5gZnbnBR9+lji4B1UfLpbGowKDi1c1ZC6rYLeevTWFjpm7fRsD2u
	 E4kFPZoGZQP671NBhXR95hrQTUw50cBmIt01Fl3dkkX+fTAQFYWblaAVOIt7NO/6cR4uR
	 OhsunJNS3SdT45ElSLjF5sa0th8LOBadrjdEVh7mRJYBamhOIU3k2NBcR074eHElYCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
	b=0eg3v3UPVZMOYGeNY/fYcMESBhQr7FxX2pIbeg9r6g+aE9NYgkGErbn9+RCSaH+QMaqy
	 kay+M8dxtIUhzVU8ygqpzEwhrbuFIS3g7ozZs0H/ltnRxx69TS/98dLtyDOGwahs0ZhKa
	 Gaw6NAxUdgvK7fifsA5roFCRYhHPtZ98kp1bWvCfmNyDeK8uNBWCd0zovBhV1NDHSG9WK
	 trPCx06MAzoqb1XnPBHTX73oT48leGieJYxcUUBavJbjrvL8EgCM/nlV7nigD5CwIO2Ab
	 1tSiWmWBYefmFm/F+ssx4EPNAkZcinypi0Z16q7+37Dk+DllyosAMJdrB0HEgNBybiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RrLUDnbR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B11D606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B11D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RrLUDnbR
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so1908a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796931088; cv=none;
        d=google.com; s=arc-20260327;
        b=JewkMaAhu2XsU6X9MX+zD4JlvUI+fi7+fP5l1n8doUqHB0oYjdr8D9g+Q3sLdBpntv
         lMCwMSCQzRIQ1JxRzaAfJy3n7GejMpZcY3W/AkzT+h1gO3NdFxdJOjn5jPSmWvnrL8Q9
         H6cb6ZgyTQJbfb0wYdPzseDRId41PtTO5ZrTsvsA8syQnqD3DYF8xxVVaN5dcEJysb9T
         9VUIq0J9nKAh/QdwS5ez+uYiAP9sKI9HKSGh6hxNjI5wcnrdWBMTENmY8oHgNoTU5lt4
         lrP5VMKC5jjVQrLVLPBRBo4xN4qCU3egaeISHrQCRXeUC4tTx3tBmjoZAwkE1kusXhfp
         dm9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
        fh=/unz7KPhqehlzc1Szk1fFzavnCCK+Le+oYSeaYR+8d8=;
        b=MVYqRUomHl5Y+z01Nnd+jPtCo3yLTlbkiMC2121QZuVtsnCrZcwFLSu88hA49gl/dg
         XTNBetran6RU984izBvC4z1zS5gxxskTRjtDNs00ecsFoXTAsFV7r4WUO8X2UOer6vbZ
         dgxY8fy0OkpWbh4yfyLlKhX7CkAt7VRxBiJnaxwjzuMkLzTT6NO2mSOy2dCf/wqF9M42
         zOrUTGTf8al7OmM7MqH0+gdLTbwCeNcqq5b/tokQu0HukBsiDOeEYin2E2FFqgAjyIcr
         HA/ALlFkPNCyBbXG21YyO5L4AYVVA5NOX53l9HU1MxH52ranM/S9BDGXFgFBDkYMLkRl
         RbYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796931088; x=1797535888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
        b=RrLUDnbRojV+zRT4nusHNPVbiEOexMDQDaTBgr+KZZDqE0FPlscbWlADaBjIXFbxvO
         LUjdBVStCxKeljazMuU4iZiFyTgM9/N5t8YPLBVZQsb+2T60ASKY+pCztPditu1VLE16
         LoUwIyQ8G7GClUpHSIz79xes8DDf38sXtAhC8lG64zH8cz8CIVhx2MkmCFJkiYbZx4s1
         9iy6PqtVft+y0mFkf3jX9hb+DAJ7mcggbWlcApClHgUE7cpyVNwCuCYxWfmEsykck6hN
         W8oy4sCkBJEoFSRulLV6u2lCH1XYsGwhHEIHx4mYy3r67m3SmMOpVkXxl0/aJtLnZ4vq
         b47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931088; x=1797535888;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
        b=wgCeVH9D0dzA8YOH2Z92G8UjQsf6sVjcfjkT9ego+eTzElzbm9QRoZSvFtH8fLfeFC
         mAtGta/xb3uXbpu+W4MncmFk8clPb8yF0okdfbyxmAkoG/FzfXSSAMukl7GpZQfQSobT
         rny47xTWrz0oxHq1ti+i6+/V+mY/ZocJf7BHBvONVfrJSQX+CgjW6FvBP0NvB8hhg11+
         5FxdZNtnwvZtK3xxY1euM2LD2BP+GfSuaFsnL5kRD9h26pORJNJu7B20M9ip+YWylpc/
         ZC8zMnH7QF8Y++QmcojHGHVPiAfWCAo1Wugr27aF0KOWp5PMYtQ/MEKl97MxkZKDWtOc
         aZrg==
X-Forwarded-Encrypted: i=1; AL+hErGGy78vONwqst/UQAbMZ47RWGvJridHYf+Hyu+gs21PMOu4EGy1wN2h9oBRD1x4E8ajeBncaUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjqFJ2/oVX8KnHLeJ0URHn1H7H5V1rkF+9IFswLKifZp1LTcvh
	G48gQUVQ7rtkYOjhrOwxtp/pOUS6I26tcZiqdPlOhinMeQQ6ZaPNQsdop9FKoXImoj8FdFmgRAX
	dZASI674nC1jEMQV1yiGcA05FPs3DxRDgGdDMlXEm
X-Gm-Gg: AZFdTZf78r9PeM7NaBEYBsUpPtYbvr2mmBdW52q86WYGm3WBamvTVcoXxO9aPTnea2g
	WZwaqicKdVAGvEpISoqo6xC409NkxBA4P2PZujdASsinQWW5d6B8cvkyaxG5ppbPpsAbyh/gWBN
	sGT7aNBK32Ls3hY0YzImWTgKgRsYE0/D94ESWU/Cb2mXa6aoHHbCJ9vwYS4HAB+genWmEcHbQye
	kfi08TJcqLl7/Y71KkomUQUl+pD7hG0PX+L3sFzhWoiq2JhUUvqsRgYBOYkuF8bMFhFtLoXu6B/
	M/hGpc5GBlPcOFeXUHfgtyLR9sKR4A0ce5mJMtJHtc7fqR1dgKj0uITue0iV6HgO3G2QmDSVc8c
	CvKv3gwijnQ24a7oUoheqBu8s2ZN905FcsOyuqCWRd7J/LcIXj6UeH3WBdqnV4WcuvaPPaTNnxB
	qS8dzMI6Lqbww8j5xxvVaFNQFKT34BqHDVjeOu81IuP4yRrUEdqLU4xa8OI94CF7xNwhSiBw==
X-Received: by 2002:a05:6402:c6d2:20b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6c17719c074mr4727a12.2.1796931087348; Thu, 10 Dec 2026 11:31:27
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206141144.713822-1-r772577952@gmail.com>
In-Reply-To: <20261206141144.713822-1-r772577952@gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 11:31:15 -0800
X-Gm-Features: Aa3M54oxU83cdmkKyWBTj_7Sn1kwHI75LM98MdDWKtY-wAcwjmY-kbzcpxxxp3M
Message-ID: <CAHS8izNs2S3QfDoaE2DqvzifXsWb+NuepezC7DCOTBBK3uhN1Q@mail.gmail.com>
Subject: Re: [PATCH] netdevsim: bound port_count and num_queues in new_device_store()
To: Jiaming Zhang <r772577952@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Cong Wang <cong.wang@bytedance.com>, Peilin Ye <peilin.ye@bytedance.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 6 Dec 2026 22:11:44 +0800, Jiaming Zhang wrote:
> +             if (port_count > NSIM_BUS_DEV_MAX_PORTS) {
> +                     pr_err("Value of \"port_count\" is too big.\n");
> +                     return -EINVAL;
> +             }
> +             if (num_queues < 1 || num_queues > NSIM_BUS_DEV_MAX_QUEUES)=
 {
> +                     pr_err("Value of \"num_queues\" is out of range.\n"=
);
> +                     return -EINVAL;
> +             }

Wait, bounding port_count (256) and num_queues (4096) independently still
lets "0 256 4096" create 256 * 4096 =3D 1,048,576 queue pairs (>2M rx/tx
sysfs kobjects) in a single nsim_drv_probe() -> nsim_dev_port_add_all()
while holding both nsim_bus_dev_list_lock and devl_lock(devlink). That'll
still stall concurrent devlink dumps and devlink_pernet_pre_exit() past
the hung-task timeout. (Same concern with Hangbin's suggestion to double
them =E2=80=94 without also capping port_count * num_queues or picking much
tighter limits, the worst case just gets 4x worse; AFAICT the highest
queue count used by any in-tree selftest is 256 in tc-tests/qdiscs/mq.json.=
)

>  #define NSIM_BUS_DEV_MAX_VFS 4
> +#define NSIM_BUS_DEV_MAX_PORTS 256
> +#define NSIM_BUS_DEV_MAX_QUEUES 4096
>  struct nsim_bus_dev {

Two things here:

1. AFAICT new_port_store() -> nsim_drv_port_add() completely bypasses
NSIM_BUS_DEV_MAX_PORTS. Writing "0 0 4096" to new_device and then adding
ports via new_port only checks for duplicate port_index in
__nsim_dev_port_lookup() and never caps nsim_dev->port_list, leaving
nsim_dev_port_del_all() unbounded under nsim_bus_dev_list_lock and
devl_lock() on teardown. Shouldn't nsim_drv_port_add() enforce the port
(and total-queue) cap too?

2. This hunk fails to apply on net-next (which broke NIPA contest),
because commit c153da399354 ("netdevsim: support devmem RX and TX
bindings") added `struct device_dma_parameters dma_parms;` right below
`struct device dev;`. Please rebase cleanly (and if NSIM_BUS_DEV_MAX_QUEUES
is only needed in bus.c, it can live there instead of netdevsim.h).
