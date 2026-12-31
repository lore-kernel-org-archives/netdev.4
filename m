Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714667;
	b=WWXjrPaqKvZw4ADd6NleELKg9qcc1tBzZyWAqy7rnKNKa19B4wFLdOGvSZRGf9jGtWHn
	 xMj0C3IcqZCoBfDRTSKfSguZZyIKvl/ZUbU0qYkOAovdkr85NjkfHG7CtSAUOVLzCp+HM
	 95rmysu1dboHR5oBAOyDifz/rwsqpruvqP9kqghjb3HRs7WAKrblq+jZKoRBFOoy4LpfE
	 O5wCwaaIFMZd7PjeRhAFUUpAvTNL9xqxuW3V4x4e6MMTK7luvNqs7snMenHZtKmbzHdeT
	 NiybZE4UEBCmzIa9+uYvK1UKrbKCvfPg+hniphYCtrwEsjNtlxp9EL/PUrx/aK7kSdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sUs09OUy4YcnO+mTO/6y3Wa5Wxza7JnSm+MzNhsCILU=;
	b=ye/yZ7oIBy8pEmUjt3PkDqn5XylUnvE379JRS3NtDQkrkYSY4UF5rWPeaEUbBg48Jamb
	 kHLM+RAr72a2WXAhWmqF2X6qpaN/OanO7xn2N0B1kYy7OVMv+RLeA0zoPOifZWswJ0Lqs
	 OLV8LFgJwPAf1dESAwCkn1dStcmVA/BMyR0KNirOEscdDM+rLXfSGEc47Chi8Ti8RmLla
	 ScBamtTfeFJj+DD0mpsWa5FnH/ZsAaJPxUcniyfmgkE5yaBfIsTGAmEvBRNFye9XKcGro
	 EgwZ580OB+WXyR/aLdRz9RCyK3E/X9sQUJZIst1yNxkl/djnDMu9q+0RRMVVi2zhrBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1LSQjhI;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DED606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18DED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1LSQjhI
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso17585498eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714666; x=1799319466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUs09OUy4YcnO+mTO/6y3Wa5Wxza7JnSm+MzNhsCILU=;
        b=Y1LSQjhI6adblOg3YBL2NlHEAazYktD2pHSulpgdf3/vdr2rtT2cc4SHFw4LIRDS9Q
         aLm8qRVbS8Y8FfShmk7tlILRUXgjPUcMntv8rzc5SZiFOsBdFBUMMdUPkpa2VUHudrnh
         /gjh+dJ7wWunT8Bxc127UK5zO3InA3R+mqNd72Qd06FgwTACHjTLOTyJ9+6FnAXK9n5H
         IY188Co9tFma1H/5vaG4BBPX4bWhuVES5emGlR5/JXlt3sERy85oJonL+tpemnHK9+um
         L3WWpSkCvXm6Gp71FoRSVheDybqFieHBDx5oF/d1k3BcvTytTZznZ/0GaMda8s/qnqdf
         erQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714666; x=1799319466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sUs09OUy4YcnO+mTO/6y3Wa5Wxza7JnSm+MzNhsCILU=;
        b=IuZoCxJANCET5vS/E2EpfrOVnbTn1TAFmoN6tZvLL3GDVupl+hP4Uvte9wJsiajqN1
         lOIj7FnG4xjKXWPTwg/zDIWbHZreUGIhdTTWYJ6u2nS9GMteYpCXt/WYTvw1fM/7f0fm
         fC66Ko38W9/8JMM17HiNLMJi+J74dhl/+ELKr6HWtxttN54iKfFnLL47OGtCRsF0YzSK
         AC+SJiFIYMy48qyanghihcC+VJMqm+uloUslfUve6Vaej6nPBlQqLTqnIHxJDlpNx4M3
         G8EX9+RgOY5ndOjinz9pPTJuNi/p73n10ZV1v+q4bkAvlqNa2OEmjoMyQP1yVIAFX29D
         C87Q==
