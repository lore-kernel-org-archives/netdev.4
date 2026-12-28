Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422293;
	b=rTi23wzA8t+9rW87RsgB2I8TUUdvA2DgDEAa9RI4UHDLx9YXNurMIdd2zen3q4bNZXqp
	 0OdnytqFeEYkKpLPA4WeuicNW5nBmMYvwlq31EGiL0jGFQYviTrF7P5UUncBI5Ozt7vcR
	 L9e9lk41SXzDdx8w+Gzcm/U6cVTBsq61JA40ckkH0s40WdxNwo0qojlW0wcYHqXYzfad9
	 wOlClarlnmITvnx/gWXh0t+wbW5i8SLVN7mlmPPd32Q8l11P0PwDPR3vSC/yVaQc4LpGt
	 wYKr8LxyaDAmIWVnwztOdpT6GBrk2f2+4TttHeikBFRrxrHhG3BaxogiGwATKBOaUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6MKzqU0dL0BAcVwteyooY00xfjTgenRNVBkqzDZxwoE=;
	b=g7cSRWv37pet/ftt0+pgsP9Ton3sYCsgvLrDi21Q+PWb6DZGEYlEIgV6IZgYnoPKoA7x
	 +q/GSKvTN2VT8PCKdyyi9BD2lIUF/iR8lfrJQVbVQnjmwqkJCu9kMMIqEZlbKbhPex2DL
	 yT2g+vyiJHRab6WeXqW26Si5YTO1rlFwtTpNBBpMvZ/Ck1AN68Gmjt0S7pTfAa++96lU6
	 6yJUcv8U5vEOIxoEmlS5Ohov869GnXkl9UgWKE6FgXmFWzGZHXVjmdo24A6P0VHeXJJP5
	 AZFjQq9G+1pNthyUHE4outvKMnVZpbt1buwMoBzo9Vp2UWNoujIGK/0kGWYnvSXkgJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RQX6v71p;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B661F606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 01:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B661F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RQX6v71p
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e647b688a3so2711795b3a.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 17:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798422292; x=1799027092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6MKzqU0dL0BAcVwteyooY00xfjTgenRNVBkqzDZxwoE=;
        b=RQX6v71ppT1ZLvy5L76tsscp2yc8JmgFoDrlGnxz0Dt/h6P8dH8dLpRk9pNNQTG3Z7
         Y39ljS21Dy4Sw70qp7dJAu4Tq2YwrYgxRxBBeLG70niYXnxh6lF5vaqF+6n1114z9Eir
         wfH2+lnUwlIVJY8gIZ13pG1w3rESkHWuvSItpw9IX7klmAf6epsn9LIX1Kb89fNlUUBr
         hcz+3P4zsTbGHsPm0ySzZYCkFEtJxQ0mIIuhytFxScNlv4wfH7zFBk5bsJJvDmC6l5wJ
         3IlsM78POWKuHmaL9gmzV26ns2bkC2u9/qpH4Qd8RZsTCOK9onBy4MsZXwq+Q4R3fmO1
         BSEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798422292; x=1799027092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6MKzqU0dL0BAcVwteyooY00xfjTgenRNVBkqzDZxwoE=;
        b=BifnRFpGSW5OwESB+/b4cWxYH5ZdCGTm7TLh5CjqFoxcc8V0jI6SB7Q+cOg+FgEMVH
         7mvtQZeS6yS0fpifXMhxLO7OkScbz4c+89eg5oePoX+jkmEebwReJK2Ley10X89skO9A
         mYy61jChxajyd3gdRR//5AFFH9XZu//QU/Nj47xq+IOLRNuhPGHlIFmeF8eCFzoVkVrY
         4a8kXP+wQpCFMAoySh16xXU9fMF2xBa5Vy13e/Wf8KwcIOTX7RL7Kdn9N3AtlqYdVaUw
         b7+ct8K2oW7gFlIdFiUDIuBNJXw8hdurjIjpSQPuSzgqi0MBwycju4j8+whIis/Eo+eW
         IxqQ==
