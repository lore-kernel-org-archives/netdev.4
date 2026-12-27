Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359045;
	b=aGf5X2/qkiy5mE4OHCtnIERnqHDsFEnOC1rs2TCSa5iO+ixXTK3AB16As2UblQXy2WMo
	 1ybeLcvjD64EIj1GzUT7cN9Dlu8LV0N4dZvECBESwPeQb5dkwcQ9eoBbZ+voJLR3reZdo
	 OtgUryjUPBw/TB+DCfpjvTKcu/l5BrV6Rr9EY3L83F8vzewqDYTJygGmg0AdIX+pkHBB8
	 pc3Z0v5JWTfX7ig0iEyaUGQ/KcU4s4xQ88sW9F6k0YHkU4egHmVywLP14VWyUP7EJ9Ij6
	 MDyVyY1eAWhnKKLsfvT1PToExqT5OqJHmFHUI3hTLHJE5bBoZpJyTmhT/kxqFZq8DBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cw6POZO0O0CWVQ132tpQGZdZGq4kTuldRirvmWWOMb4=;
	b=YVCbsDD5aMPSSnlb3uBEX2vyYmudSwcIqdGCT5xGj8TpaGjCx5sg3evt+L5GWUcVSNMV
	 +vpVfLir6FU/tV+urZ4IPrsA2RKW9HPAXO9BLm1hAH9OPDEWt/VCYiUon2uXYc4CINPl6
	 h4X889d2cCYRD15Nucg69Okgv0+zd33X7U+5teVdQMfcK3wFz7jOHg2dhSlM7pHfFs2cz
	 oeWD/scS9mt9RHBUwc2oTx08NkPh0yZnPTmdWT35polKAYkJHhJC+aEcgdUNWEwaY3EHF
	 qb5lZW6f8q7tsaYqWz4agiLSisCOlXo5eNWuUGS1s3QD01BcBOntIUhwzz4XM9hhIbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3VLvpGj;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5249A606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 08:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5249A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3VLvpGj
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so2936279a91.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359044; x=1798963844; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cw6POZO0O0CWVQ132tpQGZdZGq4kTuldRirvmWWOMb4=;
        b=L3VLvpGjACFi0UhGvUXNoy++wC/3DCRwGj6e8gf5TjGul4/A3axRBg2uz6O4DNYrpO
         jmq6l55ToyWW9PEFKfYLC0NH9NBa1Tnf1hyvMOBUbnGKXVqZXfX8DTVzT1TU8B8vyVXk
         Z9oc7T7nowjJnj23AoHuFqF6XwTpzWYm2x7qPnRFf92seaeETzZLmHC41Nt8b1kWLoFU
         /orhaxPcKpMQ+opb3GS+fncZ11oOrsPd2FZwnuEV1Uy1fk7T0M3DuQany05+LK7aLEAy
         sSTfbsm9eXuqpztlrwV0sdVcemRuGFFiZ51yRc5Cl/ZPiSQ8fD7jwHc4tLrLar58P5dR
         lV8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359044; x=1798963844;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cw6POZO0O0CWVQ132tpQGZdZGq4kTuldRirvmWWOMb4=;
        b=B6yT3UvG3r59PvTorFc6xeb8KjhNYdkHQGaNOWxXYcT6Hp1/pxtZuXFL8EaNA9dcVo
         oWBuwBrunal1zbexd1PvMH9MIoqQ0FOGVhG22Tls26JDnCeYO2Y2Ri72duInjMA249Jc
         RRA6eEPgqFRKTDmoJzQ467iyQkUq3MVXtjdfAZk6IkJkaGYtazuSiRR3G+sGnSgVzHKg
         7C1rAQjGUS9w++X8HMWrhhO3KGidzMPr9+EfUUiJiNW13gAupSHIzVltCC170ValfmcB
         0dP71PFw9N+9CDyuXwu2EQ+/HuP2P5PlKSyAaoian7tov6YecAclWNLwtqBLkehGlshm
         AauA==
X-Forwarded-Encrypted: i=1; AL+hErG28OU0+Jgg9a/iggMdv5SOIOzTX9uhdA9jLhvSfTppTGqx0y0EsCongsmKaTbfuW/KyQv4Ac8=@vger.kernel.org
X-Gm-Message-State: AB4q+uETjyWnZ9O435W/cvQ+ktZMwFFgpHlBRXdQHAoDcD9ObO+uQW9P
	NdB6Y3mhfTx9M75ppYlz3OsnfJZEOe/VxX62ifey6chZMSjGfmxhU7Di
X-Gm-Gg: AZFdTZclh04CiQcQpLq1ckLy1pv1KCE4ZwdMRzbCXOpMTGmPDqzIWx27M4OSoeHrktt
	AATOOGFZs6/2XvY3Z9xXXy9EJRzVGSvt/rO0id/RcKw0dsxCb6A/evyyx3FIavQ+Ge4IqNjgH5U
	fjQtY0dsnX/5tlbcRLcYxv8rkWG4uYJZjGbD8eTFh6NpPRMNtqcmymYdmYUEQLv+TXMZ05lk10z
	0US1vmRVf9bq9b/ZGHNcA4nkOBDA1kcCLC3dpkmiC2VMoFgSWxmx6cn8aSPua1KFZK66AVfQVgE
	m3Qk8Nnt9OIKx4ce97ELF1nKKxIbpW/NqiMUYzzNzcR79qma7nPdD/tvXTj8DqbOBMIqD7EGCbi
	Z4dxK0FBXOD9Ztk1HV/Tq1Awht6pusOJxulauOLd9C33LJPYfTa191ZMzPCXAiZBxsvUIZbIUov
	ZCzypJotxB8LUOj8bk0j+sktWfD4v5y/hTF4ZaV5POncvW8NLDBaA0Cdr1Tcn9wJIwID0WtlrVV
	AoG4jhZxSsai5L8VU40Ga6AhkDli1oTPdPw6B+05Lz3zUNjkIhY4IdPrJp5pQgj7T2Ho2VWyvTO
	PTJLEqKt79YhUd7sDto3sHu9qt0GUxUepbUutLW1kSRv5NOZ9Hr6DIoykXgD8g==
X-Received: by 2002:a17:90b:2641:b0:3bb:8bdf:e30c with SMTP id 98e67ed59e1d1-3bbbb48d88emr14147324a91.14.1798359044473;
        Sun, 27 Dec 2026 00:10:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm17781732a91.4.2026.12.27.00.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:10:44 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: vikas.gupta@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 bhargava.marreddy@broadcom.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] bng_en: add the 800G CR8, SR8 and DR8 PHY types
Date: Sun, 27 Dec 2026 08:10:38 +0000
Message-ID: <179835903826.1302913.2545874710097389826@gmail.com>
In-Reply-To: <179835550903.179043.14062134097661684885@kernel.org>
References: <179835550903.179043.14062134097661684885@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

> Can this mapping make a DR8 port stop reporting 100G NRZ, if firmware sets
> the 100GB NRZ bit (0x20) in its speed masks?

Yes, if firmware sets that bit for a DR8 module. I do not know whether
it ever does.

100G NRZ uses 4 lanes, and ethtool has no 4-lane 100G DR mode, so there
is no correct entry to add to the table. Before this patch, such a port
listed the CR4, SR4, LR4_ER4 and KR4 modes, only because its media type
was unknown. None of them describes a DR module, so I left the NRZ entry
empty on purpose.

If firmware can report 100G NRZ for DR8, please let me know and I will
handle that case in a v4.

The link partner speed mask issue was there before this patch and would
need a separate fix.

Thanks,
Alex
