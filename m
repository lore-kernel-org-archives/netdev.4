Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868314;
	b=JSXn2Sqc9x9UefeaG4VtixPd8AP5Gy1J+EJy6UvYfVNBiUqS35CA05DHOSdAQEVTAE5s
	 G6BJT0p8Uktnpf72oAZ0adm9hQbwQpHPd2Z+8hY+NHI7NiAaIEPMUM1V+N6LkD2/fx196
	 zxl7+3iV5e/gFlPft2fkDQqGcGUL/dvPBYNxu7D0CqW2gLt7neQwGwmiyYBO5fNy4KH0S
	 rBBPPXh6nL4jte9fW0UyUczld54SdAn5nqTxAND18VBPxuWYxE7tLuAmCboGr11GfjbuP
	 vE9V7xrSPai1R0ijdCSRN9F2sxuNcqJBVZzkRfYqf1OwiCNTetlZegtIZbQO7LXHCMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=zyn4wGJ1orciMdOyYXYKXcmChJ6UaH9Z8XHHmTzReBw=;
	b=k2I1lcQ87pOFlIwnyNshuB7oQp3E0M17wB8CVc12RCIxP75Q7ohNcTvPh4C0zE45IEKE
	 EEupgDDZSSXLDQJ++H4CLdCMs0fQuxg4Ox/xp/JCfCGl9y48b5UZMf5hfQ6X4Jw3APREK
	 RD6KhabRlb/WK4ONqKIlqEofbg9RSOvyhewXBzKfWV6pXGTmSpFUg1OeF5DhQvA6Hvyae
	 pUoT+69iAWa0X2fLh0miRyCMcEzk8lzDiXqeVFTGl0X2JAIjjcKrZwu6yYCuku3pCW04+
	 iuzicSrOqIS/CmhtLCJ53dfK0EJwuo0AhVwNhlvafMQkRMo3iY7TipcUyfms48IXz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="R0/Ev9RS";
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4DE606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R0/Ev9RS
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2c5f10ddso27746861cf.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 18:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796868312; x=1797473112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zyn4wGJ1orciMdOyYXYKXcmChJ6UaH9Z8XHHmTzReBw=;
        b=R0/Ev9RSG9I9cS1teROeAuLRyKUJNw0Y4qkkiD8MWSLRsRr9P/E8kXx+a4zBQ9sIqZ
         MDEEo64rgZCMWO3L60twDMpAIpUwtoT3L5ZDtPVkbXwesLEIfrg8/zHYar4VDM1fKjli
         fjBF4rG5Vr7SOofzOSaxF1IPOWXxE8hU8W5W0wvkCMYi55fAhN465lYV8vZCUjt9tzKP
         4GId6yeGYIPUttUmD6AhshVhftqBOP1BGtlTOqAjrbA34xmF1CCoG2WA4gnrDK2HUSTb
         pjc52vE0GcltjKwQotxUkzhpPa+QnUPLbwNrtkPuB4sD5i5ZTi5fGBgUO/UCKAbZt6AD
         jf8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868312; x=1797473112;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zyn4wGJ1orciMdOyYXYKXcmChJ6UaH9Z8XHHmTzReBw=;
        b=bUnwzTAC5pBL48d2UOqNGlYCrhfwg/76+mKLfGiBHFqrgkjxHMpEW376qBER/faGUB
         ZQ7UdLEIbceNyawaH8LWQBYsTAa6HZFaKRoll+X7KVT22bGV3/MLNMRwcAMvkJS+rFUf
         mZk9bOFsmNMvi5hh5u3nqBBpFsC5G7LOsZKx2W6E9V3bKenSEDoMTpXuyaMREcHdGJR0
         bB93p8WL8yOK9dQaVAarbhCdKtNA/ci2hQ/4yyXlzAfb+V3/SPCck+hbmitltnt16BH8
         knZNlTeSmAyj1UL4RibQivhMk8SeiLD39gzffPg4DHH0GAnDw4kVjFq86U6YLrw1zWpr
         m0cw==
X-Forwarded-Encrypted: i=1; AL+hErEeI7UOnuxNdEAVJwYe1uiZ1m7TqmmhjQwAv/ZCiAwf3df6D33Lcau9OAnXYUFBRVd0rg4D3Zg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8k10BLRa3eANfHwD6+/xzqgo9c0jlkFWbcwUdm4Jl4ZDskfO6h
	zda5f5s2lOgJ61PuemYkt8NMnju9QhJvTw95m9lteWZQnPnfdc/mM5jKMgaSTLopQUA6oWeKFmp
	chMTC8ooihw==
X-Received: from qtal14-n2.prod.google.com ([2002:a05:622a:e0ce:20b0:55c:d0de:4eb6])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:308:b0:535:a5f8:a5c4
 with SMTP id d75a77b69052e-55e7da74d85mr68575861cf.68.1796868311945; Wed, 09
 Dec 2026 18:05:11 -0800 (PST)
Date: Wed, 09 Dec 2026 21:05:10 -0500
In-Reply-To: <179646817823.15645.550359851772240285@jaeyeong.cc>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179626774776.1539442.17436520173285566977@jaeyeong.cc>
 <179626795510.3305.10442888705932848341@kernel.org> <179646817823.15645.550359851772240285@jaeyeong.cc>
Message-ID: <willemb.4f673082fa4f@google.com>
Subject: Re: [PATCH net-next] sfc: wait for RCU readers before reclaiming
 failed CT entries
From: Willem de Bruijn <willemb@google.com>
To: Jaeyeong Lee <lee@jaeyeong.cc>, netdev-bot+sinfo@kernel.org
Cc: Andy Moreton <andy.moreton@amd.com>, Alex Austin <alex.austin@amd.com>, netdev@vger.kernel.org, 
	linux-net-drivers@amd.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Jaeyeong Lee wrote:
> The issue was found by a static analysis tool.
>=20
> I reproduced it under KASAN with a focused kernel module reproducer that =
races a failed FLOW_CLS_REPLACE against FLOW_CLS_STATS for entries in the s=
ame ct_ht bucket. KASAN reported a slab-use-after-free in memcmp() while th=
e stats lookup was traversing the hash table after the failed replace path =
had freed the entry.
>=20
> The reproducer was run on Linux 7.3 under QEMU/KVM. This was not tested o=
n physical SFC hardware; the firmware-facing operations were bypassed so th=
e test exercised the software hash-table lifetime ordering.
>=20

The cross-cookie same-bucket rhashtable traversal UAF across the separate
nf_ft_offload_add/stats/del workqueues is real, but Sashiko's concerns
are unaddressed:

The commit message describes a same-cookie conn->cnt race (serialized by
NF_FLOW_PENDING), and adding synchronize_rcu() to the error path stalls
the shared nf_ft_offload_add workqueue on every 1s
refresh retry of unsupported flows.

Please respin v2 to check
rhashtable_lookup_fast() up front and defer ct_ht insertion until after
efx_mae_insert_ct() succeeds (updating the commit message and CCing the
full get_maintainer.pl list).

pw-bot: cr