X-Forwarded-Encrypted: i=1; AL+hErFvAvkNrbie40c1jeXr90CMcoMa/lQUoo17wWqyKLFltzlNNS/psJO9KW4YOzFSxmI56w4MLuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRaJgJZi78XoptT7KFwqJb1NRjjyzayo6VQiH4K8QSek+2sglS
	wq2AoXROF7wttgciLAmgyVi+GaXtatTzv71NF4gwjLSGTGhqES2vVzjdojjsqJpPJg==
X-Gm-Gg: AZFdTZcdvQUTfCAlJyClnyIBNX3t3+ZmKKjPVcY53jd1LahFXg5umtFOqyEN1Hf2sLY
	VwvKjsyzEMJ79xDENsHtQ8ivuueJEbItdSkA4f2wKTAhdzw7+ZVlgH6efcjC5YgTlsEYFd7mpSr
	loB2yWa1IeBpGmWw35pwQNF7OEMS55flkoc1RHRsSHX6+VSGJ3PgtISYG/RXW32QMDzgnN4/dy0
	0LpGdTyWfrpiWK9F0FV3XWJOE9vnUPcUVIVSxM5ZK7daCGCpWVBjo5QiBJZOhXe8ffezFxseqzs
	YCSbRb/S0Vu/Y+FWg0bwK3M4CtNNQga/V0Pmh8WsgvhcQ8SByA04vfzaG8vCZp4u19mtTVk26oI
	/F4gykz3dWbaLvBmFDSDUd/cGV+MTOqsVcEEyUi+z8eJ8QfzJDE+EN/TB+fmUM60dbJ7F9EuTx6
	zzDCjKQ0xHjYLOOLFwzXnri+f11kl96oBr4RxF/ai9G3CMOEDPF0I5OTTWGWT/f0uVI/bCyUZHU
	6KlUxfl6N5RTSgdHUhkqwkfpsPPYMvIo6xqhdJPj63OFMODDzqoR6kww7lgo2CSMv1zp/k/yuj+
	Rqj8IWBa72AT6TJWMEfGvLMgxldpbjUjExGSjunkabeWzKO4sUmmMIySrAaEUg61s+pWV6938hr
	V0hECEQK+slkF/5JU2TibDvpmGZiMjFP8EzQ1SnhWRvlXrWR3SInUXDHkmK+Q
X-Received: by 2002:a05:6a00:e0e:b0:88d:4241:9fa4 with SMTP id d2e1a72fcca58-8f274dc1b5cmr10827262b3a.11.1798422292014;
        Sun, 27 Dec 2026 17:44:52 -0800 (PST)
Received: from cantal.lan ([58.136.73.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm18817304b3a.18.2026.12.27.17.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:44:51 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Ahmad Byagowi <ahmadexp@gmail.com>,
	netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	julia.lawall@inria.fr,
	lkp@intel.com
Subject: Re: [PATCH net] ptp: annotate the EXTTS pin configuration lock contract
Date: Mon, 28 Dec 2026 08:44:46 +0700
Message-ID: <20261228014446.762342-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227-ptp-extts-lock-annotation-ahmadexp@gmail.com>
References: <20261227-ptp-extts-lock-annotation-ahmadexp@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 27, 2026 at 12:47:17PM -0800, Ahmad Byagowi wrote:
> Annotate ptp_extts_enable() and propagate the same requirement through
> ptp_disable_pinfunc() and ptp_set_pinfunc(). The sysfs and ioctl entry
> points and event teardown already hold the lock. Keep the lockdep
> assertion and leave runtime locking unchanged.

I built this on net 38541e187605 with gcc (arm64, W=1) and with clang
23.1.5 (x86_64, context analysis enabled for drivers/ptp). Neither gave
any warnings.

I also removed the pincfg_mux locking in turn from each of the five paths
that reach these functions: EXTTS and pin configuration through ioctl and
sysfs, and ptp_disable_all_events(). Clang reported the missing lock each
time.

Reviewed-by: James Clark <jjc@jclark.com>
Tested-by: James Clark <jjc@jclark.com>
