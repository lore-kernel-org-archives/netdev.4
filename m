Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363874;
	b=caRcdns9c5bXW2rM7zEihnPZOpguH/WPJ4IvLJ3EgIsZLZYIEUFxxXvOXyzCJayPOd1b
	 zfgc/y2n7pgbPqnZX2a967LCvqWjocPEgF9iDGiqgNToigfdWrJCPVJBDMeRz/dxkKftd
	 6Qh3KziC4YEMgKQ0+VHwEencUsdwZPoyCYwyhA6NjXH1wd3aoEDUR/tvoOiG1VW7VuGlN
	 m0bibeqqkMPmJ7Qsgrg9vpFpORRaxN++hSIK48e89z2t/qUjtePPengiTPFmX4DuQZ2ra
	 bqZAMA+r2RUd4yoOx8BS2OHtzIAnkWsgh7cMjX+BdXsnIr0yoD1FBqlMRafRBdvLf0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
	b=1Ncmpxn2fO01o8dN/4RUJxIr/uDQ9+7RwhLKj49UM2uj3pa54KlFBcrNjXz5CTBZQ+U3
	 Tcyq30/Wmy3JUepukIBgdYeijKkCsGIrGF9HuwxmwPEAatX4wwSX+CEgH5HadNW3a9cS/
	 WYYL2Bwhyem8JXBMr1qhi3k2JOR4B0Y1bquT0FraxI+rxZjC7l/wzlyGIo5OtaLzseau0
	 cPu9VsMgB6IYNi+HY8GSaBKnc4UypQJWl+h6fjcp2WRWkmMDMWh3arWYv4JbSelbO6RYt
	 JGXTPLOUPlfAM8/6B7rsUloJSdMoECW56+ogUhaZBrAMCIY/qRxSeSGW1wAd158defQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Aj+Z0mdb;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BDD606A32E
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BDD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Aj+Z0mdb
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so743912f8f.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363873; x=1797968673; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
        b=Aj+Z0mdbIAUkGnGI/o78Co82ifOceilBQycbiJhItQ9vdiz9+DYAsYac5GRovUggar
         DxNzyNTXBxokn646gKBvvC3D5vcJ8/4Nhhp+jH7UoUO6O2GO1GhRwr8i/+vm3//zqAqE
         DeTczBA4rptDbGq2ZZ1bIweiJ5Ic0i5q0gh1c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363873; x=1797968673;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
        b=ouvJyQ7kbAzXZRCsliEqgr12E8wK3yyyyYiZgyZS3DH7ab6QAGGPkRU7K/jsSEK6gj
         JJg4RX4NAFNrFxjGV75UoRxEyIrxdLm+BHNsX1191xCxlKqyerK298u7oKaMRNxI+2DM
         s+axNPft39r4jt0lXhXFiGdwUUTqzRl9qSF3Rjp4g2wwGA/+jXJvZSNtGZJIcMxd1/YK
         83jRsnzOkwt2enkjGS3CYtZc65k/6F5h8AHoSAsbcQ94FpHC20Hj1tinMe/JrHgMTzIL
         DF4TLT4SN9ZTw9jvpAwk9MLallloq+pRu7/XfXytRM6fyM7o++raakHgcgfLXGTa1cNp
         yRPg==
X-Forwarded-Encrypted: i=1; AL+hErElSPsRxLa3dKVcYh4KnmN0cc961Uo1ykj/4LFWiSyBRuQyL42Rnvgj6VGsI6ig1kLoCbGk0kc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9uce/29sThW1pUC2cHjdIskHPXWD8EnfQJAfQsRyUko8BUNbm
	jDPw+7QniiWeI41Qa4myzQSbI5kFGomkhCyP66zzluUqKvp5GW4hrefW2iayCZL2vgg=
X-Gm-Gg: AZFdTZdwc9U2JMN6flw6cpXRek9ayqxqO56Dt57b3PCr2SQrPl6QOOeWVEO0QTwpmsc
	nme5gBH+6ZdfdMGQiMpQmUhA/yDQ0AkkvO/UruNUcDOmc7Zg3WYfDbLSuwZfmp0KAIMVzdLM+lf
	J0CgbpXy9cD+clUndjsv/X2BCyPFw6Lehd8inJHJ3Bi1R4rxpXFwtIE+lklqof7q31JJ4eBsEKQ
	yf31x9SmQhw924DbGeE4PldHwkBWwpfhjTI6YGXz+TlAdXFlqsY3+WV+hDkB2N9UKWgMBrQSJSo
	isuv95i0ZcY5dgn6qricdqZpXCVi4jnMOG6pmkDovGhyrOaBf8iML9V8T8FCPN558VtGodAmxIr
	z6y18YUO+jo4TFvaQDNjUc/az70GwNZmTX6uZD+rOFwZfMb/sU3WihOlKkICHxKAzHdZrC393oB
	4vZ0xZGIKfB2dkqZh+ezBOS0NWZzOsDq1VQY49t/MjxvqfcSqIX4SRfWc267NmssRo89wyARYgE
	DiOCncJWjsG34CTjgmt1nqkdcu01KYAM0SqLB70ASS9tR/NmFOhYP6ChjtxdF5VCVZaVkcPwOkL
	ZgFG7+/rx7WeaBThK2UW3fQvWxNsAB0EW8diEHS5VujWmBZwjzwrJK9CbHaKWGKrw8MMkdywTDL
	CH76MPudafhsFOZhqXN1yrk3oJlXLlcycAOflBv6TijXpFmKG86To7MSNpmfg6kiRT5knA+hvKK
	0sC4I28fSb3kgtQJ7nejTPn9OuJ6VLfl6k/37rWX/+++LndcNYLoNNSHxPopHgM8/9bTIBgqalY
	Mqan8M1yN7vUeUUM5UJF7Vy9i4fTVgVhGgqHCxDaCMm
X-Received: by 2002:a05:6000:2b89:b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4ea5b993aa8mr316696f8f.17.1797363872810;
        Tue, 15 Dec 2026 11:44:32 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f261fsm483289f8f.46.2026.12.15.11.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:32 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:30 +0000
From: Chris Down <chris@chrisdown.name>
To: Gustavo Luiz Duarte <gustavold@gmail.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com,
 Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
In-Reply-To: <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
References: <cover.1796594604.git.chris@chrisdown.name>
 <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
Message-ID: <ayGYnjYLZGGnCPAK@chrisdown.name>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Gustavo,

Gustavo Luiz Duarte writes:
>What if console names were a fixed prefix plus an ID instead? A single
>IDA shared by all netconsole targets, configfs and cmdline alike, would
>give us netcons_0, netcons_1, and so on. They would be unique by
>construction, with no need to walk the target lists or take extra locks
>when a target is created.

[...]

>The target name would then stay a configfs concept and not leak into
>the console and printk side. If users need to map a target to its
>console, we could expose the ID, or the full console name, as a
>read-only attribute in the target directory.

This sounds great, thanks, I'll do that now in v3.

Thanks!

Chris
