Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348473;
	b=c7m9ve5+YVJQVe6JmoN9GM/zT3MKr29mFiYf+/ugdFK/tlfodyAGJeXudZf6h59GUymX
	 rDlpak/o2NKjqUcbPy41MqVWV4odb1yMzZ2wvsE9tb68hWaH917Ja/14s/y19yg+3Hbyr
	 9IUwuU4cjjCqMCS7WTcguNy8YqFxqxHdIB8/hzuT7KWU7/zV6VlnXjaH4w4/DgZs1fAHi
	 eUJoeA04Jvcvdw/3gXbMZk7NLxIhUXsVhdJtxALs8Jcux/t+SQjjWStJiAARZs/9rF/23
	 2Or/mHA8nN68mhSQJv3ZfTeFwZiJD/suMQPKqSdQT9w4TMrFj7wOtv/V7uGsEvSZiHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AROObXy3233SLZJNtMF7NLJg8jEVB9kd7mvyYJ5A5h4=;
	b=vbhCqdVXLfP277Jyfsk9/jt2+Re4BDAMZ4jpf7esIycgKUYvF9jLnHtlKAPjgWYpJ2yS
	 gfhkfLYcgvsDxifDaLhODtedvipEjgtVVsLRRMwnfFis1fE196ri0afnNIrxeI/sYMEwE
	 fERs0u+r714aqbUOy99gnP32jpxdq4YGnZ3JNeUioUjhGr+W8XxsUVwyXnGanAFphPeEk
	 dV0rkupaGT1apf0SYRSVwH49y9o15VR+iYSXN1K3ns6Iu3i0tN82q/ybOphsF3OlkiA5Q
	 M948hVwGpYJDN4YGp6t34Ir06FU4T9JSEksMtt6KoSWhm988g306mCDi1MoSg8Ot73g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQNPEnOs;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F635606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 05:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F635606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQNPEnOs
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f554371927so24631305ad.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 21:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348473; x=1798953273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AROObXy3233SLZJNtMF7NLJg8jEVB9kd7mvyYJ5A5h4=;
        b=sQNPEnOsXLXZjP+pdW/nFBfiPhK7J+ddH1VEIxOO2k1S1tP7ZVnhgtq7cdVTSBlfqh
         QvCOcTyy6r9V8nvuhnnLKymJsAX8zyuOywzl/EMnsS9rVR3eh1RLVOxCcZ+P9nKQwewG
         1Xf0Fe4jPhjafHyqPELcGwaV1w2fqbNShamSRoR4X4Wki1Rv5+54T1ECmpQdckNBCPcn
         dljWLBl4DMKy+RgIgudSYWkChpVvyeo98OyRnZQG6QFpcQTcnhgKKRO9EtCtOpASNk/2
         gY7WpZvNPbhO/VvGbFgjT47ZLAU1akHI+J/MP6P4lC/b1BkpZ4V5g0N/iph2Wqk9qB0K
         NReQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348473; x=1798953273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AROObXy3233SLZJNtMF7NLJg8jEVB9kd7mvyYJ5A5h4=;
        b=y2Q5nrVAX4PTuJ578jNgcYqrk7mFzUfgmm2DrTPowrVLNkhCRHbZnx0n2+BMYXdfgj
         GCBDNeCMMXu3bs7+XZ+zYAOXyhTm9OTmTkkeZ17YfetYQnXle61gO5Jo25VjBmfjnh+P
         bnBKZZQe7V3GLdqarbwTEsrFkpeMnyRUinzmMf3LLprfgoKCWxH6JJYLy6/RxRlA2Nw2
         3bhwrqjd3S5w8aupLIohJa8KE1gFmqFpAvaQVPMNaSkXmqHi/Xr6mUzxbXUydwN9ujo/
         UB1/a+AbimBhDm3URGup1fYweLOLzaZFNW8K2711NaFUjTXAYTbqQBbW8OgOSYLvhqOD
         1CMQ==
