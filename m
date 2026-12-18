Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604760;
	b=yBTp0M6WKT6JTSfMiohymvHINgm/1LsJBV6I8g/KvYSb9Qx8TYlZmu3QCTbxabbfh3iT
	 kH8HUUmoIifzJER3/C0OMtGmm37lM/BrsoZ9KCMvFSWH5Pq6NFw0Plg5j172RDPl1UCDO
	 Td6kRXAcuBiYub4BaX7FacM+znpcUJznasUUyRyQRDLoEhlmx31KZPr0PvH0WSX0pPS1s
	 hTTT4HhXAFtOqM9jc9QRntlKDhYqR5LK0ftRfGOO0v+lyD8mwZGWS/17876Cvxs5Tss+t
	 tzjBvM640ZGSujdrwADznhTIpnLXtRxL4gYTuOacqZqGyYCcqD5BDN9UUHwp+9qUOvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=KrX2Go7Bjydg/x7Hf3W8Yrhl4leuyhUMi5cyfo1nxP0=;
	b=SzD7S677P9n7ToWXC1htXZ2NO2MGzmlD20VXYRg9E9gyhMHPf1dHGlYdhn834DX9x/Ox
	 aGY/GUCrbiKwWj0R8cgqhU2qEDDS+bpE91OKW4qcs5MFZN5lUi1MaziYtOdG4+VeEynRh
	 NtGe9krWV5kv6vQGx+xWXqZwBSpsKjiQZB5CpChn7AFsaMpE4oUAbOPj32VvnM4ydulrB
	 UQhPdMawdUGLZ8xJO+5MGx3c1Xvd9xco9ANBPYQbu3yAKVu9mFjMBUuTheEYAvU04OqC5
	 dAHWy4ogR42GoykdcffFiRA2ZxIz9dJPct0bZIC5U3N4pc3vj5Ob0zg+7Z3JDFEbCOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKgLSYgX;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607DF606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607DF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKgLSYgX
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f066274caeso11454075ad.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604760; x=1798209560; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KrX2Go7Bjydg/x7Hf3W8Yrhl4leuyhUMi5cyfo1nxP0=;
        b=ZKgLSYgXM6M2jpntmKiF5xQqmQWR3m8ELxbQK5bfFlPUjSY0xL3Cm/VnAP86ep6QTP
         lbXJiFaLKgU6qBsArYD6THCgyW2kLIGz0nbruBHu5pu3s5eZrLzwL/Z64GcV+RwKl7j5
         L/FWFExfc9BxqEXR/9rIPOImCj0xvv38HIB8RCFrDM3Ms+Rqu3UH66rvbBooxCql0Cee
         6Fkugl5POQ/rh85+j/0YOCvLmI9nv4GameaVx4cVxrS/Rnn1XznSN+kemTYr8+eVsks5
         qqVpl/6ybEV7+cTcjlubgcFtaCrUAhIB4v3i0vX7YEBaMKm+FDRgT620NnWkcRiu0CRF
         bz5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604760; x=1798209560;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KrX2Go7Bjydg/x7Hf3W8Yrhl4leuyhUMi5cyfo1nxP0=;
        b=PpTxacYExvqFUYZVv+lz4C/o2z1G0llNw3yXsuBytuKf4l61zfC+dOLOQCENE2jvxk
         kqQ5qSMIk2pbQuxqarWCKLX07pUh3W68OR+F0oZ1ioI8Pehf7VOT+A/PKOjE15adc84L
         Dm66CpsPBcf4PMyNhD7Capem689pN+YmAUd7o83r3TtONK6pNvivbo/uTK+aKzQTNwKv
         P4b1oQAyurA1j8aXzZJuH2ns+QHWKfOuDv9NNizmhax638aXm+3BiJ5s3WPu9c26V7J8
         RE+4Uv7F1tqj8/xTDRIinwBXLtlIuYg5kr8gMHh+okGnWkpyT0JpRuAM9o+Lc9zbBsMN
         +rpA==
