Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329676;
	b=X63hbVEbJZkQ78HKI7huUabgV0X3lSnmnZ0WCQmybMZSgEucNN4GCWDinIorFmmWu2XC
	 QqH0kX88dMNT9rmiqU+6My0zXcNKodaXwW3VuQcwpwNhtsK9f6tmoj4+zSoFLOZX8StVt
	 WV5fwh3Cf6A5WcLQput2NxCfKbgaVuheEZ2FyLejvYvZdByNonaMjBc27M9CpRXBUblIM
	 exftLwBQIw2yw5mU0CQbS089jvLDR2Oj5gs6Q2rBE6183Eb2dSpWMAkLr1JwDQ+pItbUK
	 UP+FlRd7zIMuxJ28hr47QAr0Zv6Q0uulAYtovZyfW0U660ZXyQ4Shvz8cQeNsC9Gsqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
	b=LF+HCx1SQoBcrP0yYVsKgUn0BahTnDYBb1f0vNgeaMtaA6lfmBaW9G6h4ZhufgpFFsu7
	 TrnZhQkeNTbc5jhrP8Wu4eMZPEKHcEK+Fd9l4RP1gY4X6GXvLOcG4MHuJaxaAhadCpKCU
	 GeQG9/MQN0uFYm28oku5cKwK4inoKnoNecsLf+dNJbN7FDl6EDtK+acjzoQjAe/wJJwgt
	 gtSrLwHhaPehZnzTdsJtTiRK+I4DYvJ2Zi7rqiI5Kc6sHH6ARMy7JtsiIq1YL2E7ZyuIU
	 pfnsJFKjxYUxnut057mtlZdfw0a2ItrjQPCNEF+Dd0Q/kc4bK+1oZFeqvw4e/WrTx2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6Srzn7v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6754D606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6754D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6Srzn7v
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67c58f18765so432427d50.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:14:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329675; cv=none;
        d=google.com; s=arc-20260327;
        b=Le5KrT25cO/fnBqvHa+IpriN0a5X0L7py/K7ya1Ui7qRpdxYt8IHVWH2ty6Foho2qE
         P9pynks67702mywqAoSErGlpPK9wGILDDrMQVGLf8SpcuZWH/MRcQqSlTyMkB/7IFrDm
         u5e/C+UlgWbWn+L+P+C4HWjZanJrDi2VVBs2fQxliJb/ZeMiEdqq7D1Zn4+H9QoKri8P
         EO7BLBgwbpvGxXSSZXLMDaImAazcGz4QGlwckPj4uhOmrMyRXT9uhQpVe0JClkI3l1rP
         cM76DJO6gVIYyj489/5UqP5hetYWqFzvdWR7ma5L/+ojGG8zWBbFbd3AFww9PIeABvfA
         wrnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=o8b1BFHPTSNsqXNp9Tjl4hPj82SbaseCnMyA+OqM0AXy1xsMY+3PaXP0wJEwGHvZ6t
         wbj3JLFaGbKlM2wezPwK0nxvjweIIF0aXd5KnhaBCYLjAbmIFY2SUD2fymoBqW43JNON
         MPJBxeE4QF5UAnen6vbYmcMkvQiKdtTP9qN4MrvjO5lE6idRFFF+0sxmgglAtLA0IH/w
         RkiiFm/r2DoT+cRWaWlQnZiA5GBoG3BBQFOI/hAruYgiT9yQGnuSLiT6Wdeiot/hZ1NB
         AviLovI28Z9p5h+Z0rmwpNG7tjF0fRImZTUldmBJPeV/WODTzT1TIITdThz/AZ1H7eKT
         b5BQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329675; x=1797934475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
        b=Q6Srzn7vZ0ehAXbrshTGCVeUEJ8foBdA+j7opCCtQ2dEFv/f3mqajZHgr0fgCtrCGc
         K1BKkm3LU23t6Fj6NVeSiLSCuq5VvK0MJ0ZLKZcd48kGMcreYYy3+ZewISW+9n+4TCPe
         czBWuu8d+ft/SG3pdkDccrbnJak8mgo0XdRynjc8VvFR05tbuTDKTS2aKTyceuwE5JsC
         3VZkw5Ig+w/c6pRE545fvYGtJdFFshcwqorH6AR2wEUlDgJse/kjlMGsSZh63x7NACqj
         n3K4swefFdVz2EwNgMzeE5b+1fnpVEQjbFDWa3dVAC+jL5M3ifZVuDdCEsS9WZXHrDnj
         xqfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329675; x=1797934475;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
        b=npXwa1h0on+Pt4J0LgQFUYPhgsuH2qb1Go5zbX7BcZJ0trg3R9dezhpwbjvIkBRl6e
         qrtbtocLRL+BSdw0rxjZd0Yel48PoWaDQbK+IQfQ8VmEj5ZtD7ZtO6gnGnuN5wCHnxWF
         IDGQo/iXcBL11OfW6b2I+hPUUGcXSPl2DEnlbUElf5Ni/qRh6scYbLunlKMa5ymo2qgz
         9qSYpwarD5Qm5Bx4lNIpU+dUOM5V5XQM7w9w1Peb+UGSssnh3+M9sZeXtBKR0s+Gpnma
         5+A697c4z+yXi50VEFn3XntA7a8GgQH6RroEBu8oMiLURPeIYTVLAkomg0d18ifpNcnx
         2ngw==