X-Gm-Message-State: AB4q+uEpTDk9z0okYwMTlVkIijpZreLJMx4Ei4AzL0533EJekslNAmex
	oWYO08fmK5EZU91/lN/I5OvnihwHlMRAWQZ5B3DGoyiFuBsMCd7FoqXI
X-Gm-Gg: AZFdTZdJsMjjTqPf7nvpT0/xo3pF8DZT2Nam/oSwyuzeELHfjTsgZa03+tFT5PdXTx3
	ZqAOeFTG5CoLJyNA+I/HUOO2uHfPt/VnbxLL9XHqrl60/ofZrp7wBin29zgNBdT0Fw9YP192mPP
	Qi1g0qj8BPlOYjJbxEoaTHkOuwl+1nkzEcSdc3OdVyrx7tMHZ+4PTla2Og6C+Jtr7gsES0LxRdE
	6TZcGKHN2y3WTnuf3OmRUpA3a6NrBsHjiClVjtioeM/3QhFhjF3K6sdqiE4Ng04ZZrKbPlZJGiP
	gcv5GFl7vE+wt1emXz6uJTjtyqawsvo0KEiteXHZDuOdJWDsBNmViF+VdzXHb9PJE9fkReJupuh
	hhCwz8lDZROyPWDNlqv058tqEkUaZw6ftAZxlj5AReql1hURLqT3LYZSJjGeSZz1vWBQwCwZ/pK
	yH5ZiWlZyTOYetkf3y4uXi/tA5LJqnGJA7A6evpdoCdpjt9UsQO/k2aF5jdeszj4FFnJ+Mf2E5X
	E6u+HxXqyaVMzIRdj9elKgaUM3zvbL7/4a3nH3CFvGm3gKMw42xq1tvXi7Ig79CNJ6Co9/snQ2/
	G+dlrlJj8Jx4hYZE+lJf2F4KYvLE8WJuZpnbW725Vadueb62Q0gTjdZPmoBR8uYlaDEJCpG4TSl
	tT2FmHECt1Jx9oe+5O3v9VRIwtaqgBzGfsQ==
X-Received: by 2002:a17:90b:3a43:b0:3bb:7853:57e7 with SMTP id 98e67ed59e1d1-3bbbb443edfmr9072686a91.9.1798348472540;
        Sat, 26 Dec 2026 21:14:32 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([223.119.20.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm3824251a91.4.2026.12.26.21.14.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 21:14:32 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	idosch@nvidia.com
Subject: Re: [PATCH net] selftests: net: expand VXLAN snoop migration coverage
Date: Sun, 27 Dec 2026 13:14:20 +0800
Message-ID: <20261227051420.67818-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261224100221.57222-1-ilskdw@gmail.com>
References: <20261224091848.37556-1-wangliang.w@bytedance.com> <20261224092049.38758-1-wangliang.w@bytedance.com> <20261224100221.57222-1-ilskdw@gmail.com>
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

The Sashiko review of v9 needs a v10, so I would like to include your
patch as patch 3/3, with you as the author and with your Signed-off-by.
I changed these things in it:

- wrapped the three lines over 80 columns; for that, ipv6_available()
  now only reads disable_ipv6 and no longer tests for the file first
- removed the double blank line
- rebased it on patch 2, which gains one more case and a reason for each
  skip
- added a reason to each skip that had none: lost CPU affinity, no
  IPv6, or a failed setup
- shortened the changelog: no validation details, and no mention of the
  v9 discussion

All your cases pass on v10, in 28 of 28 runs and in 6 of 6 with
CONFIG_PROVE_LOCKING.

Is that fine with you? And which name should I use for From: and
Signed-off-by:, "wangliang.w" as in your patch or "Wang Liang"?

v10 also makes patch 1 smaller. It no longer clears offloaded, does not
roll back on a notifier error, and keeps the "via" device when the MAC
moves between two remotes that are not link-local. Your follow-up can
start from that.
