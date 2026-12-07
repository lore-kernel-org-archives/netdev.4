Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649157;
	b=X9tECvFNkkzusg+jpAA+eM3l1ysQKkfJp+TcM9lXYz92hB0nfq6wQi6t6Wn+fdGpUIhW
	 tW/vaUp9fuHRZK+hnm+u+JLR1Yw8rpQNPkDOf61QjWCoVT4MsVa5lj7MlT4BpUiEAIEo2
	 sBjDUeVUdqaD2lR3E5FXmjZN04oTNH7MecbOV1/rlug3CikLSDzykIM7hcGhwi1N8egMB
	 thNaraUE2hqwXTnaf9XQDE8RXRN1FWvGSbC9UbGjYPAKDSHTZ4+7UqX2kx17olwUUcZQN
	 6vlDboKlRoLd+7cmJTzson4z7Xfkg71Ws9tcbB3kLvz/2IXJ46qBDLOanKROGXRHTYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=c9AMf0yAWDYuuZKt/Vj+pE2yQiCSnX5pruImmVvxCZo=;
	b=BRM7bJMh61G/RxDMn+L/BDTjJJUpJRAPHvufu6P7VH6TBcolP16nPSENPLW3w7+/2yJp
	 RN6jIZAHSld3m3+lZcTy5VJEUxpdlR1U1r/GwNyVttuNm/0S2Jv5/G/LCZpnHlNrzEyzI
	 0zp6IhGnVwRjSGEGpwAwtojKbmgIQIioIGBBaH3r0FNr6Yc3ys2f9fJWxPCwSMeDIgvrU
	 gMhPC32/NKDqVqYp3IFi+yj6sbg0X6CvIhTRqStNdh8x2MgBjACKjs3hYCr0khTxdDHjv
	 GGUl55gnXY0QH2KxydDsY0IY0FG3GjSYzCjPz45YkCbQAwrMEaXRuS/8+ry6KI2mzSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=b6WjjCpB;
	arc=none smtp.remote-ip=74.125.82.98
Received: from mail-dl1-f98.google.com (mail-dl1-f98.google.com [74.125.82.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFCA606A322
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFCA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=b6WjjCpB
Received: by mail-dl1-f98.google.com with SMTP id a92af1059eb24-1b5d5f12565so2220809c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 05:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796649156; x=1797253956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9AMf0yAWDYuuZKt/Vj+pE2yQiCSnX5pruImmVvxCZo=;
        b=b6WjjCpBQR1A/aNWSg54Q7zpN7FwiEh1eEfVWhzxacOW7WqSmYk9JBDN00a2CvSmtV
         poSIs1K3Fj7JjNYhTnk9fC+bOOISGwypwTX53MjyOF0bSgzANFmBht1yo9DsB3eS6wqi
         PwoTmiAKMtka8gX6RVgZtgMeK053O3ADJC/fnGvxFhc01QWW/96iytR/cLqM2kyEJBpn
         wxeAeK4ua7a7YgLz8JUiwncWFvb8dmmNkM98lxJLRDUVhu9Qbw4Tkcz4nF/aLLt+WSGe
         OabLNzxtI4vITxnNBCjPIyQo5kfInj2cCywHccKI8Ika7wp5z7GNWR2ASXZo7PbFXLGr
         hgVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649156; x=1797253956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9AMf0yAWDYuuZKt/Vj+pE2yQiCSnX5pruImmVvxCZo=;
        b=Qz+5OKz7vztPmFYQo4EqrJv1LKyWSY7m0YKXEPSbSi01PcrzqRjUZVp6pwI7QSClXF
         CoCWGJrPU67pMXGA0B34OXcsUzb7eS9nSDjPAYvihH6lrAM+jjurymF1QxZGUJqqBzSo
         26eQBoZ65Nkm1EZItj9dJgt+GCGQFiQbfn2g5mqrYOekM4RCV9Vg5L94+IxFXS/oMYqD
         CvE2G5D48VYBctDDd42/6VPb17KkGxgAI+czexK5nShxwyWBqjIiHLpODXBhz8b4ErZC
         ga8/mlJH1gP09EXjAUiu1GC1g2SHrqstLRRXJy14LbKcFlm+ZFBp0UGhu9undWMxY4lV
         dRwQ==
X-Gm-Message-State: APuU4Z86yp9CqqUAmGaYrWoOz3zHdoZkEi13oqwz+stP+nh8j9cTolwr
	n1trNmEYyYRntFArBcJ/js1xYSYlS/Olpp4vsRso74jk/tgzOxAAhzBFzXk6AXj53ZgD94E33Ah
	8fYf3euPLAEU2x9LV+vjbLpITiQ1H9AyC0y9p
X-Gm-Gg: AZFdTZdNb0CV8N6xaxMlycpFp0sQSMiaKDAmqWbcqKXSiNGk0NT0HbDE9db3veTt6GI
	N7x04P6l69G18XFn+17eBaOwg53/mrn0cDyTTms41CpK7McP7aNQNmYrU6Ejf+fsaupPIlhyoZy
	BZbGsAnq2Aa33mVwEOpEdvCGTtWVAVAhm2Y66f/TTn7HlkjWZV/I8Xb1MyEr0bbYVA6Wm9YAby7
	JdJPvdfdtXGluA0eW8Osctg2/GTX9UQyA3pgjRngwIodANS67ISj7rip5x178Hk2LT7HSFzn63U
	sMSLcjICAHjRpXfZ8Qt+XBmbmmEz1Y+7vyNEfw1PCnyozg+eDBAT37zR+zfOGLVJ1WzQBrT7FDP
	9Vwi3gD9Q/ka98Iy+g8E+spZ+uMyHRTg8gfdVwDE=
X-Received: by 2002:a05:7022:294:20b0:1b5:3417:9bc9 with SMTP id a92af1059eb24-1b5d7233662mr9994541c88.26.1796649155530;
        Mon, 07 Dec 2026 05:12:35 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875223453asm1753619eec.29.2026.12.07.05.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:12:35 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D98CB3400DA;
	Mon,  7 Dec 2026 05:12:04 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: hangbin.liu@linux.dev
Cc: netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] selftests: fib_nexthops: Reset rc before the no valid neighbor tests
Date: Mon,  7 Dec 2026 13:12:04 +0000
Message-ID: <20261207131204.1535284-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axZyHMpvjvy_9WuA@fedora>
References: <axZyHMpvjvy_9WuA@fedora>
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

Hi Hangbin,

> Each run_cmd will reset "rc". The later checking only make sure the
> system works good.

You're right. This patch can be dropped. Sorry for the spam.

Tim
