Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322653;
	b=4VmHi3ZoU1zP8sDXrqQ7M9zhytWPONsIuUIFpyNST8E1NABJreLTEqUZ1uRGJDi2F5vT
	 lbmGjznX2OQx1hoG0BVmdNjNM2uA5OsKpLfzhyLcUmQL8AVZV2qg2iq/395kR1DQwBuwJ
	 xKcCbZqfn3QBt97HUtyuc9y25+gZo/tMpcEoKqgQX7HZw4FkcZf5HXgScYt2vkPvCeiO1
	 MpJk6H8feBbkpNjwjis6h7MNX7GIp7eFUs4N0l9U6Rf/pB1qNKfDl2xxz5ob55PbjaF9F
	 +z6qFeEp9+BMHboWcaXgwHDs7pbWbV2oXp2m/i0vII7noitHlbSlKNlZE7XjrH+27Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=zyJELT1guCVXKfiIX3DGav3WR8myxgZCwtnOQodfl1U=;
	b=hRH63TC4MrN17RfMcwA0GN1zWsj74kUiw2jqyjKMGBD0YnOK5PmcquF2/wJDmNJr0dmq
	 LgzuWdntap77kiLVui+9F7q1QE5rU0I5eewVsPNdRsAvRiDetKiyYZijHJx92mYRo76fS
	 POGld+ccrPX/CsdIIPE9pghzX5LwH4OkjQKRvjggJvztLr8M6XAZaIkpFxoKGh9LwEC9h
	 pcDtLhn6EpqdUMs8u6tUe8KEJ4uys+oaOHZdSFR190AFG7HrLOZ5rMTJlRRgxMUwTxDmp
	 jfm8rhZuKL5FO/aRJPZaEL1ufka7tSLk/MBCq6HNAQH4uyvFWEE9K+zD+BFg2g3GnJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v2qP/zs0";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8298606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8298606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2qP/zs0
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so663355c88.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322652; x=1797927452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyJELT1guCVXKfiIX3DGav3WR8myxgZCwtnOQodfl1U=;
        b=v2qP/zs0jcvnAAdPK3jhsuUSvp/fBh7t6mMrF3sdkVd9OgkSBdva6/mxGn0jsljk37
         Srx4x+ggnHFKbVYwORKdmbqz4Zj9Nn9xUDOYmSyDqsiJdjZpsrQxyhDMJNkiYZFRnvYJ
         wDU0Inyp0271i5pgZtNr39HjqhvLI7jYgXFm7tsIFJKj9gXPYt+z6iCE1HevjPw4BfRg
         Icz5el6uSx6+u8KCGEpHyP6Rk/yRKjRINKqhhLjCGJG+xsYnr8QItfYWHMommlA4ZshV
         NbcPcS/AiysYnWnOjHw+V/UWukzh7D78g2gccioSxLOBwvGoo0f9HzXr/EU3ekAB8Har
         MyAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322652; x=1797927452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zyJELT1guCVXKfiIX3DGav3WR8myxgZCwtnOQodfl1U=;
        b=M5EHw2H8U7DBR2KYS4Bgl8FRE0Hfs89rCYPU1x9GcoVjDlkgahe/lmmLN+jqzcc+UN
         yC0WrR3cYINpoxsK1fWzvr95i7Cj792mOlAhLlptOz9XYS96V9i88bNQgUQ/SxDe6YsZ
         9GHtjLSQTjPYAhiQ0f2oia4idF5QoaTg0VK3L5wz4yg96PkuMDuvz8Dz1Eww58QR3alu
         In0ADZ64ZM4b7zW9cWtf3vcTgK4cWZW6OELvlHgr7jwaP+mf0t4auOwrKIiTQE3uNFWq
         ho38p9zxsHC+w/hF3NNUV5lSK/pefR2AKoQB8pZsUEhgOq24CQd+FHAtU5DGHOJ7LMqo
         dIUQ==
X-Forwarded-Encrypted: i=1; AL+hErGH78fFOtiFImdVJ++VSUIgovwwuw1uuRCjf77OQiwlTFkvddhGNSZkSBfvM3ANkMEyg5hNyHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qWH/QLpDR66PJivMWM8oBvz3yXhSdCzUxKG381kECbltPAXVS
	0Mpx9CnKewTlqDqGJTRcnhNS9S46wyw1nw1YPHWBSmhbvOw8gd82lVyw