X-Forwarded-Encrypted: i=1; AL+hErEfEhz73KCcLC5N0Lz5EDr2sDSpT6G3wWYKjskx5rLEt9p9ClmqAKPUKAN11L0Pbt5VhHi0CyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvvF/LoM6UzorZKvKOcm+4eaKKR5pvnoK7Q+Y+VIfgWXKhJiSl
	s8HMWfAUiAxqXWHMjlfMQNto7Mx+I5YI2rF0/TiUrlqcq/flknl/tx/y
X-Gm-Gg: AZFdTZeUyIo267Vn22HDZquwOCLvM1zGB3za+JS8VABfGPtqeEG3or2/s7MyED0fXgZ
	Olbyy4EweSZem6eGg1pOgmHj5Q7ofT+LV/q35k7+VVlllRGOVS/aCSu5RoDORjdteBmoUBsShuM
	svBbDk686PtBWfdRMIYBD1gS2G/T4cItuQ3qXXwUZJU+v16EcPU//5uT+bfWYaQJsRJOifD6/6O
	+jWNHXkyTNzqUeR26FB2kNGF1h8zR1078qj/YRxWWPnV2ATEszvhuliO1nlSm7yaaoVHJ3V2je8
	C33i+Hd1vv+vlNeUAu0ldXU5IJ/m8kOe3/tGeToVF1w+oNbgGiqItlv2cy5iGbOJXzDp+qnnOdo
	hCUMhxtSjR4GQMgKpHYXoJRuXuDBpsFpD7PLRZPlv2S43H090Kwau+NlL8if+d+nQ4rjhT14db4
	HkscBszi9qQJgcLC8YjkQxUD24LoHkyLOim/HuuEN7w5T33o720mWrbnP93yrX4zeC2qPX79w4p
	8NbdDvhK6S3EpGfwotoNfMa9N5lUv+QfneRpa09erv1kUVpt2wa1qO0F4Uhkux4qtFQAViVHiXZ
	romVrX2PVhRs8oGXibEAu3sWLjzKtVASAnt79DywQYs4Q8vSG2rPJtJwWH8kwXOWyS2XfB0QWrX
	M
X-Received: by 2002:a17:903:3205:b0:2f0:59dd:4d07 with SMTP id d9443c01a7336-2f548cc4993mr52873645ad.38.1797604759456;
        Fri, 18 Dec 2026 06:39:19 -0800 (PST)
Received: from localhost ([172.56.104.86])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm98582295ad.64.2026.12.18.06.39.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:39:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 06:39:18 -0800
Message-Id: <DNNXPDGEITTZ.3Q5UKGKHPNYF3@gmail.com>
Cc: <mail@maciej.szmigiero.name>, "Sergey Ryazanov"
 <ryazanov.s.a@gmail.com>, "Johannes Berg" <johannes@sipsolutions.net>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Abdun Nihaal" <nihaal@cse.iitm.ac.in>, "M
 Chetan Kumar" <m.chetan.kumar@intel.com>, "David Westen"
 <davidlwesten@gmail.com>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net v2 0/3] net: wwan: iosm: send the host sleep message
 on every suspend
From: "David Westen" <davidlwesten@gmail.com>
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261124172627.41847-1-davidlwesten@gmail.com>
 <8a69bc6b-b00b-4906-9be5-b2ef633825d8@redhat.com>
In-Reply-To: <8a69bc6b-b00b-4906-9be5-b2ef633825d8@redhat.com>

On Thu Dec 3, 2026 at 1:29 AM PST, Paolo Abeni wrote:
> Loic: could you please have a look here?
>
> Given the 3/3 size and the possible behavior change to me this is net-nex=
t
> material.

Hi Loic,

Gentle ping on v2. Patch 3 removes the doorbell path and has a new commit
message, as you asked on v1. Does this look right to you, and would you
like me to respin it for net-next as Paolo suggested?

Thanks,
David
