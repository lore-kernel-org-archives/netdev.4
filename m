Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924575;
	b=oFtqzIhIG02nLgulFsaIU3zrH4fOj/Y6xofaO2Mupuu0/3oQPhUemc5aNZ4UuhoIRr3F
	 1P1yM60Wb/F9R5B4cffenqAB6Ws8koNvYgNGKUnEXAlqJYvawBuuqrIjd25IHO4yxujYs
	 lo8rWzBE+Xqv7gfjZCAWLBWx3R+uZwIfHbUUZXNUy7q+WzE1zMl8IZaVWleWEzGr4SeDv
	 LCS8x8ev2MDB9xNYxpQTmREh7GF6mglE+S9RVDkGCP6OiAYwo4cHzw0GKwULM6LgMVtU3
	 l9KGIJyVO7QoTHJnnTo2Qj1H04k3U6JzywBig8jcv604MJI4UcoqLXutS7zXiX5B9Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Hv8f0aVzyXe0K2VIe4XpBEDzh5JdtrNoBdZTaQ1+K8k=;
	b=i5u4HElYsk0cjQeeJ40sQY82fDMOvqztwLy+4oYpKMOHbWQ4GyarydU80a3BeN19/8Y6
	 ZEyHd4tBzTauS9FkfnPiCX44eMwQgP6CaUxUz2MQ5Zy+uPIB3w+9Is5eP6ZKsAP8vWkYX
	 V6deksk/QgAI/k0exZgRW+EgylafXAsN5ZAjUmhbX+NHKf9caJt5aDqo3tjFtWsFHm8oL
	 /oVB9Ii8mDlJvS2Gn6alOnsECB3g2/jT82uEXiWg9o3I30WvKLkDEfJGyMprUjM0h5POh
	 Fumr29wZQDvP+IQylFjs+Lvys8KMTxXl5xkmo2TZqSABRL9+k7Wq21pddgRD/iN2Row==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yggo2VW8;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA00606A323
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA00606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yggo2VW8
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3862cc30b3aso2187933eec.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 19:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924574; x=1796529374; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hv8f0aVzyXe0K2VIe4XpBEDzh5JdtrNoBdZTaQ1+K8k=;
        b=yggo2VW8dWCrIkzufFD7uU4twWYaLcbcsBP3ZYKH6sS0WfftAF/B01twFMwlR8yBM6
         BF5Vppe+AyczoZaKTkiPMwwSSZHuW+R0LkLmZYPkIcAZVvxlJXYlkwgtpwWDX74qWKI+
         csvZ5E45+beTsOOrK0SCiKPnTUBb9SPDWxvEixJWItZ9Nm+gigMUeJwA+1tx5G02c2Vv
         E41zGnEGVe8x6Yo0IgSzkgTb9TXMG1VSZZgOnr6Obi5fVPdAOryGzxfH2ZoUTlRx8PUE
         YvPWouiqjE89YXwgR6K8lkjIp6lzQDSA9SvGnPIPmbgLBx3M+NHO7mn3dO6g05nN/riO
         3hGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924574; x=1796529374;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hv8f0aVzyXe0K2VIe4XpBEDzh5JdtrNoBdZTaQ1+K8k=;
        b=kM9HuJp6peigRnwMoBSCR+G7KT9reOAIpXsG+6CIxJt0lp0q1ZuRYZoSdBO7Tz6ELQ
         h+6Zl8SXBQZUJyQophjcuMPwzaOQgRNDbH1jTiiLsBstyJad/rXq5ZV4eqQyJNPYXHZ2
         ClGqs6MhCU8HUYwaBQ4qCaB0HnFiAcSUtHnAcOuM+L6WhFGwsmEGpmkHGDcojEWloL+6
         XqQfIx1vGmIdc1sKpmeWLtu5BQufldLM3d9CJEhsrGgTJhviU8v319Dql228Y3ijBtQn
         VACpH/34ta3HfP0Xif/KY3OPMvq/SgINVMLiAyYxghLz5sU/U0Q6NcTJWdxLilto8+3A
         3WfA==
