Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897555;
	b=Xv1f4BZTXFGqO5sj6KN6D4EqHubzP1Jxrtqjwe1e802ys5cwqGGEV6o2x7K06WgIne77
	 uJ8PwyVmZY/rUYNb1n8nY2HHYWTGbhDz+r6U6Ef3/NlJ0rPKhYkCfjsIQCHNETOPjThpe
	 U/o1JarC+DD7xePLu9gSdC+dvrVmU1QQAbPmL/PT8mK1G6/FOy9g8Hm8uQt/q5LQHvti1
	 5ze5fZVAR4j2S6Aph+Vf5obuajcK44iWDDi3SoaK3mXpKss8Zq+hb5mcVDXQL9QAoUHRU
	 IuCQe+rn/pV93PSc0IjDQOaNyYf2mDuxN7u84uO0psuiGtulV4ucqlYHgp48VilA4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:Content-Transfer-Encoding:Mime-Version:
	 X-Mailer:References:In-Reply-To;
	bh=kc6hQwBSA/KZ9dtYiQhao6+6QEo6hTFwCsZ8u17o9p0=;
	b=4za3Lq8p8HpD+Wanfcla/H6waVB5QCwqEoESV8Pvas7S4vlJncLyrrMgjirziKfuWx6Q
	 Ue/yI9lOeturYdthRdJl6NCiyLyWNFiYlHB3vaHPSyranDFFax8EpqJpgI+9MazPoTWhf
	 u6UOH7yOGBN1lKUXriLdIs6fKVEU4kCx+hjsYXpIwah4CKsJfuWFpxRYEbexal8GSwwyv
	 g1O/6chfV9XtOtfZTAgqJxbDxcyXv4Cm9th4bnzdTN9QeHVBoOO234wEwx+XvmS0RvVH7
	 JhArbfCYEzMIacUYkjHzo66l03UFZ83ZSUXJ5hnkdXODelAmbmJOMPcC4rNi+lwLLVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=UiL6UjbH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01E7606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 13:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01E7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=UiL6UjbH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso61411855e9.3
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 05:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798897548; x=1799502348; darn=vger.kernel.org;
        h=in-reply-to:references:mime-version:content-transfer-encoding:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kc6hQwBSA/KZ9dtYiQhao6+6QEo6hTFwCsZ8u17o9p0=;
        b=UiL6UjbHEHDpf5uBtTTMjdK6qzPT1bi3b4lkm8TA8HjYy/Q5nCwOz7R2AQtjJ7xYMU
         mui+pM2vjbL9mvxv5j+EmvExhPc6jPpdSH0wvvyqGoohio/a+NflsGaHPBvEadfESlEa
         WMScZVAVtk7IXF+tkbAW7Ypm3OQaTKDIZlR91cz9DfQP84GwtERLYaR6WzTYD8XEpP/B
         TOUFlazBMCwp+8QS7pSBPl7Yr8RbZsd/96iwdLGsX2PTJBU09T1Mj/U3B5E4e1Q09Yu8
         uCrFrdH/uieAL5EGbMS7yVYlYzVPmItFEsgpT0AJa1oIDNIoKWSgWXf15uufiXD5LobD
         LsYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897548; x=1799502348;
        h=in-reply-to:references:mime-version:content-transfer-encoding:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kc6hQwBSA/KZ9dtYiQhao6+6QEo6hTFwCsZ8u17o9p0=;
        b=bpmmJMuwD/6yG9QCGzXNbwUmRb5/n5YnJcp1x94xl8/GnZTtFT7dOffG/lGCD1Q0oX
         pwtdubvqYmH8aPpLSWyl3xSWZaxqSLmzed1+2ZW92i6lG7ZyBLVjuhBJVaLmkJSmfiUT
         tS4ns0vT8Api3NqCx9MYiNGXQ2LsTRjTVkd6fqJGSTVLAXP/CTBbPCpfT0FssPo0MPvU
         pMvO16t0kNeQ2Bcf43hPUicGOs4P/La+U8xt/YN8u2Z9i+4I05dXU3N0sH6gb66z1+ge
         XJJWJLt6mftVbdbiOzmHvHVHmjOJX4W4uKEcLeWFCrr4tXY/lXhSu4OdBjT+XQy+Dkgv
         JwtQ==
