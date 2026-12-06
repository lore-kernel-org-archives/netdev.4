Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564036;
	b=ZcS5GSEr/TW8IQRJP0JIc5zkHy2ca8s8e6g/OWJRVi21F96kqkb7sW5E66y98H9OWvtp
	 +icqLvXs4Cl/5AJ2heG91QqkLBaI/3ncmsa4zRzSwPSusaExW7BxMVxqOcbBgv8J1Eal5
	 nH/eFHgNSDtdtuBiyBnD1clAZ19rpCvJnYrGsaNweawKNCz+XIM3Ju3B3fYQ+zLSR6Qju
	 0iSNhZZqlsiieiWg7LIBjyJm+92aK1B/8lRd7k9NYxnrcq/+sPJZ2tcWJsbqWPO/PpILK
	 YxYKpqinOC+Bv8OEeERpfX85ewRHvCaqQk4n0Dv8or1L8zWR8EsTs67A6goe4P1pKwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nou1La1zRCK67q+vwjKRXQdsalbliuqlq0rqPoe9Ep0=;
	b=vOJU2ed6pHaNkg28s5sw1RlmN6YVWJ0L4GkjDp2XYIAb7bMpWO7GfyEy/Gw0yoaRWBER
	 6K2eB6J2ZFT2j19Jq3/YQm8DTbNRyA4Rr6OzohZ/RLsvWK1kipQr3ckVhTikeYl2Qm92M
	 5aW+mhamj6fnw7dF/D4BgB2T+vGaoGOc7MGiTJs1DTabehyGj5gZDUn4dpuXV7/pwAnj9
	 Kz12i7PeUuqFcMdHQmRK2JuuekFBjxg7gYLo/ERPSBDaL6ha7PnI2gvt2k7KmrgKjRyKg
	 v5a2dufzVjoyVTFdYzFFEsT/mUZi07LyfV8cZhsPx6uQJA+g6y6NxO551bfINdE/kgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9uP9kuK;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7DC606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 13:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7DC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9uP9kuK
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso21831655e9.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 05:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564035; x=1797168835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nou1La1zRCK67q+vwjKRXQdsalbliuqlq0rqPoe9Ep0=;
        b=G9uP9kuKKRMl+xIF9ML9zfutyTnQH1FRfw+/iIG79buJVrdf5xc0RbfypJegPj/CN7
         1FMh30q9x2hlKh6cd7YrvNEXbjpn7TlrWshmDzqW4/7v9lKSzQwhSluL82qZD6jkd4FZ
         3WoO9hcwbwQBWAvaIvOmb16Vi7d1V3X8yKdwFZ6XqHA3+LWkejuX6A6uguC30LLCCTnx
         dfqyLrvBRR0IkBTe19mJv3RkRHTuUvtpJo15sTIoCDlHZiYXMZsrY7KSPpllSy00wnAj
         euq9FlMf4P3xL09PVPzH2AGVv2BKAtFA7P4dR+9YL8sqsYCmnO4rCyn+bI1DI0tBntY0
         Tv7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564035; x=1797168835;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nou1La1zRCK67q+vwjKRXQdsalbliuqlq0rqPoe9Ep0=;
        b=BBOfRGyXis2jNJlq7NTyTQt9CSSUcrO5KrTwnau+t/wYZDx2uvISPYWERDUjoaGpp/
         neuc+QoeSrtF8cuL+uFj7/ZcFDB6J7VnBe8qrYyV3LQS/rQ80p8WC2EgIKrucQNcFV0h
         8hqkG1V5J/apIsl0y/Q6hMST2R51VMQiYmfz3UlaD00tftmvNtVgYtMWACSynlGlx5vp
         WWUenTNEAai6J7Wr50Xs77107YXVzM1FvMkecdU2f/o8mfgzkSl5cQjPc/HzTQeDIGlH
         9ZMnJVD4xlV4gDy+DH4+nc4yKtnNoXPyw6HQxO/1hBI3Z8AZ8yRtS0MaipdECWXwb/Qp
         PEdA==
X-Forwarded-Encrypted: i=1; AL+hErGkF5Ss8TfDWbfk7tgt4vPooaG5chp0+TBpwK9qgVuzSOL1YTiQgU+uAHQSV3Jrqy3W8jOtTcY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ll8tcpckG2f8MtMHgOZgVv7xrHpLCOeNREl7xcePx9hGubfNh
	WQYKKf4MguRVVK09+wc8EpqVCW1deHaIUmIsXWoucqNRtzI9kXtZv6/3
