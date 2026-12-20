Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762980;
	b=5Ql0x7ujtuN++JTUclmV41r9a2GuWm8eStQHaJHyw8m2CWbAQcXbyfeBVDXFh4iN9WW8
	 4BpdMn9tn+ANLBuEBrVpP6KZVSFO0+T5P+EfL3mFf3W66Ez7XFTEdrqMQU4TEG57t/TUl
	 ZW7kfpm/3d9fcmqYWK95dw1sXvoxIRW/F3f6JjBtEOCCFmyamnykXrG0z6WFQFiqs4PSD
	 v4D91oTF2u8G9iegJr6/UVC91ekUCpkLuZX61AyHh0nTLq+HB1einYtotInfEnTlQFBJE
	 LZ2gad2L9PxhCygJewrljjUAWo7UHFS1UoN1tSlbaxMdbboTLktRu3i1Sf+H2M9Sx5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=logx6FDc5+eHEZGit4Mxj2p2PxR93sT+TdW1atuhltU=;
	b=zZUdN8OaFmXItjNrfEUjmGFdkuB6/dCdEgNjNJVtEgFmyAdOBTO0+oaXP/GUU+PR3jSC
	 LyAqSNBQvJJWoRhD+XydJOlmwE3DOlKiDLf6odXxTj7yYEHATCC/Wx2pI1VfSNfslY+Eb
	 Hgu1LutROtxLPGZYLtfxU6aNvKki+nkN8eXpGaTk5Wus2Wc335AmbKCxQFoAYFt3FIQ9Z
	 ltNXuJTkbCGE3/NVXFFRJayWmE0lXe7zIJu4PVrTj1a541Id0rJt5jdGpEmA4oybFt9Uw
	 wo/40jU6g3DdwRuwLK6Xu6BIubAMg35dKo7mXI9a3lVzZKpQlXBVP8+TmnrBVJcz6TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PwOpPn2H;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F56606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 10:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F56606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PwOpPn2H
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso1590765a91.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797762979; x=1798367779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=logx6FDc5+eHEZGit4Mxj2p2PxR93sT+TdW1atuhltU=;
        b=PwOpPn2HlrurKM5xO4yzeALPP9eeXn5XvkK9qFN/LCFoing5zq5IpZPbwBgcUVEtg/
         uPFc4UA0cQNgdHusTrSTp7YbO3heT0SO0YM1jKXWzRUbJVIgM7cXaBK8mm7OWaQUOiB0
         ZVoMWRQvx6HLfhbVge1t/cDt1w1ylREvFKKexS/7z6Vh4wwSzS99KyFUwr6bSXeDjRxW
         BRJDSlWy1Y22UwHXcCLnhi/231vXJ+FkbgLrK85RPd+39FzdStoKanwV4+ddVXFAwM4D
         dbxmk/RUsbOxlKyFImvGN35cLUjM6oWgpYEDv/Nnr6/zmWMrC/HoI04pCIcz4OiLDD92
         F6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797762979; x=1798367779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=logx6FDc5+eHEZGit4Mxj2p2PxR93sT+TdW1atuhltU=;
        b=F5vvMda9BuwJu/dBpoHx79nu3g6gm0kBsNU8XiWhb+aMbw3g37ii6JYFunAG1TUcmx
         M9BHIkb2qp3MNAUZiLpw/xvQ/wEThzMHG/ThL0QyxN4MAfIbf3z6nVoYgQlWCabzI6Ba
         vVjDrNocsUeX1XvuN6k8oidB5LAw+ndCe0kGiFZ6PPgMwRq93L1X7OQyoiV8nCrl9CcV
         g8f0xTe2b+Lxg3JtLzyTkoShrn9I96Wn6Fal3lViKBOwrDbgL+5s3i8DI3yEAeh8NNdl
         8hVIZNMeyyNE1OjCOURzu5dwkHsuJ724khPAiGRrYZ9xMGRU80zVSImKmXLs/PvKydXY
         Kh0w==
X-Gm-Message-State: AB4q+uEnXVnAIcozE93CtSTIOiiDkaOTypa5xsHr58CTmbwBeR/55+RM
	IxOgkz+F/wf8Cn4AAU2XcUJiLzR9C1e/tOlexvafYZugLFAuzC6HtqD3uL7RaGaeIA==
X-Gm-Gg: AZFdTZeLZyK70tSdPKgesU9/cS9hwGfOjMFUFI3xrXnitJUfvu/Cs4Yr9EfG7QL/mdK
	qpXuXvpm5AG6F8HxUKCBzaxeDfzOj2hr+m/EARYkCNpgLeNB/bvM4dMPKNLkaZ9AW/V0NNcld3n
	PEGL2vySqx6fPxl7HZqQD/DSRb6tZ5UhHjcfz0HaLtkA5TiOLA01AiX/ruG064JjJYamfcOQnm6
	0KgnqXCetpff11FEhC4dv+BGejMNiIBKSiungRI22gQYoubFgBIDqchVeLgCXCQAklrRR3rdBn+
	G/H0mH8aeWcDH0gv/8j0suEO6atNgPvM+7nnD2y9RViSi/xeTPzt5YSh+5ep20+u+tWLNCRKNaR
	Q4ly3PjaEBwd72Mwf3uQeBdsoS6m5mG9xqXfffC0UQ4v8RVZfPyWX+OdSfko8/Bn0ey6lqeTRNq
	sM9YXZlZR6UfiXS+yoY4xoI6SMX/L0FCkaPesKRmfB/gGvLgfkLJ/fWMF7Jlr3NIjI03EyDUtWx
	EsHLnOkZc2dvRHG4pR6bJDYRehEO5jfd/yeYr7sa8ZkRj4+y+ckvKIZOo14yJRq36eBqzIWoEIc
	vcgUjZF0K/3AlbuH1/cQOxuna8Et8Vwukw+Cqr7gEcoC2XEjwutw2itMnRi4eapwX1yfkY2EKag
	Cu2CZ4jSb2AL2LBS6sPqQvXWXyylxbu8Rp5zDHw==
X-Received: by 2002:a17:90b:1c04:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b9b4182436mr3220218a91.17.1797762979059;
        Sun, 20 Dec 2026 02:36:19 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b22abesm7943590a91.8.2026.12.20.02.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:36:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	vadim.fedorenko@linux.dev
Subject: Re: [PATCH net v7 RESEND 1/2] ptp: serialize sysfs enable requests with ioctl paths
Date: Sun, 20 Dec 2026 17:36:13 +0700
Message-ID: <20261220103613.2151283-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <timecard-ptp-core-v7-resend-1-6bad78c9-ahmadexp@gmail.com>
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com> <timecard-ptp-core-v7-resend-1-6bad78c9-ahmadexp@gmail.com>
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

Reviewed-by: James Clark <jjc@jclark.com>