X-Forwarded-Encrypted: i=1; AL+hErE5v9VOiVvmNWyE7mcIE5qTqLg7V0imGePZA247g7PTGHpdeXj9Zz4xkTYLK7P0lNWyaqgh47w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BapriNoYhMr+nk9UZ1yD888y3CG4ktwOR+L1UYIo5AbWJBGeD
	FUZVWhQkKLvDTxH3/jIHVt7UrRP1L84+kBw1h+2v9fzGm0MrunV1MOzA5cKCHaK7Ggo=
X-Gm-Gg: AZFdTZdHGCNnAF+6caEfDHeU1y03aOjbHt9oUCunsJ2kTO4MVyC20Pj9HKTWaVcKj8+
	3IdekbkxqOSl68yLLsNrGXEt/BSm1UN5Jsv4/UT0rizyMb9i9D3o99bF30KqqygvJiOxuAvh1sz
	CKULK+YSOeDKnt7QmtxM0Ju2AWNxz7wI5UEYtbsWcC4Z4kRSwP0q6B7UfYdQYTZga0rsZeRehl7
	noCjfkNdLVWppPfrrLuyPojAlM2ypVendDCz6hhlLCP6Opq46DBsj5HQ+Gl15bFxV/BeSpPkN1+
	/jCGo/aeCr7Fd/n738/5T4/7311M6yu/jrYaOGA9vn4+50dNM7ACdciE2bx8ipvbTKcpAIEtJpH
	gLuQIZptq3JVnBlAj8hfUf1+DRWKL5bLt3/q1FJKggW5tg1ZPpz3v2bgpV03O+1jeqmyAuJ0/bO
	LHpMp0dtbkQ1yUMYvwY41b5QbwECrTVrwhbh4yEXCOHZh4Gq33sKLxGwtW448rFOgL9tsKP9nIk
	KeaqODGDRwTABn7vUKKcsoVQpiA46gd638Dwuml8ougSg1Ek2gaX6nNhTJQvABbvo3RnqH9LC2T
	eklUrqHwurSvxJ/v9t+2R1AAFbCoTYZCK784UOqTzWDM
X-Received: by 2002:a05:7300:ff48:b0:385:3595:5e87 with SMTP id 5a478bee46e88-3856fd5b5damr28040684eec.16.1795924574205;
        Sat, 28 Nov 2026 19:56:14 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:72::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm102325598eec.5.2026.11.28.19.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:56:13 -0800 (PST)
Date: Sat, 28 Nov 2026 19:56:09 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: "kuba@kernel.org" <kuba@kernel.org>, netdev@vger.kernel.org,
	sashiko@lists.linux.dev
Subject: Re: [BUG] netdev-ai Sashiko instance failing to fetch threads
 (Failed)
Message-ID: <awuiWdX9IgN4UGsG@devvm16445.scu0.facebook.com>
References: <90f997b8-9862-41f2-9577-f935fad75041.ref@yahoo.com>
 <90f997b8-9862-41f2-9577-f935fad75041@yahoo.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <90f997b8-9862-41f2-9577-f935fad75041@yahoo.com>

On 11/28, Mieczyslaw Nalewaj wrote:
> Hi Jakub,
> 
> It looks like the netdev-ai Sashiko instance (https://netdev-ai.bots.linux.dev/sashiko/) at linux.dev is currently failing to fetch incoming threads from the mailing list (while the main sashiko.dev instance is working fine).
> All recent entries are stuck in the "Fetching thread ..." state and immediately end up with "0/0 Failed" (author: unknown).
> Recent examples from today (2026-11-28):
> • 20261128080700.3828378-1-kuniyu@google.com
> • 20261128083639.1404522-1-yuyanghuang@google.com
> • 20261127-mptcp-cmason-fixes-v4-0-3f393ea8c48d@kernel.org
> 
> Could you take a look at the fetcher service / logs on netdev-ai?

Looks like lore is returning 403 due to missing user agent. I have
fixed/patched and re-triggered all 80-ish failed series. Will check
tomorrow to see if anything good came out of it.
