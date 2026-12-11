Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976263;
	b=QPubvkV/aZqu15gHWh+ZDFZPrRLaC3OG8FyUlS5jf/NTGgu+f5Kymt64vXU1y52r3c+q
	 aWbRdH2RpG5JAOofgt7rsWFF0m1u9BXqszPODLYLhpNCm8lhz2G+2laJti9P/2Z6Xx/MS
	 wu5u63+hKgm+kdCAiFxwLoYztGZn9vGKE1AZPqfaEgaCMesQUkN+gX3x2hhtgXKFV/EIx
	 PbdGVxSbCninQDifHh+Bd8gMBZvs079M9WcyKm0ZP8wb4ccHx9hcz/okS+Xp71WnyGMCR
	 lHWyOmNsnesvKROkEwAIUBaLbHVputi35OgwgB/S6k23MK8rKUxECGs7AjSI/VqGMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Iwh3An1nTEH707wT/8j3ry1ZtdPWpWJytjUlGzPZB4E=;
	b=FpZPBKSp3dNMxb++OtlbiLqHu2vab7WMcrKdBSVVQ8vXEAktR2LSPngeZAePxEPSOGFD
	 cpG4W0m0WVL2uKwCNqSst1nsgmcJjhm3kdjQmaHyCZWCOR3HR87DBA0KdbKSUm5KfTdd4
	 p1ZThl27VvQhTUrHvY9H4ZpAP6Rnc+zqyvAD44jneQ0+te87D4W3EI8Z7muqVo2cOINBl
	 Y97PfuM5nmwObR0i4/ZTPg5Qpxwdd3zsjIx2TtA6fzIQBk5ZpTEL3UZ7y/IWuTHJ8tDGm
	 ntwcrgF5AVjBShYlze9Oo1KS0nkti5uQ/ecq/WmYbnFwW/a6Dg7DGilPhQltowP4l4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B01Hx/6p";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CDF606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B01Hx/6p
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so193930b3a.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796976262; x=1797581062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iwh3An1nTEH707wT/8j3ry1ZtdPWpWJytjUlGzPZB4E=;
        b=B01Hx/6p2nts8lkqOgBjSZlbH+0+CX2kNhM908wvCJFRTUnboqYgfyCMPWLV83CgZ4
         3JOWTrJg2ojb7HjJwBHOlXf73qX/rTVEYQbjJTOz0h3h3qLQ4keZgHI60EShZ9fDNGfU
         w+qhyEzhrOsztMHDVdENYQeULW0PKnGA+gFBiRvzKzNma9EBfJB/g1nbLibfpAXGdFAj
         dfnJ/c2tjcSCTutZ6fTgsFZrluDL2CQMDJo+kQ7Je1pA4OUFfwBsWuZAtIz+3bW/xQ0V
         NNSy4Lp8qhttdkib0g66HG6sIzMK//3lBoY2E8V6pteoR2l4CXjrplg3luD4frrlau/L
         wdVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976262; x=1797581062;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iwh3An1nTEH707wT/8j3ry1ZtdPWpWJytjUlGzPZB4E=;
        b=g4xKWX+oEXMW11kseSzTuI8dtDvoSD2mXHvqMSYalAOh76FhN48uMuTcByiTzBuDYK
         6PajRIVJMQPU7f/GW+0nxGTauTDKkw8UaPuGalmbOyoU7g88thK7XqwNy9vSAUxXaPe0
         xZWRR5Ao1axGcPje8Uqts/IzNQPi8cV4S3apA+aaaGJ7udC994hoyPxQp+oTZ5mTskHV
         U3/rb8dda7Z/QfDzKzHY4Wi2mot6YbE33ouoiwSwmfHG0cBuWMC4lBp0Svw0Wdpp0jUg
         SUn+TRfJmJIGGVKbFqj9YVDqUQOSamSN/W5YKYZp4VabsJf5BviB+CrPhyG9mhkqVMR5
         YW+A==
X-Gm-Message-State: AB4q+uHbu1Vkx3XP9djJPIuJHY79Vu2AJV+N2bhmIJcvZyEOIP+pA9Xc
	H5VkkQa0nYXUBK4kFRyJcsaRJWhrxov87bQ53IE375fbL8ukOZvo44v62VRGQg==
X-Gm-Gg: AZFdTZc86r5cIyLv9JIAy/OW+/m3ZB7bQyQg6GR5Nzr/1z+lX5s6xLwDo9yvsdD1cFH
	19cXkPWoPwUtAW970U2xO+7uXCunDMTO6aZDOamZ27F1xBXzlCKg0NmhIDnKqCTe/Zbf+AA4tWT
	m/3drE8eI1NQd/L2dC4/6vnmuZfDhN8tmgEv3gUvQEfpgrMRL00Kw8bRqB6V6vajC1b22+Po/dy
	3K7Y/IZ/vArH0VVX835pF05G2tg58vtRGlrqVmcN9K3XJjeS73gSwEX+aPxO7ozH99GbWJFBzNE
	dLzh1rl0LsBsskVz8SWnTc7qS3q6QafXmZZk+cUF0G1b2F/nUNyjZskR/jZV0fCTzwJReh/sffN
	VW4smmMPF/D8rEmllDmA7oWKnv3PvaW79m7Xx08DQFVkvCk+6TzYvXa4765dc4djvoN9kCpPRNE
	1uMFiiMpFb6nOyMGBqBvLmJ+vaeMluyTTxltv/TLeBleImtU9j+kj9wlZLp+dzt8bkN1eHPZ0gD
	ES4r3iccGXFoV+33aFHeXRCK6zoTCtkaYlmDS6T0Wuz/K7uSPAMAxopNrARFpbegYKqOgjRlLwk
	RBpuwg00f2705dSzSJn9S211exaFLGNLZ8IkB5iB8hKdYq6UANJbCY6l
X-Received: by 2002:a05:6a00:10d5:b0:8e2:1452:25f5 with SMTP id d2e1a72fcca58-8e7c6af835cmr1977816b3a.11.1796976262303;
        Fri, 11 Dec 2026 00:04:22 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2456657sm1144547b3a.33.2026.12.11.00.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:04:21 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Vikas Gupta <vikas.gupta@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
	Bhargava Marreddy <bhargava.marreddy@broadcom.com>,
	Ajit Kumar Khaparde <ajit.khaparde@broadcom.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net 0/2] net: linearize TX SKB if the fragments exceed the drivers' max
Date: Fri, 11 Dec 2026 16:03:52 +0800
Message-ID: <20261211080403.1140438-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Two bugs caused by unchecked TX SKB fragments were found by an LLM.
They only appear when CONFIG_MAX_SKB_FRAGS is manually raised above
each driver's limit, so they are easy to miss.

Not tested as I do not own these devices.

David Yang (2):
  bng_en: Linearize TX SKB if the fragments exceed the max
  net: hix5hd2_gmac: linearize TX SKB if the fragments exceed the max

 .../net/ethernet/broadcom/bnge/bnge_txrx.c    | 13 +++++++---
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 25 +++++++++++--------
 2 files changed, 24 insertions(+), 14 deletions(-)

-- 
2.53.0

