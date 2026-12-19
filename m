Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664771;
	b=kRCj4xaGNQILojdyvNTeeikoPL5bSQUYIgufKT0+DWRHBYFA2Psse8WMFGpgy8yQhk+x
	 lWkOIpx3P2WalZTEPBT3T6mO/zS2YdqWei9LFkoJk1d50B6v2ptU7LbTMm7VoMI8rQAJP
	 KmDtTpqdfikv1zDoWEfTBb9YAOx3JQ2sm0cGce+zfxnlCcOqUlBpjiApkKFzc9MaBtpmo
	 5ZlJ4wjVY0WVoHx1H0PuUvdwRp6zJFE6iNdWj02BMti0H1nUT4jGVq4V6QcvbtRK6MWt8
	 YkOtYjE8pJt5olKfhq+F773nZoQUqThy17eUGrKQMT0AQywAXuLyQl04xvKJ1JnxIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=4LbOX6mX/KgL3oszzlX/zSLpqXs91Txwyzy3LcIEcW8=;
	b=14uXJbZqQoEateBI7Wl101LipHDCRan7c0H/WnWxC7CrjoCZ/+3+C3yET1jT8Er2/S7g
	 wuMwixqJtPqZAHt2jMU16puqsGrh525UsCTedpniNA4Ws5xf/9tSKHBCgzoEhyOIIe4rP
	 3q53NUBaV5ZWLpPdBjkgmIK0bj0YnVxIJoh0UwsOJNUhdM/iMc9u242Xmkzk2xMDBWT3b
	 mRU9MybQz23eP3APIjkqyi4EBGzeOnt/Ra2rBBzvUbn1782EpAFndSq39k/OSnHMyeUzl
	 gPZIkB7bTlJAAbwAOzcSpxI9CCBHyb0v51mbqT3QYdXJueu9p1K4akQGB5cs9PwNeng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/wyAY3G";
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5903F606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5903F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/wyAY3G
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f1c65634c3so906117e0c.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664770; x=1798269570; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4LbOX6mX/KgL3oszzlX/zSLpqXs91Txwyzy3LcIEcW8=;
        b=y/wyAY3Gv5ehGmHCnCiEMpC6UvoD8LE5fNviVNCHLcXptA6Dx8VcXEyuI/eoNO29tf
         SMExcqZjXZksoqMnfjHlOaZMKBD0k3HpSSW3aeFSisbjgq1019WiwfzP7rtmxmWwZhyX
         ZI0QFLosORosRuEu2Gz+hRVd5V6v/lycsBEOrrqi6G4g9fwCLaqie2On+m7tG5iQ3kuQ
         oCkQyaF4ZAvuiaSgU5ThuZnQ3qb6KDFEM3b2Z+KztXTHfO1Vzhv5omrarAv+DH7hEg+q
         Bt/pIbFlkzPoFEU+TCKdFAIQWRpy+SaOMT2hcHa9i2xGalKclNZVGBRz3hPVkgKD/HEG
         /cgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664770; x=1798269570;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LbOX6mX/KgL3oszzlX/zSLpqXs91Txwyzy3LcIEcW8=;
        b=0LA5yjtyqzdA5I74j5L2EE4yoaJe7isiRY3axjM5yZUCluOghR7Xvk4ScvOmFvzAqt
         rhTCd9LnWpK5mFuEy3GQOHADHFNhTFCwaMMKnSn9k3pftBTMpKYpj9Zk6EcIseGQv84o
         PLJIyVA2FPrYqRdEff+KzjTY++virNVWiGfBZuzu4PuMP42/y758OXG2Xqdj/Q0qf5YY
         MOI9uTSP6ZNvZcCyMJrGairW9SfN0phZ/30a4ZSVVj0eo9Pl5Bjpkrff80ccWzR7ub7U
         F0sNxR6NXpWuj/CZ/KejlFnXtKIL+8PWoW33+FUhWZFCSlXAQoigYdocXAJ/AkXBb3OK
         nV2A==
