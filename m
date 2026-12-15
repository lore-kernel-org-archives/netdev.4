Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352197;
	b=TeTJPH3IJaFU1Ae0sph7KNgkqwIwUj+jUh+HRTeZsdfqLPk1Xh+rjwTIyemGs7xYuqJ2
	 cLQWHepWuBZfOyMzVc8eET9059S1UWchm5PkRNj5APGnPU/DxKozNkv5LVDhPhz8TovZb
	 a6A08WNouCqWCcMqdCVEQetD6KET0MOr1rEAjIYyvyhV3uGWiARlBIcla/Ri4aY24dzlJ
	 w6huI8tsZgxLpmSRCPgWMtfjXUXJRCwlj2ghwPIBD9kaRkfnrXraE7FmKnExuzaFRSBpa
	 9AhyT+YpLwdafAbD7OjBKMbBrD95r2tIuA28JVis0i9FJjqI7DSOQ6/ZX7PSbdB8vsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dxZC+9D8mbM0qsmCV0Xnz3of5M06RZrCxSTHMWXl94k=;
	b=foFIp/KFXJ88ABv2UDivQWBnm62PZRnTUrbxWhiKdH6LED14jd+uOl/EXUkV/FqGz6mE
	 5vqEjvdn6r/7j0w1idu8Z1clENmio/JkG0CK64rhKY7hzvhKhmKlz88yLpNBX9b1WwSN3
	 GrmaHwg69NiOpJ4aStL5qtkBQTAh3zlbrSuwVXaGQ0b6iH5UxL+Bj9a/EeHDzR96LPvCD
	 Z0GBGgzkS/uTQlTItcCApXhSY8UiqTm5awWATDeUoQWCvAxmyL7KyYtgh+/wPVHY/O6id
	 CgeNN6pZiO2DacK7sPHHcRIfzrsua9XI2q+yaUcQokYpbwiy8qTU5cVyUVSrNtWsrMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWwhniiG;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F37606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWwhniiG
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so635617b3a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352197; x=1797956997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dxZC+9D8mbM0qsmCV0Xnz3of5M06RZrCxSTHMWXl94k=;
        b=FWwhniiGizfPc3gMzrxWKBxsIK4Y+sFucHHDslMz15GLY8/sKHYHT1xE6sgpTKurQw
         im7TrHwdFvhJ9PBJzcYS3O/o6r4KtVJ2CZdAaEtM5ercHgY2KXY3bJaD4NEvElqFP9iP
         lMTuMoqswclK7nm5M0cBUah9fUNehsChEhIKfpBw3dJdgmr8wTzzcyyCj4KN3qGSwQy8
         pO1xuHWF1nq5TaNncHOYr2PLb6HjeB29wv5VIN7b+upV1ePFydbE3UcR7IT1wQC0Vyw1
         QYBMa6urx8Pl8NqfAMx2isuZuuoL8ulX07Ao96LKj8tAdTmE+M9Qk6p/eUdE7zJtNtFl
         +YpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352197; x=1797956997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dxZC+9D8mbM0qsmCV0Xnz3of5M06RZrCxSTHMWXl94k=;
        b=2kL4EMS4xrDzVZganF4s53g0ASojhMf4BhVOuxlj6sH5/FVJyXwc7O6lvYAxtoW54t
         3NZOJUkRUdpMadBSt3nIve0EsnaMl0WwjZKE8qU7OzppOONop6lnl3G6i3sUDYxTFzbU
         bvU35TpMudz/6idzbV6sxrYnc1ceh8FBwtwrI+fbjUSwMXPEqIdbiw7nIpcAj9X9Tvl8
         bixTj9ifIfeGPZEcOb7n8fkqW6xyvmpdWieceIXwif5KtZiwJtDi/V+0cWjjqAWQiYOd
         VMPW3qTM3FOSyMGq+goYGzl4gHVyZDmhS76BoEOYhrPiqI8jphiCovNFFZOdSDoa5xmX
         yRkA==