X-Gm-Message-State: AB4q+uFTLHT5eE1XVo8lxqewPPYOua2XP8fz7GXJLn7ssHRCJeVeeC5v
	7a0QzJ1H4dCE1e+aJqBWblisQDMX3t11McI9FYuf6wr1vUBcm0urhEYd
X-Gm-Gg: AZFdTZfCbDEnCeIW6saII0ozM2ghaDN4FIvp7381v15H1IPy6WSzNqZvsAepzmROUqe
	l4cjgt9SBNNZmMTKQIUO3bMfDBf8t/B8jeRtrKW9Q220e30YCHCDDi0Q0gEXSf901PTUpBd8++D
	uiTFUBtoe7QT2/1MDMSZSMDJ3l8xbHBDpGobZG/4xIKZ5l5z8k+wlAfJcwAyJr1cR2gnt/2d851
	5nR8r4hhQ/Sw8zFVVDg4gAMef/GFiv71RI4PhXw6+X2GMIoo5RWLxbugP+PT7+pW5ZuQKyXPXDk
	9s+dtMy1FpDVr7fxqemnclAl6Ie9v+mB/rRw/icieF2OuCTjAExXGQ/RFxeVss9uAkUPW7RPnn/
	kJmPfjenbdPe/0K9fFDYvi8+XKPDigYppFOBzf3vYEI8gbo8/agOteJIAj4MdagU/SoElCFd2G6
	+7xWV8iCsrfEjZN6LpfWOajNvY35puzHsjiGEZYRkJwZCnGo9GbdEkAEk7nFEbUI0dTAOrML/k3
	a24FbkCm7dZ9bLm/J9QW9ITeWDkNrco4w+XBXONKbGKWH8Xajv18mL4RlrFpPIueVl+oktr216G
	g73//TNAlktYAmKRO8liOAnToTpUQWu8hrv0tTcEbiyLdH6dVo1eZ05x9+swdxo+428PFCusrZ3
	q1SzGYq/D2zQ=
X-Received: by 2002:a05:7300:80d6:b0:387:474a:c46c with SMTP id 5a478bee46e88-38b1834725fmr42223886eec.12.1798714666080;
        Thu, 31 Dec 2026 02:57:46 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm56265477eec.6.2026.12.31.02.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:57:45 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Tao Zou <zoutao@linux.alibaba.com>
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	ycheng@google.com,
	nanditad@google.com,
	vanj@google.com,
	soheil@google.com,
	jiayuan.chen@linux.dev,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net v2 2/2] tcp_bbr: fix stale min_rtt_us after long idle
Date: Thu, 31 Dec 2026 10:48:03 +0000
Message-ID: <20261231104803.338290-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228134353.v2.3-zoutao@linux.alibaba.com>
References: <20261228134353.v2.1-zoutao@linux.alibaba.com> <20261228134353.v2.3-zoutao@linux.alibaba.com>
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

On Mon, Dec 28, 2026 at 01:44:15PM +0800, Tao Zou wrote:
> If the path
> RTT grew while the connection was idle, cwnd is then sized with a
> min_rtt_us that is too small for the path. We have not observed this
> case; it comes from reading the code.

This does show up when the stale stamp is simulated. Tested on arm64
QEMU with KASAN (HZ=250), on net at 32e1a4804: a BBR bulk transfer over
veth at 20mbit. A test-only module parameter subtracts 0x90000000 from
min_rtt_stamp mid-transfer, and the netem delay goes from 20ms to 100ms
at the same time. This simulates the elapsed time; it is not a real
idle period.

About 24s after the change:

                            mrtt      cwnd  bytes_acked grown
  unpatched                  21.7ms     24   8.3 MB
  patch 1 only               21.8ms     20   8.3 MB
  patches 1+2               101.9ms    216  21.1 MB
  unpatched, stamp not aged 101.7ms    220  21.2 MB  (control)

Without patch 2 there was no PROBE_RTT at all after the stamp was aged.
With it, PROBE_RTT was entered at once. That first one still sampled
24.8ms, right after the delay change, and the new RTT of about 104ms was
taken at the next window, 10s later. No KASAN reports or warnings.

Not covered: a real long idle period, the idle restart path, other
offsets, packet loss, IPv6 and real hardware.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
