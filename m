Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863354;
	b=OocUuEPS3zJ+HS2qYOAwDvk0ap1aGxJnUaMj4bVHg6BEqJ7ZTzTR/ezx2raSNXRZxoj6
	 binHN9bpxja94WDvnjnAfbtdAWdcud7IlvChXBhqsb1894p2oQeYKOnEAsl8S4af8frb1
	 DFFaYl0WwGgogtBnh7F70Cu52lQTWh5/7j8dYnG3N6JoIKX8i2qV/+ozKgYG3HU+sxeS+
	 uTv1juPBErdhxgmF1ui7DWrOkurr3G0C3brLbNlJvgmmh/oIATenGO6f61ZGmwMFqTm4j
	 sr3zQzZ1vZxQtHiEA7TlnPxxQdOjBp4HMLP0CTmhHWlyypVzG7uUkmizCzQDTBKJVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I5quzatOQq2ICSMxvyfrS5ebPNuXNKDEnc6QpwSGXkc=;
	b=UiB5tS2MXnUoitGkN6S//OHDajUPMHw/bJ7CdzddOJ128gCtLrwTPl5nTnTsZzdvwfW8
	 v10YvoZ97B2smp4m/PfnRv7eIaORKotsbyQsFt8rZjGFTm4Bdo06IXPlaZhjZEr7sFu8y
	 XrLPGX7aH3mBaJnsmNd+7TRMdhwZ8SPQwvuLKSbDueAzwnAPqZqo6Mx/83RsOuhKqxae5
	 MUkQR7JVbJLWmSTTg//9jnE5CFIvI6wYAUAwySW25VNROTgyu1yl8ZeZn0URtZCe8LowW
	 oPRLDdVfo1z4DyJ3/7FJdsPP7uJWHDal9ZnStuVEthbO8UjVOrWpOQDgvJ2cDQK26VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMw95JqV;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F364F606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F364F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMw95JqV
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so2259620eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796863353; x=1797468153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5quzatOQq2ICSMxvyfrS5ebPNuXNKDEnc6QpwSGXkc=;
        b=cMw95JqV9oF1FvwZZZyPCfYGv73i3mJBQbhxertshKtn7JzKYYbANiQEhIiKcngyo6
         BujLJjT0mlbDTSfQIskTZYDM5A9S2hG1LPuTpECiuDKs9y+vaiKq36xo95lzOucxTl1X
         vbpKX/BqQ1EcvXqsR0KxYIl6rc3t4/rBvBDfyVDhGuJ1fKpUzvkl0Gjv64+7KHjDKbYg
         dIH9xlJfo7c+ldJn0T3hhktlIKgPsAO1rLPlQmjD/t3xAkeLwlppmhGj7xCaBrX/UQOo
         LlKPnwsNMy5mvMTmrOvsWUoghk8i0hmz3SjIr0uFLHQzJEn7NHCeL0ejkt4/3jx3qL7z
         uTUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863353; x=1797468153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5quzatOQq2ICSMxvyfrS5ebPNuXNKDEnc6QpwSGXkc=;
        b=Xxq8Wjj/JLJJHsBXElCLixkbAmmSZIiKGwEiCqBfXCtIXO2Oeg4RETPMT3YHsE9dFe
         DnasuaNRtNLlUkv3yoBM3GfunRevX77UtyHtD2g6slIBkJDCmx9AL8o4IP78gyH7Lw1Y
         rbZee0toZCnR700sCmDnG+j4GBNKoqlKCiF9q+/L07zM0YMyklsvNSicj+HI2ZTY6qSh
         qvqTxIIDtCMgPRGcd620vZqJwJm5nD7OsT23a4c7LxHfD/ikrzbruVqmz7BU4UTY3SmX
         vFL2J23rTiKx/66UFzb8jCxQG1WcamhKUAPdYhx6Ivs9maTAQ+181iDV4y1Dtz0kFYEK
         cnzw==
X-Gm-Message-State: AB4q+uEe3s2hw1WJIWPCB41ZV/s7Di7jS6eYGCn7pVlDoPwPsBOJBwCS
	m9lJ4QRXunGDCSbjCp8MvycXsysghr6f1uWL7t67gXv8wfbnL1XsOXVcTLLPHw==
X-Gm-Gg: AZFdTZficsX+FYs7Vzn8Y4AHcfQn1HzpCJu7/4/1DRryrn1NSzElZSCoi3waq24EY9j
	ZYOj4+E5bjgY4ZDBJRxOf0A2tGoTHQJ1f6rLOtzaR9hw5I0MN6fah7xL3tGlreRW6HtmWBKQXku
	HGNCjGwqwDofEB7mn/+ozpZj2LnpiBX2kxypq+PdXZHAYk2YiBwHP/LJ4x/7D/WAAvYvkYETH3C
	ep3XnE8oTc1eRmuxrWhmR4MRZ4NfEWZzCrf6BZbgARDC9o1XshEKyf5RScBwIPvPyqol0VcBg77
	VC7S+zek3nXRzMXTcI6Tco+31FBpySp2UFUEyg/Qk13yXPUZhpO7JloVgPOOgHSaFWZJh87osdE
	CV+BtDYmJadxmgmrYUhbaIARoEngSY/jacan1OZ23QSFzWPDjyLFHkX6uhvz7g2lGXajIieR4pL
	LHSRuxHZI9QAx8x6vKZq4WTpgcrEGqkn1QsnJl1xfnXOyxhAHoStT/vPO2bOFj2ij1Ls+W72LaR
	QwBf9AtvulZn56xwFZVCmqyd7Yhr6WdsDcp3FjB0b9H53I9fRLzrxXmt3Jaf4qWgLWMyR+DZ2yR
	drnF/JNdORd+vpVlMnvKFNiP6tCm873ioZiBLBzqBd2EeT9oEM3/Kz4a5vs+cE1qDCSXKhk82ZV
	PAlZc1jOP5Vm4hXBVVDk5qExeVcnuEL7KCzkpwWi/KwOilA==
X-Received: by 2002:a05:7300:d10f:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-389bc39c3d3mr4212015eec.33.1796863351859;
        Wed, 09 Dec 2026 16:42:31 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:938c:785e:de19:4304])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2683fsm13741808eec.9.2026.12.09.16.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:42:31 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	bridge@lists.linux.dev
Subject: [PATCH iproute2-next v3 0/2] bridge: fdb: do not truncate the brport ifindex on flush
Date: Wed,  9 Dec 2026 16:42:28 -0800
Message-ID: <20261210004230.600248-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

bridge fdb flush keeps the brport ifindex in a short, so on a host
with an ifindex above 32767 it can flush every port or the wrong port.
Patch 2 fixes that.

v2 also refused an ifindex above INT_MAX in fdb_flush(). Stephen
suggested checking that where the "ifN" name is parsed, which is
patch 1. It also stops names like "if5x" being taken as interface 5.

v3: move the range check into ll_idx_a2n() (Stephen); new patch 1.
v2: keep the declarations in reverse xmas tree order (Nikolay).

Dave Seddon (2):
  ll_map: parse "ifN" interface indices strictly
  bridge: fdb: do not truncate the brport ifindex on flush

 bridge/fdb.c |  5 +++--
 lib/ll_map.c | 14 +++++++++++---
 2 files changed, 14 insertions(+), 5 deletions(-)

-- 
2.56.0

