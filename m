Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564404;
	b=LyeOjpJe6dbh2PwUEsGvcMv2SoRTdGKbZG08NHYOcYtJx7lWAJTyCPlkqESFP6zl6ELp
	 aFD2zXwkEHx4AWM9JKL5PGm7jWZ2LlyFq7pL15uMlzBfkH6vFtbk5q9Hd6s8zXp5PRehv
	 SGrQXLwNUdxOe/tcIYkIv3z9i9YbbHlqRshGnab1oHOUPFZ/92p36SuhYOCK7X+P8mnHe
	 yV32jt4NfcF6q3Q/Gb0KLOEG6J43FMIzUFOxSAKW1KeCsGJ0u0HZQWD4ClaIF/IkJc/ea
	 DMrL7OuHf6pmWxzsAb6LCZKuoNMaxLsfDeR/2cshzJKW2ghLsFzScqHd+dBAL8Di4vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QGFvLxFmLwdMf+SZ1936t7zMEYPHApkVhmhnNC99WbI=;
	b=Ng0R8pD3v9IyEf8WDvK0vM8R+Cqr0cXsSlQqFVrT9/4FizySjT239Zj1URmSBDp3iIom
	 qIUj+bHTDTSKsfkRShWS1dQgvSf9cyP9mu2WR6g2T64uHt4m0aqz9ldZpMEZD/dbLIQCZ
	 PC2hdB/VKKdt/GapmFDTBT8LXD82OBD0Ny+zfHVy+ZmN/LngbH+8NOqCNcgJff50Nl+Pt
	 wws8xOrgP/YhI45qaTdqjNDYKgPkl5J9ptw0dGUNeOk5C5VvGftPZZCg3rpE3yEM609dq
	 DHOt+b7Yi+dzscLvvjojIBW36VSUp7iyLCeSiWtBmrIuRpOHqDpvpLDZs8UNvqW71wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebyTUe0K;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49449606A32C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49449606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebyTUe0K
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-170135e43c7so1848490c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564403; x=1798169203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGFvLxFmLwdMf+SZ1936t7zMEYPHApkVhmhnNC99WbI=;
        b=ebyTUe0K0lHFWjdXY7J8DiPu4Jl7jHLXwxDkoClpQKkHDyAbD7AmtFsnjgmJyr/eGF
         tsWDc5u0M+uMWQyoq4nCPvUJ4meITsB63AKD+psULsImxLd2Oucn+xOnSuyq2JW0f0qQ
         WpdC8i6+F7+q6N6YvRnsaPG3mPlqhB8o5KRJDt7NWqO0dtkVRaXSjZgtVA4513e60w+k
         Ib93Dh+wphEARMYKcL80oeBwVsk7Qyaq0HzGgzHat/AggbifXLRcugwxQGia1sfRNdTI
         EBkEW2f2ky00cGtSev3Y7hLOW8og0wDDrJ5+QFefdI1YGM0eYCDqQzEKSk4/cgBae56I
         4h3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564403; x=1798169203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGFvLxFmLwdMf+SZ1936t7zMEYPHApkVhmhnNC99WbI=;
        b=e99FSS/JrXjTADUcqN4tAMW0Zobmeu22Dl/zMWO3jL1e9RK3Pd0DJMTBHONbjotcIk
         6/B+j2sVgdWQN9DBPPMs4Oco6ieIIPemuq3KyaRhCqIFYBU6sPg7DuBpXaj3v+aCfcfv
         ZoLj58UCGgBgeyMWJqd5dzIX8zAL7AQ8AWAp7mdufFUvxY+8sHK3ahl+BGEqO/NXBKCL
         g2f6+RET44sv3QlRmxq2eceI8plxc5yUQgidHPnog+2aEdkKjNPWCQ6JgUGqX1n+X/iP
         68lDoPVzO2F2sLzNr63FoNelDnv/qbZngzAPzG7+BxKcex278bpLWiEJgNMoJ1Wkb8Ee
         id0A==