X-Gm-Message-State: AB4q+uH8cgLQfJNMZx4O5prtpMNkrCA2loboGDxSb5aMNqxVZz7gMWj3
	5baAgBOOhhEgCWsZ+aIGkEkBiSuy19XvV0m9mrpVqidbW075Cz9Qa3p1uj5s7d3zzA==
X-Gm-Gg: AZFdTZdzIhNlfPOJTyhXVvemEeVZr90GvMEkng1Flf2bbwZA5BTVpuL3xIEHv5EJXyN
	33KsPFBLU2/mQ2jKJoOlykxBbVVmCIc24QWuGMejryWNhLqN7J2IxhBXWh/gQIS9inM6qrUwwjG
	5eiccWPiOnQOrxgUBkKgcLLcxOCNyVJX4bbNGrWHiply+MXX7V1t2DOoaiLmuauQtNMosWEw/UP
	EuaejX6AQ7xpmy22WgbPm22qDqG7ScHSxFsEOm+wI3Df74xAGOTQklOOfYXOTO8rmjpxjsT2oB8
	0m7x5hBczkD8yNDsxx0vAMFm0yGD+pSKcXvDwIFgCXP/G3HQd3jy1TAA2hUBvBw7c8pTOFupy1t
	c/6W+bTR2drlEIc0oQyiF7kVIsBr8ajRJehA2S21+gxiEGxesTCQ/iyDE922DtGxjdHXv/Kph72
	ZOmW8l56WaiOOW39l0jsBAcHs8jYHrdwNBVzZCE3we4W9vX9oZGSfuwp4EI8XC07wZrYmOCeSY1
	E3NVQLW12E1NQSztma+3xK3UL5TLsXH+rL4MAhNPbsZNisGb3lbtLg9NRWyE7i7knfyHAY/9AOb
	fY+YrSIMxbbLRqTbmwXea4QuRDi7qTUZB6gN+bHlh80gvHtTZFMfzdEsV4hZQeUr4y7OzOko
X-Received: by 2002:a05:600c:e544:b0:4bd:b2e4:98a3 with SMTP id 5b1f17b1804b1-4bdcf8df17bmr390057815e9.29.1798897547903;
        Sat, 02 Jan 2027 05:45:47 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm79731868f8f.24.2027.01.02.05.45.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 05:45:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 02 Jan 2027 14:45:43 +0100
Message-Id: <DO0NYIXHHBIH.XV49SJJR2FZ3@9elements.com>
Cc: <netdev@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH net] geneve: use the pulled option length for the tunnel
 metadata
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Nicholas Dudar" <main.kalliope@gmail.com>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Thomas Graf" <tgraf@suug.ch>, "Jesse Gross"
 <jesse@nicira.com>, "Pravin B Shelar" <pshelar@nicira.com>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: aerc 0.22.1
References: <20270101-geneve_rx_opt_len_once_20261230-v1-1-3a79ca8aa0cb@gmail.com>
In-Reply-To: <20270101-geneve_rx_opt_len_once_20261230-v1-1-3a79ca8aa0cb@gmail.com>

On Fri Jan 1, 2027 at 9:21 PM CET, Nicholas Dudar wrote:
> geneve_udp_encap_recv() pulls the geneve header by opt_len, and in
> metadata mode geneve_rx() reads gnvh->opt_len again to size the tunnel
> metadata and once more to copy the options into it. The skb head can be
> shared with a clone here, so a store through the clone can change the
> length between the reads. If it grows after the allocation, the copy
> runs past the metadata.

Isn't clone read-only? If the writer's skip unclone, then this
patch only covers the symptom.

>
> Pass the pulled length to geneve_rx() and use it for the allocation and
> the copy. With one length the copy stays inside the allocation whatever
> writes the header.
>
> Found with an AI coding assistant during a review of receive paths for
> packet length fields that are read more than once. On an unmodified
> kernel KASAN reports a slab-out-of-bounds write in
> geneve_udp_encap_recv() with two different stores into a cloned head;

Could you please specify the which stores these are? As mentioned above,=20
I have a strong suspiction that the actual issue is in how the writers
are handling the cloned skb's.

Best,
Michal