X-Gm-Message-State: AB4q+uHtp+/YnIlkqrXIgyoHKYu5IEp0W4RK2mM1vqpzGlLSV35Yert2
	CTbRaK+4SsgyeTjDNsf+edeCR4qyxHGXPnPWWnU5JAo/WORfm/3T+UVEUmm1tt/UF2DPGoLOWTS
	sve5S/1TDTeqGoh4nbqEpgDUpjNQyylM=
X-Gm-Gg: AZFdTZcoxm/w/jR299ited4IVkfqYYL+ofjVsR/09hYxOH4rDJm7NaAU1eS496Q8+Yo
	zfPdKQbua3dS/wVHWKxGv+62c+k/2O6yvsuP/k2eR1wlxDR+l6MAWpd0HuxdLaoYwV52PStkD+1
	vjcNW7Q1WJ0Y1Cx0vBYgyvnR8A3Cj2xDFyyAtz/PdEA6N3TciliqPQUMIQYYCzu5kCGIFiO2o3D
	m9l7bWL79qhp8Y5p26pCgaKo/45uP/SBgT+WW1/XiuBxN2jiP7ZmlDLCRVzNwPYcioipQykBSIP
	JtMKK0jDUqGEG8NzUg1edw+cKIOp/f5vtxWPXTO0kp5GFZvJGP50gkEJION5vwzzFKtZTPPob5p
	A+oshJ363f1psDi2KXt4CYPsWkMYDBjTYFydNSMCmBopSoHuoZ6H81G3dY77qAv3JOPbkgeQNhQ
	yHeIGjjuYxecdnB3dW22ZVmUIjJhqY9fmwlznKKsi/EshEGq6oat8NwPCAzAjEwcXL3HzBG6REn
	jKnIbgg72DwMmCYGZAStCrcNFbj7ggIhAjYdLNljXBiS3LY/tudtslWOncy45Dl
X-Received: by 2002:a05:690e:480b:b0:67d:b096:d45 with SMTP id
 956f58d0204a3-68067e2b6b1mr1755826d50.48.1797329675369; Tue, 15 Dec 2026
 02:14:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:34 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:09 -0600
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 04:14:08 -0600
In-Reply-To: <sashiko-outbox-267503@kernel.org>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-1-a301d5ab45d2@gmail.com> <sashiko-outbox-267503@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:34 -0800
X-Gm-Features: Aa3M54rtbHovL2Tn3SMvC2j_28yRXm1XWnCsYVhrdcYtQTVyZ5YQvbxrlmIy2R0
Message-ID: <CAKb52UQ4ShS9fgnxFhYNzdWeJbzUQuFdX7-ShOerc1yUpkpW_Q@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 1/6] net: ethernet: mtk_eth_soc: honour
 the RX checksum feature flag
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Is checking mac->hwlro_ip_cnt on only the single net_device sufficient
> on dual-GMAC HW LRO SoCs?

Thanks. A per-MAC rule count cannot tell us whether the shared HW
LRO rings still hold aggregates, including ones for another MAC.
Forcing RXCSUM on also makes the requested and active features
diverge.

I dropped the generic change for the next revision. MT7620 has no
HW LRO. Only on MT7620, the RX path checks the receiving device's
RXCSUM setting and the IP and L4 error bits in RXD4. Bit 23 alone
was also set on bad UDP packets on my WE826-T2. The GDM1 checker
follows RXCSUM on feature changes and on reopen.

The existing descriptor test and LRO rule handling stay in place
on other SoCs. I have no dual-MAC HW LRO test results.

Thanks,
Gleb