X-Gm-Gg: AZFdTZfPb8KEz98+Q8Ny3EBFmzoPJ9Lw19telDupuK+b6Svm2xl3cvEFl8AR5N5zk5v
	zZ2TjufvA5xJV93NqUQPFFEdI0IKv2jyCYITykk3b9HF35ruwYn7tawBFDncrDI5yO75FgUgRsq
	7BJeyVCM2ce2/AXLY+nRGz8c8xYLTHLV9dflNjC8BGtirc65EwMsxeRAh+yukZiQ+PKtN0lWOrU
	p/Z8PJ+kbcAJzaXSwbAHCaFe8LD2366hcF69bCOYBGqFJXbcuD8dGVyZ+NYOn6KQK2gJ1phWNcF
	CRXW8qe84SW0hYkpY+8bZeIT9PRejJ3LvtQX3KPYR4kDYoKGvDKxnvaqiVNiowMdOZRY/0sNHVl
	6o6g51sLp1rgpz4YI/u9NAzvJKJtHgZRK3N9WuDxmgOGmiHTQZypUN0Gp3NHa3b85wQBTkmGo8l
	4CHUpsTdahfkoF6zktWL+HSq6JeG/tWM1T2mnnLfPdKS//xfXkL5IC5QDjCiArOUfvQkI0P1D2C
	Wx/mHaAJTjYLoZSmWMkMqLY0LYuciF1bESRdKCE/PbtcI/CGms7kjAp/zYgn318XOed7P8Y11mk
	AQZnTBsmb6QfApGdcz4ORvpyIeIU7DB5fncnJENehjofOpGXoTf4YWoSzHTKylROuzRHKwnXPyH
	I9GB8K9AjpuetejO72fu2WqvRZ3+V1ug=
X-Received: by 2002:a05:701a:6982:10b0:1b7:7bba:4245 with SMTP id a92af1059eb24-1b77bba43a5mr2757909c88.4.1797322651903;
        Tue, 15 Dec 2026 00:17:31 -0800 (PST)
Received: from mariano-dell.taild6b28d.ts.net ([190.246.206.79])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm2736449c88.1.2026.12.15.00.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:17:31 -0800 (PST)
Sender: Mariano Baragiola <mariano.ignacio.baragiola@gmail.com>
From: Mariano Baragiola <mbaragiola@linux.com>
To: matttbe@kernel.org
Cc: Felix Maurer <fmaurer@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: Re: [PATCH net-next v4] selftests: net: hsr: reject duplicate ping replies
Date: Tue, 15 Dec 2026 05:17:25 -0300
Message-ID: <20261215081725.3078123-1-mbaragiola@linux.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <27258368-bb36-4a1a-8585-7d1372daafb1@kernel.org>
References: <20261214141336.2299286-1-mbaragiola@linux.com> <27258368-bb36-4a1a-8585-7d1372daafb1@kernel.org>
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

Hi Matt,

> Correct, but then why did you send the exact same code from v3? We don't
> want selftests introducing flakyness.

You're right. I wanted to document the local reproduction, but I
should have investigated the cause before resending. Sorry for the
noise.

I traced the duplicate delivery on a debug kernel using kprobes on
hsr_register_frame_out(), hsr_get_seq_block() and
hsr_check_duplicate().

In one case, two copies of HSR sequence number 64589 arrived on
different slave interfaces 347 us apart. Both reached the master
port. The first arrived when the bitmap block was 400 ticks old,
the second when it was 401 ticks old (HZ=1000).

hsr_get_seq_block() expired the block between the two copies and
returned an empty bitmap for the second one. I observed the same
behaviour with another pair 876 us apart.

This appears to be a consequence of ageing the block from its
creation rather than ageing individual sequence numbers.

Felix described the same effect for PRP in commit 8908c3c8cef
("selftests: hsr: Add tests for more link faults with PRP"), where
the test explicitly tolerates occasional duplicates.

The comment above hsr_check_duplicate() also notes that the
requirement to prefer accepting an occasional duplicate over
rejecting a legitimate frame is explicit for PRP, and applies the
same reasoning to HSR.

I tried refreshing the block timestamp locally. That eliminated the
failures in 30 consecutive runs, but it can also keep stale sequence
numbers alive and cause legitimate frames to be dropped after a
sender restarts. I don't think that is a safe fix.

Is occasional duplicate delivery at the block expiry boundary also
considered acceptable for HSR? If so, would a separate deterministic
test for duplicate suppression be preferable to enforcing zero
duplicates in the existing long ping test?

I don't see a reason to exempt debug kernels specifically, as the
expiry mechanism is not specific to debug builds.

I'll hold off on another revision until we agree on the expected
behaviour.

Thanks,
Mariano
