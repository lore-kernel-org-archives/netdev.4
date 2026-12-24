Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128566;
	b=tB9yCsSF0OQgFYy8ZuKiqDJy/gUrkfVRifOmQiU6t8MB/5MNj3cPHajc8f+/Rhuv1x2/
	 NsBGRTMS4c4Td6531yveNK5zdph0vom6CQqPpZnjm76eQazmVMmqLR1T/4Bx1G01BGv6v
	 NfcVFCM1ONsJXqVDZ+yOIjAZ26T0E9hwl7wR6gV3Wge5YgGwXfQ7ykqkh54rEFxbVI1CT
	 tY4SyWPuexHY5iO/uEl78swKWaGsY1P4S2Y5kfkTXBxFX+VX6p7uIRdCvTxtjQwCg82fs
	 4gSCkI1OcBqUfOMCroEaW5TpHUFFMwoBArHm7lt4UUkkoXRm8Vw7RrwFhZJR72PYlHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
	b=dg8/Dy8kZoYonyudAHuFCE2LKEVpRh4sf99XgDFmVinJDjTUWfAj15vh1M2DuFQYyY0h
	 pyhLZnAKjDSB0i8QR70uuyYwYzvE1F8RgUWNEhK4RfjTU1QAyZWcJoaxO6b2oZGkWj+Wa
	 KERIkoodMG1ajjTkbSx92TS0o9xRYczftvUFi2q4zyjsdfw8IML0y7sEbdA3d8SgOSbXh
	 a1SSm1Q+zoi23zYuGP+ZffO3r3jQ7RUVDv7/SIIOIgkiILgvGjepncy/Aa+g0AU9MkmuI
	 RCLhrPC5Cdhc4zfqIHhbpBnA2uj1oFOW9AabbrhU88igF8uKIqb4PLdOpHZE63bplZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKZqqu4K;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E71606A321
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 16:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E71606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKZqqu4K
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso5303310eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128565; x=1798733365; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
        b=rKZqqu4KKU+ZjBI+PXWJ0Q67Soo0gGR648Sb2MWOBMYx1qChesv7elSyLaJY8roiNi
         4dlvvRWIKSESa8JvEwl+51zNCQFeIsQjGojz3y1O6xW4AlDj8jvEM/xVlt/U8mrlGLMB
         xA2GBzKyCb2Lr35lUJoVINODpF2GzmrCxR91lYN4h8JzxLNqTxqit7ZqsK9Mtr/LVRaP
         qGlQ3j7nDRlUBHB1izhGknOzGZmlo4NJ4wAag7EsAYwpQs54HwCxBFXfRzoJltUveGgM
         Jfmu08rz6eKKm8+LXt8iuAUHa/q5iRFULgob4QZqWi69Kf3fvC7Jus5GbCBCqHFV/1EM
         Do5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128565; x=1798733365;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
        b=RvUhq0nIjvKbl3yrc5ejGX+EC/gcgxYegY787hKVwOO5ZxOA+Ni3OLXYApuE9ucC4P
         7e5+HQjokdNL4ZJIj9dnYh102OnJEGdm9fojb0GGAvORk7e/m+OqrH/kTTvpOdIpAJMO
         NpcDxvazVfRge7xu/PWtHquR4J2Q3O7JFhqf+TzfRn0FpUj2YipiW5pfv/SgxnmYZkVy
         n8Hj9U+ERu9zMEVLEH+IIoebMDp6R3j/vD5Cs1W81IboObym2u3JBblbnnjb7gziEcJb
         hg+5PRIpjx9K5N9D7AdNB9eCwodacR3qp+86LpVyWw495laiiH+297sFp/Nl22FYOD80
         wMbQ==
X-Forwarded-Encrypted: i=1; AL+hErGlsNF388bPnwZvv9PuqYWtbMgJ+iXm7Exb5Br8E9bH4RW1/Q+zo18MLA96Lau7CvpF/eDqnqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWuqiWGcrO1Q/j2eSDtUHdQb5nWNoh4KIgIKJEKL8EXprY+s/W
	+PIT8j6CJlSURPg6MJxPBW8rb+qbosSAAlhNF4X+XHUBf479cRe2NwRb
X-Gm-Gg: AZFdTZfR1akSbBxO/lzFvztc1KrI11mn4w91ku11cYDogGF9lzBQSDoAlJw5E+lFSIH
	Mgnx8ADGMqXqUep5D55Zaq5Elguelp22/8I8vmOWcpc7GuEV6w4UaXCAUtBnFy9/ahgsy/QEkLR
	zcLk0RPAXBfKHSnit1oam/3S1ANNBjMbMXvm75O3ANOvo0vrzYqUOMoJJDE0MLUN8AFryXMqliA
	KKkJR1PS20/oWcUzhpPuBNhrLS+/3NJVDUBfbixto1OIqdXbFg6HI/rloJddGakN9G25S1gFPyq
	ElQb7ZKQQqarrb/6u3uOeRdG8G98jUmbZasohctQvt1nBfiGZ2l5ymjHLrbNE0400wD4AQbVqy1
	pDNWZInJDRQYjxKggkJVY0b5IEKa9njWbziDh8iZW4tEPxz4IkhF/vtRwCFyInJoDPxhvtC6/0/
	beyCpZJaH9/5KFOJojqoyg1/BPHv+JqBNUMQuZh/7wxOaTAo9+47RplrdadYegznM/70bMOoJtH
	MxPfb97MP9u9GZR+tR2bzcEOMEDCPDRACaI24e0CEDvvROaCSlrdnzVmO7u+mScnPp6C8N5m9k6
	8v0ciIAYzyTIevgvUbExxZYpNkHU0T8otBvnBW+egb3Bbee0pchlO/siZ7oL1fglNJMp8KNeO9D
	SnrCrQarfFJ7p7yy6b+YK0spTPOFn8kh/gu4yVIxEhPsfqCaRjx/zQ/gw+Tf4OSL2J4Ozb45VFg
	==
X-Received: by 2002:a05:7300:6c84:b0:38d:5c0:9b0c with SMTP id 5a478bee46e88-38d05c09ba3mr10324239eec.16.1798128565359;
        Thu, 24 Dec 2026 08:09:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm20159110eec.29.2026.12.24.08.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:09:25 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Fri, 25 Dec 2026 00:09:21 +0800
Message-ID: <179812856196.1911.14692375808151689857@gmail.com>
In-Reply-To: <40aba824-b56a-44a8-a7ae-fe230e3853b3@lunn.ch>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
 <179804542085.3287.8006338285816503365@kernel.org>
 <179804598243.14107.13184745656134319779@mail.gmail.com>
 <40aba824-b56a-44a8-a7ae-fe230e3853b3@lunn.ch>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andrew,

Fair point -- it is unlikely to be triggered in normal everyday usage.
In our test we injected the failover_validation CDC artificially to
reproduce it deterministically, so outside of a narrow multi-link
failover race or a misbehaving peer it shouldn't happen easily.

Best regards,
Ruofan