X-Gm-Message-State: AB4q+uGnf6VG9lYAi/u2femFI7/Q3V+MIzx//+ute26O5Qz7A/5o39ZK
	6ZU8ZKjIG2ex6yz9iyYbqLYYqU79SoLsPGHNCUbyo3ExvG4F4zSe97Xi
X-Gm-Gg: AZFdTZcvFcVGtItRsR6tbjz+BxRNr+p5STHjsAjyUDxLqRvevmM/fGmJDSlEOcZDq+V
	RhKpehfF5j2hlY6UthGVhHdQQwgtxIb6nr90K7sHNalbdTvap3J37PcDyfaWPiyMn9raNHYk2C4
	YLC+EeMf1nLpFnaZIKRkinWp+Wyp1ty2/0z+DRoNrEHizuq7uBz3ji4Mhxck+hSe0TiI57C/EXb
	5MPi3ABTeRmhXPG/+cHWRxRSHS2zKggdnUtyjsgJ7FnmVVdI0SdMx4ImhJvBCIPegCdHzKBYjN/
	EV3ufQgvE6MaYvPic2GlrdFuUKQVIsKAlXL6FQj+RwGPyjZ6QTXffchuevHvqaw26QoTFjQc341
	zGx2WNYuVozdHavPWNtSCiUgOtjUOyown9MrfjgKchmXU/uMVtnqehjwt/nGeBm+cWszTubHhWX
	jMXyYZyMAlSYWnxdaoDKSewiuzntAA4NJyya5EyAksgM/9ns9Ri8Yd57v/Yw7TxtaAbwFWQA5Ja
	/jW21Q0jNyycZ1Y0+hAxiUhPkv/k4MjVyg2iomVLygQGoi8RmsszsTnZEuekcdPEwlTljHwPX/x
	U4LdQ9nUuFf2urEtWL2VL0iFWszc3u1B+Sc/txoqG6zC1BNvx7UwDoHYoiG+UVYC9KMJfgZYKxX
	9A58wxposrq0HvHQFqLSgmTLjdhdDV1ZZv327wO9i+L5oBibeQYpYpuMetNbYtYE=
X-Received: by 2002:a05:701b:60:20b0:1b7:76c3:b094 with SMTP id a92af1059eb24-1bc058c96d0mr4145248c88.3.1797564403017;
        Thu, 17 Dec 2026 19:26:43 -0800 (PST)
Received: from cmgs-mbp14.turtle-clownfish.ts.net ([116.88.205.165])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm22603638c88.14.2026.12.17.19.26.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:26:42 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	nicolas.dichtel@6wind.com,
	kuniyu@google.com,
	mschiffer@universe-factory.net
Subject: Re: [PATCH net v2 1/2] vxlan: reset destination cache on MAC migration
Date: Fri, 18 Dec 2026 11:26:33 +0800
Message-ID: <20261218032633.19198-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217122929.38361-2-wangliang.w@bytedance.com>
References: <20261217122929.38361-1-wangliang.w@bytedance.com> <20261217122929.38361-2-wangliang.w@bytedance.com>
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

Hi Wang Liang,

This is the same bug and the same hunk as my series, which has been on
the list since November:

https://lore.kernel.org/netdev/20261213152746.1354-1-ilskdw@gmail.com/

Its v1 was exactly this one-line reset. The Sashiko review of that v1
found that the migration branch also leaves remote_ifindex stale:

https://lore.kernel.org/netdev/179432251224.994134.6565482770882182020@kernel.org/

After an IPv6 link-local move the remote keeps the old output interface,
and every later packet from it enters the migration branch again. The
current version also updates remote_ifindex and offloaded as
vxlan_fdb_replace() does, keeps a "via" device set on a dynamic entry,
does the update under vxlan->hash_lock, and adds a selftest. v7 has the
changes Paolo asked for on v6.

The two series conflict in vxlan_snoop(), so only one of them can be
applied. Paolo, Jakub, how would you like to proceed? I am happy to fold
the IPv4/IPv6 migration in both directions from your selftest in patch 2
into mine, with credit, in the v8 I am preparing for the latest Sashiko
review.