X-Forwarded-Encrypted: i=1; AL+hErEjJMkPQTAmA7V7Fu8Z4eQ6zotZczwuVrlOikdTm/NEPdnBM1AF14ng4OtgDe+kmm1gomIS92A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHltVC5oQC+IlV4epBnyi1HBxxNXXj3wHgrIJThF7wR8msLi71m
	1bS+u6qVJqhdoKrP9xqvL9tHHtloAcgICN3GXxb01511bs7r5oH5oUlL
X-Gm-Gg: AZFdTZdkQk2rMia0c+NIun4EB50hD+ARynmBDwtbjNpVA8AuP4kvRcb3bbu/YvDA25X
	Ny6M2Cupp0pxWHPBsY/2+wAlISPHGdd/z69G88R9TRL6lHXkBw3najTZUw1sD/uYsj/CjjF5X/s
	oTxQWInBAPXbJVpR6MLdZpnqdQjthMuS5PG8tPIboVFU75Kk5WK8/DsdXUEobxpm+G5yrTAV+A+
	6lQsCzALSv4pVp0zRB5i0/5UNRnpqwrftYXm1wkIJI3ej0EnwLpm9ep4IIQFmyQeGnYEoGtV4qL
	beNO/gdQEmjSxd5fnU51FTf8ThK+emoAq73EZFRL6Y5W2nsRxOfGV82pZ4vpZwCSSBV3py5oHxa
	2Td8hiQzZtovx7HPVXkEmTLq2IR63VxoFzSJscL2nf5U9FzDqVCgt8GxDa7dSrtB1BlpmqImwbU
	oUR5ujNC4nI+rE0M+Vr2p+133E4HNf7T6osNYrF/swTpGcOJv+pLs2OFVPJMZQOYXcVFEwFPBL3
	OrcmsA8r0J8p0yixyzGW8WoXLOhQNoTYyF3mVHzLn0MPAJUFW+pcYG1ivDVlEVjPrmSp7j9N+tp
	joOizMPKz6X9k1t41UzKhVbbmu8syqdD6h5gviB33kGS570hauGPBuaaTB/yk8P5eSYaA/TaeMi
	f/oN8G1LljEkaP1DdRGHF5Kows6Bz3EcbJI98dIY2azHfZVc31lmrSGs=
X-Received: by 2002:a05:6122:3d0e:b0:5f0:452a:7a14 with SMTP id 71dfb90a1353d-5f1d9cb5751mr162009e0c.9.1797664770101;
        Fri, 18 Dec 2026 23:19:30 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8e6543esm273311e0c.0.2026.12.18.23.19.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:19:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 23:15:34 -0800
Message-Id: <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP
 attachment
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Daniel Borkmann" <daniel@iogearbox.net>, "Nikolay Aleksandrov"
 <razor@blackwall.org>, =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?=
 <toke@kernel.org>, <bpf@vger.kernel.org>
Cc: "Jakub Kicinski" <kuba@kernel.org>, "Jesper Dangaard Brouer"
 <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "Mykola Lysenko" <mykolal@meta.com>, "Willem
 de Bruijn" <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>, <netdev@vger.kernel.org>
In-Reply-To: <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
References: <20261217134102.1002987-1-razor@blackwall.org> <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org> <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 06:50 AM Daniel Borkmann <daniel@iogearbox.net> wrote:
>> Alexei, Daniel: any preference between keeping the tcx model and Toke's defaults?
>
> strong preference on keeping the XDP model consistent with tcx, it would
> be very awkward and confusing when mapping programs from XDP <-> tcx if
> from uapi PoV on one side the _PASS semantics mean _NEXT. That libxdp has
> chosen to establish such convention internally should not dictate the uapi
> side given as mentioned this inconsistency will bite everyone consuming the
> two attach flavors outside of libxdp, and I'd rather prefer if this can be
> resolved in user space on libxdp side internally; you mentioned this can
> be made configurable inside libxdp so I'd go that route or alternatively
> if you make libxdp expose new APIs for multi-attach case.

I cannot say that it's black and white,
but keeping XDP mprog consistent with tcx and netkit
does make sense.

It forces each bpf prog to think of multi-prog setup.
At the same time XDP_PASS being 'pass to whoever is next
whether it's next prog or net stack, it's fine'.
Also makes sense.

I'd like to hear more pros and cons here.