X-Forwarded-Encrypted: i=1; AL+hErEBzbsGJYU9dQTpiuui2HDPV1Afro0xUJ7YDdG80eP/8k975sEVUdMGWoug+P/hMnMDr78FCQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb8lAe0vnBYAqq00Czm06TCTFyOBDyF+rbGzkntgVNUpKQam24
	HADWs+Ueq2W2eswUWvZdZqnlv+PPZonQUiVB3IQytPD+K8dCzntn+MaB
X-Gm-Gg: AZFdTZfHO5cOklxweL4+bzhJ2woC+c1AgLbokEQWGNboDMC7gxJjRmXLhgPe8KZx+AF
	vhXnEkBAy6SF9vVSgE3cDSTF751IODI2F3xEsmYGqy9iQU88/7G8CeIbyMNbrUmphfWgJsBIO86
	5koSV+bVpVkImYq1A+DzfqHwDX3W55qIi2aTV5Wes/KB4sRlxhKvf+zAzEBdtpF157JC088AFM/
	MaOONV83g3BvtmnLpAx+uHI67CPhycmv/cbqyvRnQTq5KgNVf/VCEjnv9IjFjTugqTN01degyWY
	AX4VYDabWsoPjANVXy8B/g8kQUosLGwxvcs8XTQ67BWFdu6ZnJ41fLBLSgCN0H4JT/ptbonf0HG
	7G/rIFiE2akr06LNLPd+HoZUp/6mVrgb6BBY5vBxaXewZZWHDttXf9H+2WJDV8VeV4oMimZQJED
	HbZ3XHERkkmIPHp//XIwcJCUexdDN9e9hJEf8CGY1D24PQ4gZzkJUmKrEJ5+M/D9MICtTL5ZLrG
	Jg2ie8s5tR9yKtKcNvJ9LXBKTOgl/0XEdvp28ZrrFKLCs4W12ICEcK/rqIUWLEa6Zk1tRJoEYvW
	fXp+AvxtSO4zrJYcddgfK2Ivu2UydR07LF0zEgisCM966/9j7FoD
X-Received: by 2002:a17:90b:5287:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b945e6770cmr113592a91.1.1797352196629;
        Tue, 15 Dec 2026 08:29:56 -0800 (PST)
Received: from fedora ([2409:40f0:5426:e4bd:7bc2:e007:2da1:94f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm4867797a91.7.2026.12.15.08.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:29:56 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: kerem300yt@gmail.com
Cc: andrew+netdev@lunn.ch,
	anna-maria@linutronix.de,
	davem@davemloft.net,
	edumazet@kernel.org,
	frederic@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com,
	tglx@kernel.org,
	yangbo.lu@nxp.com,
	Prabhakar Reddy K <k.prabhakarr84@gmail.com>
Subject: Re: [PATCH] ptp: Fix lockdep circular locking dependency in posix_clock_register()
Date: Tue, 15 Dec 2026 21:58:45 +0530
Message-ID: <20261215162845.114574-1-K.Prabhakarr84@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213145847.1992-1-kerem300yt@gmail.com>
References: <20261213145847.1992-1-kerem300yt@gmail.com>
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

Hi Kerem,

I tested this patch on linux-next (7.4.0-rc7-next-20261215) in QEMU/KVM
with CONFIG_PROVE_LOCKING=y, CONFIG_FAILSLAB=y, and
CONFIG_PTP_1588_CLOCK_KVM=y using the syzbot fault-injection reproducer.

Verified:
- 27 cdev_device_add() error paths triggered with zero lockdep warnings
  (debug_locks stayed 1)
- Both &clk->rwsem and &clk->rwsem/1 classes appear in /proc/lockdep
- Virtual clock creation/teardown via n_vclocks works cleanly
- W=1 builds pass with CONFIG_LOCKDEP=n and modular CONFIG_PTP_1588_CLOCK=m

Tested-by: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