X-Gm-Gg: AZFdTZeOmcT0fz/P92KsNcq1u6YjBUzVhrZRe0qj8zFR9xFbxJbBtoJ06/fVT+zi7/C
	1c8mlJD/UD5QH2yNIC4iKvomkMsQRcqCZnxbAxxor3AdvFwc5W/FEgZ8GalLwEsXFTV3llebL/h
	5J96UpT7cn4dorkrAQSyX9G3zJzDndQQOiFKPi8/rW7PdHeJXIIXNJKT9huTUVJ+9UOjPaSjtEy
	VZMqGGVXCwMOjsZ6JL3Pb+xM9fCI5XHrScgzd2BDXltl/AnEH+fexEUD2pv3WzjdsNvL81BPGGD
	KRFw/7RsqhMUGabrZsef0aZB3Q0CIQxsqkV2yJ2HyPV2EMGSzOIQEj6vCscIx/9O8ZoKCMvmZWf
	KSyv09c+i6rbYAwCicGkcyNzZDHKd3eewEQNml6y4eCcYX4fA8Kb9IGfETL9AcX3njwQ7l7iLiG
	0WNUECzXMNRxYyCgPfHCouiYpmlwpDSY8UO1DFg5ntXYOoTRNjLBf47iRiYTMt0CWfkg9olH8Ue
	AqfW1WdVLP+GaOMsEgzxsPjE1yVZqOS+fnn9ITGChUZxoeI1C3mQmcba366Kbg+7PIz/m1MWcRT
	oACQ5KCoT95jMiqgtLhSQHiiRqwH57P1kCC5XSbxjevAKRs8p/53UZgbLrzuS7CHqk6BLY6q7M0
	5xRuXlG1P6g==
X-Received: by 2002:a05:600c:3f0f:b0:4a3:12fb:1ee7 with SMTP id 5b1f17b1804b1-4bbeb8bb3e2mr137920945e9.25.1796564034727;
        Sun, 06 Dec 2026 05:33:54 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1679cc8sm96174235e9.0.2026.12.06.05.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:33:54 -0800 (PST)
Date: Sun, 6 Dec 2026 13:33:53 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jack Wang <163wangjack@gmail.com>
Cc: andriy.shevchenko@linux.intel.com, vinicius.gomes@intel.com,
 jhs@mojatatu.com, xiyou.wangcong@gmail.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, victor@mojatatu.com,
 mhm.dawod@gmail.com, esalomatkina@ispras.ru, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v5 2/2] net/sched: cbs: use atomic64_t for idleslope
 and sendslope
Message-ID: <20261206133353.7315f255@pumpkin>
In-Reply-To: <B815AF4F-9212-46D2-914C-E5A3392EA7AF@gmail.com>
References: <20261205073304.86227-1-163wangjack@gmail.com>
	<20261205073304.86227-3-163wangjack@gmail.com>
	<axPz7kAf0hEBQa-v@ashevche-desk.local>
	<B815AF4F-9212-46D2-914C-E5A3392EA7AF@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 5 Dec 2026 21:08:39 +0800
Jack Wang <163wangjack@gmail.com> wrote:

> On Sat, 5 Dec 2026 13:22:22 +0200, Andy Shevchenko wrote:
> 
> > So, what's wrong with combining these two now?
> > 
> > 		credits = q->credits + timediff_to_credits(now - q->last, idleslope);
> > 
> > ...  
> 
> Agree with that. 
> 
> >   
> >> -	credits = credits_from_len(len, q->sendslope,
> >> +	credits = credits_from_len(len, atomic64_read(&q->sendslope),
> >> 				   atomic64_read(&q->port_rate));  
> > 
> > And how does this help? Any value read by atomic APIs immediately becomes
> > outdated (yes, by luck if not synchronised, it may keep the same value
> > for a while).  
> 
> This change is not meant for synchronization. The intent is to
> prevent 64-bit load/store tearing on 32-bit architectures during
> concurrent updates from cbs_change().

Does that actually work?
32bit x86 would have to use cmpxchg to do a 64bit read in a single instruction.
IIRC it mostly (look at READ_ONCE() just does two reads and hopes...

	David

> 
> Thanks,
> JW
> 

