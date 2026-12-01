Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105863;
	b=BI8Gn/NcP49af+Kl8XhGfLDX9gXwlpnEGjr/VDai3hSeV6a6zYTQcMXdkUTPWwjQXL9N
	 QZT9x1fJ+imhhtRFrJCnwICAOFJahL7x3SgfebPZrl7kBylIYGr0A7adFaIIBAAVhJIr9
	 5qfTq+Wd5wAFEgsMvJH24M9gbMwKyWH50umIkL1qjPO4F1Znahrmk82tuKqtn1BTmKpWy
	 iWhKdcDZuCels0q6UKXfs7V910lfdhqDvJsCE2bBy5yNOVuDBU0smH0SFv9fJCbSu2uuo
	 xVsbf4jwrO68REwWET94QvPuTucvYLHNW4gmX6Wld37lcVFY9lf3sjFa6+IJSaqs6Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5xKAXHoVPm9bDMJu96XWN1M98s5q7xHzoNBKjSF0XRU=;
	b=H/iAPTzAeU4ZFq1cy8YvGmk+YXr+ChsTP/225dJ1t8mGC7yQHZNPsrU7CRJmWzz6L3U+
	 U9iN0XXKE7Ja215Oa5aEl6dU2+cKasdzjBNgHWX6G1Ky9Dp6Oefd3K935tC6AtCQoZ1nE
	 LppRCx4QsTD4Q9mH/4jvAWE5k1QTnbIpiEJ5h/zAzPyV5EBv6A+pGp/T8IM3qKfJUbV7D
	 qhTMnxpBOJruWhqB9WzkL0dQ7ZseZZgsA6Huut02BdZAVTCZkJ+hzmZn8abnoi+KGAqw0
	 THHHaBcYUY3L3pprW4YMilDXaCRiG4SU70VRYhsYXStRvvvZBeu3eb6QQ6WsaAF0VYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtswiIf7;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBD4606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBD4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtswiIf7
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1934128b3a.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 22:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105862; x=1796710662; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5xKAXHoVPm9bDMJu96XWN1M98s5q7xHzoNBKjSF0XRU=;
        b=BtswiIf77swyVcYbh0zPO+tJbH5CuYTH3eGXjw0hSw5/OcnndcmqaK751OiHe/oRpf
         F+U8TwXqQHSxuKIEc7nXpWtTjZh+Y3rRCTUic0hdk2oBxDcQwt1ocQMX8C+i1vRZ4Kev
         bzBIbZHx17IT9xrPc0mgMW8mfftzkZ19Zye3sCh8somAt/0/THweynZMY+TXmPiV0NnW
         NeYB2PY/qpSBc+Mi30Yr2+mDuKGmX9juievApMzUB6vWRYGVzK9NuZVi0bu90oxcgcvC
         ckrG+ubvjJV85EvjPtmNWE9PkZE1995J2smUWwYr4AN4jGYvhkhLU5ZcxEyOyjVk3NCe
         m/KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105862; x=1796710662;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5xKAXHoVPm9bDMJu96XWN1M98s5q7xHzoNBKjSF0XRU=;
        b=exfy3RHfohrRvmEGQFGypAJ0t2Q3MXn/GkIyWWLRuhsYLOTDAPkjWuOJcf2rVeUMyq
         poDcBKwVLOKqvqewtp6/uEA2ER2r37462lQ1a4fWft4QJ0aT2kaFyVO65fzzVqVI8kL5
         heKy2GJmfgQqFP+ABZiXbOc9HQqPvYtFdhrgAnDn4yMpvtY9jDA0Vw9KuRhOg8l4ybCq
         T72ThXNEYf8K0YkydABc1cBZGPk3WJZt+/kgMS3XfPk/vPpwLSqtQ6S3F56S38+6p0jO
         iz/hoN4lQg6LHBn+A2cJtT+dB0IBOgEm98DZFBeR3euKc1N+A72woEsJu64KPCFlQqov
         uRrQ==
X-Forwarded-Encrypted: i=1; AL+hErEAON5LIqjoWvETjAw79R39HkOiZZWnAzd9HPeexALKJae/vfjEII+TtSML94rvY2tOClp/LMw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rquR5KyyQz3WaVt5hRkmsaWkEqO9z/lkjbnnUPNExVtdrS7Pj
	WKSQa0SHsJ3IluMfQLx7cZsIJClFbjfWSVRMGpo453WnuzhlS6leI5Fu
X-Gm-Gg: AZFdTZcPjjO3PlbzJKH9/zmu9BnEGUN2ZYoLt0XnKaMKUkaW+VUbA9SUq6zWULgggWW
	+YR8bluIHe5NShfKN5vzdHWMKsf0SmJUcyh8h625wthzJxh8f6SRb4LbIBK8EGXEs3tuuoswxkU
	lo26rzrp1WuKz/ftnhoDhqeHFrYafFgRW0qJlFsQyTyHSxp/JbZxq9UU0bfD0b3wBPktgykJO/g
	9dU2deuvkPlgUXDG/vRWoHWcRf6YGBYQ8FTC2Bk8uIB7FAOSr6xLIp4aWnQp/N5/G1TKQPiW2II
	0JgloiLn4zLuc6VPSYcCqaLytwpIrFFgeaamLY2ff/TWVsFh4J89zrUnfm7ewY5y9qqY9sAmkN8
	Mh9z/IIQ1ZsMk585yjVA6KlHW0TvXwSowA2OcPT6TEAC2hwPfTKPJhMI6ERoGk9/zmATbHDcJ8Z
	CnohSc7TxUdICmw5O4+lKKKFoe+ZL2s6MFuZkvx1JHl5+39W+JJ2lM24GZ4St+zcpuQRPEPINpT
	EWmBSS3Ku0DQfOKTnwif0Ejan3j9L+fKqN8qD1AXMjL01iT+JchLNziiMPoGxYZ7wRreM4jrqmv
	piUquu2LJxa3G0uzx2YU1AyeHqo80c9mhXqXzyLnoXLRWupR1TYecnhQyrthV9S+S4LE+IHuKeJ
	hrXOlNG/As29RxQ==
X-Received: by 2002:a05:6a20:c6c8:b0:3f9:9114:8030 with SMTP id adf61e73a8af0-4014ee51501mr38629130637.72.1796105862110;
        Mon, 30 Nov 2026 22:17:42 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f83dsm19214714b3a.39.2026.11.30.22.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:17:41 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: willemb@google.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net/smc: serialize clcsock release against CDC
 receive path
Date: Tue, 01 Dec 2026 14:17:30 +0800
Message-ID: <179610585056.84615.2078192857285494033@gmail.com>
In-Reply-To: <willemb.db8d33da2b70@google.com>
References: <179550535135.21127.16258389542236461283@gmail.com>
 <willemb.db8d33da2b70@google.com>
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

Hi Willem,

Thanks for the careful review - you are right, the conn->freed write in
smc_conn_free() (under lock_sock) and the new read in smc_cdc_msg_recv()
(under bh_lock_sock) are not mutually excluded and would trigger a KCSAN
data race.

I have sent v3 with WRITE_ONCE(conn->freed, ...) in smc_conn_free() and
smc_conn_create() paired with READ_ONCE(smc->conn.freed) on the CDC side.

Thanks,
Qican Ma
